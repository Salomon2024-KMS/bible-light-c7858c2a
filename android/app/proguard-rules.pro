# BIBLE LIGHT — règles R8 (obscurcissement activé pour Google Play)

-keepattributes SourceFile,LineNumberTable,*Annotation*,Signature,InnerClasses,EnclosingMethod
-renamesourcefileattribute SourceFile

# Capacitor (pont JS <-> natif, plugins chargés par réflexion)
-keep class com.getcapacitor.** { *; }
-keep @com.getcapacitor.annotation.CapacitorPlugin class * { *; }
-keepclassmembers class * {
    @com.getcapacitor.PluginMethod public *;
    @android.webkit.JavascriptInterface <methods>;
}

# Cordova et plugins (achat Google Play)
-keep class org.apache.cordova.** { *; }
-keep class cc.fovea.** { *; }
-keep class com.android.billingclient.** { *; }
-keep class com.android.vending.billing.** { *; }

# AdMob / services Google
-keep class com.google.android.gms.ads.** { *; }
-keep class com.getcapacitor.community.admob.** { *; }
-dontwarn com.google.android.gms.**

# Application
-keep class app.biblelight.app.** { *; }
