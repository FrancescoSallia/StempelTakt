pluginManagement {
    // Gradle liest den lokalen SDK-Pfad, um die Flutter-Plugins direkt
    // aus der jeweiligen Installation zu laden.
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "9.3.1" apply false
    // Nur die Compiler-Version vorgeben. Die Kotlin-Unterstützung liefert AGP 9.
    id("org.jetbrains.kotlin.android") version "2.4.20" apply false
}

include(":app")
