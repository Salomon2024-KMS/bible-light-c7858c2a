package app.biblelight.app;

import android.content.ComponentName;
import android.net.Uri;
import android.os.Bundle;
import androidx.core.content.ContextCompat;
import androidx.media3.common.MediaItem;
import androidx.media3.common.MediaMetadata;
import androidx.media3.common.Player;
import androidx.media3.session.MediaController;
import androidx.media3.session.SessionCommand;
import androidx.media3.session.SessionToken;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.google.common.util.concurrent.ListenableFuture;

@CapacitorPlugin(name = "MeditationAudio")
@androidx.media3.common.util.UnstableApi
public class MeditationAudioPlugin extends Plugin {
    private ListenableFuture<MediaController> future;
    private MediaController controller;
    private byte[] artworkBytes;
    private byte[] loadArtwork() {
        if (artworkBytes != null) return artworkBytes;
        try (java.io.InputStream in = getContext().getResources().openRawResource(R.drawable.logo_media);
             java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream()) {
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) != -1) out.write(buf, 0, n);
            artworkBytes = out.toByteArray();
        } catch (Exception ignored) { /* fallback to artworkUri */ }
        return artworkBytes;
    }
    private void withController(PluginCall call, Runnable action) {
        getActivity().runOnUiThread(() -> {
            if (controller != null && controller.isConnected()) { action.run(); return; }
            if (future == null) future = new MediaController.Builder(getContext(),
                new SessionToken(getContext(), new ComponentName(getContext(), MeditationService.class))).buildAsync();
            ListenableFuture<MediaController> pending = future;
            pending.addListener(() -> {
                try {
                    if (future != pending) { call.reject("Audio stopped"); return; }
                    if (controller == null) {
                    controller = pending.get();
                    controller.addListener(new Player.Listener() {
                        @Override public void onEvents(Player player, Player.Events events) { emit(); }
                    });
                    }
                    action.run();
                } catch (Exception e) { future = null; controller = null; call.reject("Audio unavailable", e); }
            }, ContextCompat.getMainExecutor(getContext()));
        });
    }
    private JSObject snapshot() {
        JSObject state = new JSObject();
        MediaItem item = controller.getCurrentMediaItem();
        state.put("trackId", item == null ? "" : item.mediaId);
        state.put("title", String.valueOf(controller.getMediaMetadata().title == null ? "" : controller.getMediaMetadata().title));
        state.put("playing", controller.isPlaying());
        state.put("loading", controller.getPlaybackState() == Player.STATE_BUFFERING);
        state.put("position", controller.getCurrentPosition() / 1000.0);
        state.put("errorCode", controller.getPlayerError() == null ? 0 : controller.getPlayerError().errorCode);
        return state;
    }
    private void emit() { notifyListeners("state", snapshot()); }
    private void configure(PluginCall call) {
        Bundle args = new Bundle();
        args.putLong("creditDeadline", call.getLong("creditDeadline", 0L));
        args.putLong("sleepDeadline", call.getLong("sleepDeadline", 0L));
        controller.sendCustomCommand(new SessionCommand(MeditationService.CONFIG, Bundle.EMPTY), args);
    }
    @PluginMethod public void play(PluginCall call) {
        String url = call.getString("url", "");
        if (!url.startsWith("https://")) { call.reject("HTTPS audio required"); return; }
        withController(call, () -> {
            configure(call);
            String id = call.getString("id", "");
            MediaItem current = controller.getCurrentMediaItem();
            if (current == null || !current.mediaId.equals(id) || call.getBoolean("replace", false)) {
                MediaMetadata.Builder meta = new MediaMetadata.Builder()
                    .setTitle(call.getString("title", ""))
                    .setArtist("BIBLE LIGHT").setAlbumTitle("BIBLE LIGHT")
                    .setArtworkUri(Uri.parse("android.resource://" + getContext().getPackageName() + "/drawable/logo_media"));
                byte[] art = loadArtwork();
                if (art != null && art.length > 0) meta.setArtworkData(art, MediaMetadata.PICTURE_TYPE_FRONT_COVER);
                controller.setMediaItem(new MediaItem.Builder().setMediaId(id).setUri(Uri.parse(url))
                    .setMediaMetadata(meta.build()).build());
                double at = call.getDouble("position", 0.0);
                if (at > 0) controller.seekTo((long)(at * 1000));
            }
            controller.setRepeatMode(Player.REPEAT_MODE_ONE);
            controller.setVolume(call.getFloat("volume", 0.6f));
            controller.prepare(); controller.play(); call.resolve(); emit();
        });
    }
    @PluginMethod public void pause(PluginCall call) {
        withController(call, () -> { controller.pause(); call.resolve(); emit(); });
    }
    @PluginMethod public void stop(PluginCall call) {
        withController(call, () -> {
            controller.stop(); controller.clearMediaItems(); emit(); call.resolve();
            MediaController.releaseFuture(future); controller = null; future = null;
            getContext().stopService(new android.content.Intent(getContext(), MeditationService.class));
        });
    }
    @PluginMethod public void volume(PluginCall call) {
        withController(call, () -> { controller.setVolume(call.getFloat("value", 0.6f)); call.resolve(); });
    }
    @PluginMethod public void limits(PluginCall call) {
        withController(call, () -> { configure(call); call.resolve(); });
    }
    @PluginMethod public void getState(PluginCall call) {
        withController(call, () -> call.resolve(snapshot()));
    }
    @Override protected void handleOnDestroy() {
        if (future != null) MediaController.releaseFuture(future);
        controller = null; future = null;
    }
}