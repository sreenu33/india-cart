# NDK Setup Guide

## NDK Version Updated

The NDK version has been set to **27.0.12077973** in `android/app/build.gradle.kts`.

## Installation Steps

### Option 1: Using Android Studio (Recommended)

1. Open Android Studio
2. Go to **Tools** → **SDK Manager**
3. Select **SDK Tools** tab
4. Check **"Show Package Details"**
5. Find **NDK (Side by side)**
6. Select version **27.0.12077973**
7. Click **Apply** → **OK**

### Option 2: Using Command Line

```bash
# Navigate to Android SDK location
cd $ANDROID_SDK_ROOT/cmdline-tools/latest/bin

# Install specific NDK version
./sdkmanager "ndk;27.0.12077973"
```

### Option 3: Using Flutter Tool

```bash
# Set Android SDK path if not already set
flutter config --android-sdk=/path/to/android/sdk

# Install NDK via sdkmanager
$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager "ndk;27.0.12077973"
```

## Build Configuration Updated

```kotlin
android {
    namespace = "com.example.fake_store_app"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    defaultConfig {
        applicationId = "com.example.fake_store_app"
        minSdk = 21
        targetSdk = 35
        versionCode = 1
        versionName = "1.0.0"
    }
}
```

## Clean and Rebuild

After installing the NDK, run:

```bash
flutter clean
flutter pub get
flutter build apk
```

## Troubleshooting

### NDK Not Found Error

If you see: `NDK not configured`

1. Check if NDK is installed:

```bash
ls $ANDROID_SDK_ROOT/ndk/
```

2. Create local.properties if needed:

```bash
echo "ndk.dir=/path/to/android/sdk/ndk/27.0.12077973" >> android/local.properties
```

### Version Mismatch

If Flutter expects a different version, you can:

1. Update Flutter's expected version:

```bash
flutter config --android-ndk=/path/to/ndk/27.0.12077973
```

2. Or use Flutter's bundled NDK:

```kotlin
ndkVersion = flutter.ndkVersion
```

## Verify Installation

```bash
# Check NDK version
$ANDROID_SDK_ROOT/ndk/27.0.12077973/ndk-build --version

# Check Flutter setup
flutter doctor -v
```
