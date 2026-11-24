import type { CapacitorConfig } from "@capacitor/cli";

// Standalone bundle: the app boots from local assets (no server.url), so it opens
// with full content on first launch without Internet. Any change needs a new AAB.
const config: CapacitorConfig = {
  appId: "app.biblelight.app",
  appName: "BIBLE LIGHT",
  webDir: "capacitor-shell",
  server: {
    cleartext: false,
    androidScheme: "https",
  },
  android: { allowMixedContent: false },
  plugins: {
    AdMob: { appId: "ca-app-pub-6810358487629351~3382221048" },
  },
};

export default config;
