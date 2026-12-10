# PixelPulse for Android

This starter uses your installed Flutter SDK to generate the matching Android build files, sets the minimum Android version to API 35, and installs the capsule screen and its widget test. It requests no overlay or notification access.

## First run on Windows

1. Extract the archive. Open the extracted PixelPulse folder in PowerShell.
2. Run `flutter doctor -v`. If Flutter is missing, install the stable SDK using https://docs.flutter.dev/install and reopen PowerShell. Resolve Android toolchain issues reported by the doctor.
3. Run `.\setup.ps1`. The script creates a new pixelpulse_app folder and runs static analysis and the widget test.
4. On your Pixel 9, enable Developer options and USB debugging. Connect via USB and accept the debugging prompt on the phone.
5. Run `cd pixelpulse_app`, then `flutter devices` and `flutter run -d DEVICE_ID`, replacing DEVICE_ID with the Pixel's listed ID.

The first milestone passes when the app opens on your Pixel and tapping the capsule repeatedly reveals and hides the media status. The status is a placeholder until native media-session integration is implemented.
