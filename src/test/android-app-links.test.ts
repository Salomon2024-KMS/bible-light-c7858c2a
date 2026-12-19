import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { describe, expect, it } from "vitest";

const readProjectFile = (path: string) =>
  readFileSync(resolve(process.cwd(), path), "utf8");

describe("Android projection app association", () => {
  it("declares verified live/community links and forwards them separately from OAuth", () => {
    const manifest = readProjectFile("android/app/src/main/AndroidManifest.xml");
    expect(manifest).toContain('android:autoVerify="true"');
    for (const path of ["/live", "/communaute"]) expect(manifest).toContain(`android:pathPrefix="${path}"`);
    const activity = readProjectFile("android/app/src/main/java/app/biblelight/app/MainActivity.java");
    expect(activity).toContain('"biblelight:app-link"');
    expect(activity).toContain('"__biblelightAppLink"');
    expect(activity).toContain("pendingLink = intent");
  });
  it("authorizes only the official package with the supplied Play signing certificate", () => {
    const associations: unknown = JSON.parse(readProjectFile("public/.well-known/assetlinks.json"));
    expect(associations).toEqual([{
      relation: ["delegate_permission/common.handle_all_urls"],
      target: {
        namespace: "android_app",
        package_name: "app.biblelight.app",
        sha256_cert_fingerprints: ["8A:BC:F7:61:B7:BA:74:06:AC:A1:C8:FF:6F:18:A7:0F:6A:29:57:A7:42:63:63:33:72:65:49:C2:A4:BE:6A:0A"],
      },
    }]);
    expect(readProjectFile("android/app/build.gradle")).toMatch(/applicationId\s+"app\.biblelight\.app"/);
  });
});