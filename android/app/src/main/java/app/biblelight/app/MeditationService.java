package app.biblelight.app;

import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.app.PendingIntent;
import androidx.media3.common.AudioAttributes;
import androidx.media3.common.C;
import androidx.media3.common.MediaItem;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.database.StandaloneDatabaseProvider;
import androidx.media3.datasource.DefaultHttpDataSource;
import androidx.media3.datasource.cache.CacheDataSink;
import androidx.media3.datasource.cache.CacheDataSource;
import androidx.media3.datasource.cache.LeastRecentlyUsedCacheEvictor;
import androidx.media3.datasource.cache.SimpleCache;
import androidx.media3.exoplayer.DefaultLoadControl;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.source.DefaultMediaSourceFactory;
import androidx.media3.session.MediaSession;
import androidx.media3.session.MediaSessionService;
import androidx.media3.session.SessionCommand;
import androidx.media3.session.SessionResult;
import androidx.media3.session.DefaultMediaNotificationProvider;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.File;

/** Android owns playback and the media notification, not the suspended WebView. */
@androidx.media3.common.util.UnstableApi
public class MeditationService extends MediaSessionService {
    public static final String CONFIG = "biblelight.audio.configure";
    private final Handler handler = new Handler(Looper.getMainLooper());
    private ExoPlayer player;
    private MediaSession session;
    private SimpleCache cache;
    private long creditDeadline, sleepDeadline;
    private int retries;
    private final Runnable limits = new Runnable() {
        @Override public void run() {
            if (!allowed() && player != null) player.pause();
            handler.postDelayed(this, 1000);
        }
    };
    private boolean allowed() {
        return MeditationPolicy.mayPlay(System.currentTimeMillis(), creditDeadline, sleepDeadline);
    }
    @Override public void onCreate() {
        super.onCreate();
        DefaultMediaNotificationProvider notification = new DefaultMediaNotificationProvider.Builder(this).build();
        notification.setSmallIcon(R.drawable.ic_stat_bible_light);
        setMediaNotificationProvider(notification);
        File directory = new File(getCacheDir(), "meditation-audio-v1");
        cache = new SimpleCache(directory, new LeastRecentlyUsedCacheEvictor(MeditationPolicy.CACHE_BYTES),
            new StandaloneDatabaseProvider(this));
        DefaultHttpDataSource.Factory network = new DefaultHttpDataSource.Factory()
            .setAllowCrossProtocolRedirects(true).setConnectTimeoutMs(15_000).setReadTimeoutMs(15_000);
        CacheDataSource.Factory source = new CacheDataSource.Factory().setCache(cache)
            .setUpstreamDataSourceFactory(network).setFlags(CacheDataSource.FLAG_IGNORE_CACHE_ON_ERROR)
            .setCacheWriteDataSinkFactory(new CacheDataSink.Factory().setCache(cache).setFragmentSize(512 * 1024));
        // Low storage: use the memory buffer only, never write to disk.
        if (!MeditationPolicy.mayCache(getCacheDir().getUsableSpace())) source.setCacheWriteDataSinkFactory(null);
        player = new ExoPlayer.Builder(this)
            .setMediaSourceFactory(new DefaultMediaSourceFactory(source))
            .setLoadControl(new DefaultLoadControl.Builder()
                .setBufferDurationsMs(MeditationPolicy.MIN_BUFFER_MS, MeditationPolicy.MAX_BUFFER_MS, 1500, 3000)
                .setTargetBufferBytes(MeditationPolicy.MEMORY_BUFFER_BYTES)
                .setPrioritizeTimeOverSizeThresholds(false).build())
            .setAudioAttributes(new AudioAttributes.Builder().setUsage(C.USAGE_MEDIA)
                .setContentType(C.AUDIO_CONTENT_TYPE_MUSIC).build(), true)
            .setHandleAudioBecomingNoisy(true).setWakeMode(C.WAKE_MODE_NETWORK).build();
        player.setRepeatMode(Player.REPEAT_MODE_ONE);
        player.addListener(new Player.Listener() {
            @Override public void onMediaItemTransition(MediaItem item, int reason) {
                retries = 0;
                String keep = item != null && item.localConfiguration != null
                    ? item.localConfiguration.uri.toString() : "";
                for (String key : cache.getKeys()) if (!key.equals(keep)) {
                    try { cache.removeResource(key); } catch (Exception ignored) { /* disposable */ }
                }
            }
            @Override public void onIsPlayingChanged(boolean playing) {
                if (playing) retries = 0;
            }
            @Override public void onPlayerError(PlaybackException error) {
                // Never retry decoder/corrupt-file failures or an explicit pause/stop.
                if (error.errorCode != PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_FAILED &&
                    error.errorCode != PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_TIMEOUT) return;
                if (!player.getPlayWhenReady() || !allowed() || retries >= 5) return;
                int delay = Math.min(30_000, 2000 << retries++);
                handler.postDelayed(() -> {
                    if (player != null && player.getPlayWhenReady() && allowed() && player.getPlayerError() != null) {
                        player.prepare();
                    }
                }, delay);
            }
        });
        session = new MediaSession.Builder(this, player).setCallback(new MediaSession.Callback() {
            @Override public MediaSession.ConnectionResult onConnect(MediaSession s, MediaSession.ControllerInfo controller) {
                boolean own = getPackageName().equals(controller.getPackageName());
                if (!own && !controller.isTrusted()) return MediaSession.ConnectionResult.reject();
                return new MediaSession.ConnectionResult.AcceptedResultBuilder(s)
                    .setAvailablePlayerCommands(MediaSession.ConnectionResult.DEFAULT_PLAYER_COMMANDS.buildUpon()
                        .remove(Player.COMMAND_SEEK_TO_NEXT).remove(Player.COMMAND_SEEK_TO_NEXT_MEDIA_ITEM)
                        .remove(Player.COMMAND_SEEK_TO_PREVIOUS).remove(Player.COMMAND_SEEK_TO_PREVIOUS_MEDIA_ITEM).build())
                    .setAvailableSessionCommands(own ? MediaSession.ConnectionResult.DEFAULT_SESSION_COMMANDS.buildUpon()
                        .add(new SessionCommand(CONFIG, Bundle.EMPTY)).build() : MediaSession.ConnectionResult.DEFAULT_SESSION_COMMANDS).build();
            }
            @Override public ListenableFuture<SessionResult> onCustomCommand(MediaSession s,
                MediaSession.ControllerInfo controller, SessionCommand command, Bundle args) {
                if (!getPackageName().equals(controller.getPackageName())) return Futures.immediateFuture(new SessionResult(SessionResult.RESULT_ERROR_PERMISSION_DENIED));
                if (!CONFIG.equals(command.customAction)) return Futures.immediateFuture(new SessionResult(SessionResult.RESULT_ERROR_NOT_SUPPORTED));
                creditDeadline = args.getLong("creditDeadline");
                sleepDeadline = args.getLong("sleepDeadline");
                if (!allowed()) player.pause();
                return Futures.immediateFuture(new SessionResult(SessionResult.RESULT_SUCCESS));
            }
            @Override public int onPlayerCommandRequest(MediaSession s, MediaSession.ControllerInfo c, int command) {
                if (command == Player.COMMAND_PLAY_PAUSE && !allowed()) return SessionResult.RESULT_ERROR_INVALID_STATE;
                return SessionResult.RESULT_SUCCESS;
            }
        }).setSessionActivity(PendingIntent.getActivity(this, 0,
            new android.content.Intent(this, MainActivity.class), PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE)).build();
        handler.post(limits);
    }
    @Override public MediaSession onGetSession(MediaSession.ControllerInfo controller) { return session; }
    @Override public void onTaskRemoved(android.content.Intent rootIntent) {
        // Swiping the app away explicitly ends listening and clears its disposable audio.
        if (player != null) player.pause();
        stopSelf();
    }
    @Override public void onDestroy() {
        handler.removeCallbacksAndMessages(null);
        if (session != null) session.release();
        if (player != null) { player.release(); player = null; }
        if (cache != null) {
            for (String key : cache.getKeys()) try { cache.removeResource(key); } catch (Exception ignored) {}
            cache.release();
        }
        super.onDestroy();
    }
}