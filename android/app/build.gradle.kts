import java.util.Properties

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.a7_chat"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.a7_chat"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdkVersion(23)
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

val localProperties = Properties().apply {
    val localPropertiesFile = rootProject.file("local.properties")
    if (localPropertiesFile.exists()) {
        localPropertiesFile.inputStream().use(::load)
    }
}

val firebaseAndroidApiKey =
    System.getenv("FIREBASE_ANDROID_API_KEY")
        ?: localProperties.getProperty("firebase.android.apiKey")

val generateGoogleServicesJson = tasks.register("generateGoogleServicesJson") {
    val templateFile = file("google-services.template.json")
    val outputFile = file("google-services.json")

    inputs.file(templateFile)
    outputs.file(outputFile)

    doLast {
        if (firebaseAndroidApiKey.isNullOrBlank()) {
            throw GradleException(
                "Missing Firebase Android API key. Set FIREBASE_ANDROID_API_KEY " +
                    "or firebase.android.apiKey in android/local.properties.",
            )
        }

        val templateContent = templateFile.readText()
        val generatedContent =
            templateContent.replace("__FIREBASE_ANDROID_API_KEY__", firebaseAndroidApiKey)
        outputFile.writeText(generatedContent)
    }
}

tasks.configureEach {
    if (name in setOf("processDebugGoogleServices", "processProfileGoogleServices", "processReleaseGoogleServices")) {
        dependsOn(generateGoogleServicesJson)
    }
}
