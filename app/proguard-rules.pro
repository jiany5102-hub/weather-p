# Add project specific ProGuard rules here.
-keep class com.weathergd.app.** { *; }
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
