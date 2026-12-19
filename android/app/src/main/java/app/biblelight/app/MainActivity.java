package app.biblelight.app;

import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.webkit.WebSettings;
import android.webkit.WebView;

import com.getcapacitor.BridgeActivity;
import com.getcapacitor.WebViewListener;
import org.json.JSONObject;

public class MainActivity extends BridgeActivity {
    private boolean appPageLoaded = false;
    private Intent pendingLink;
    @Override
    public void onCreate(Bundle savedInstanceState) {
        registerPlugin(GalleryPlugin.class);
        registerPlugin(MeditationAudioPlugin.class);
        registerPlugin(OAuthBrowserPlugin.class);
        super.onCreate(savedInstanceState);
        getBridge().addWebViewListener(new WebViewListener() {
            @Override public void onPageLoaded(WebView view) {
                appPageLoaded = true;
                if (pendingLink != null) {
                    Intent ready = pendingLink;
                    pendingLink = null;
                    dispatchOAuthCallback(ready);
                }
            }
        });
        WebView webView = getBridge().getWebView();
        webView.setBackgroundColor(Color.parseColor("#070c15"));
        webView.setLayerType(View.LAYER_TYPE_HARDWARE, null);
        webView.setOverScrollMode(WebView.OVER_SCROLL_NEVER);
        webView.setVerticalScrollBarEnabled(false);
        webView.setHorizontalScrollBarEnabled(false);
        WebSettings s = webView.getSettings();
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setJavaScriptCanOpenWindowsAutomatically(false);
        s.setCacheMode(WebSettings.LOAD_DEFAULT);
        s.setLoadsImagesAutomatically(true);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setTextZoom(100);
        s.setSupportZoom(false);
        s.setBuiltInZoomControls(false);
        s.setOffscreenPreRaster(true);

        // Phone Back button / gesture: go to the previous page; quit only on the first page.
        getOnBackPressedDispatcher().addCallback(this, new androidx.activity.OnBackPressedCallback(true) {
            @Override
            public void handleOnBackPressed() {
                WebView wv = getBridge().getWebView();
                if (wv != null && wv.canGoBack()) {
                    wv.goBack();
                } else {
                    setEnabled(false);
                    getOnBackPressedDispatcher().onBackPressed();
                }
            }
        });

        dispatchOAuthCallback(getIntent());
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        dispatchOAuthCallback(intent);
    }

    private void dispatchOAuthCallback(Intent intent) {
        if (intent == null) return;
        Uri data = intent.getData();
        if (data == null) return;
        boolean nativeProjection = "app.biblelight.app".equals(data.getScheme()) && "projection".equals(data.getHost()) && "/live".equals(data.getPath());
        boolean webProjection = "https".equals(data.getScheme()) && "bible-light.lovable.app".equals(data.getHost()) && "/projection/live".equals(data.getPath());
        boolean oauth = "app.biblelight.app".equals(data.getScheme()) && "auth".equals(data.getHost());
        String path = data.getPath();
        boolean appLink = "https".equals(data.getScheme()) && "bible-light.lovable.app".equals(data.getHost())
            && data.getUserInfo() == null && (data.getPort() == -1 || data.getPort() == 443)
            && path != null && (path.equals("/live") || path.startsWith("/live/")
                || path.equals("/communaute") || path.startsWith("/communaute/"));
        if (!nativeProjection && !webProjection && !oauth && !appLink) return;
        if (!appPageLoaded) { pendingLink = intent; return; }
        final String quotedUrl = JSONObject.quote(data.toString());
        final WebView webView = getBridge() != null ? getBridge().getWebView() : null;
        if (webView == null) return;
        final String pending = oauth ? "__biblelightOAuthCallback" : appLink ? "__biblelightAppLink" : "__biblelightProjectionLink";
        final String event = oauth ? "biblelight:oauth-callback" : appLink ? "biblelight:app-link" : "biblelight:projection-link";
        webView.post(() -> webView.evaluateJavascript(
            "(function(){var u=" + quotedUrl + ";window." + pending + "=u;window.dispatchEvent(new CustomEvent('" + event + "',{detail:u}));})();",
            null
        ));
    }
}
