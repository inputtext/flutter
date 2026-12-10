$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if (!(Get-Command flutter -ErrorAction SilentlyContinue)) {
    throw 'Install the Flutter SDK for Windows, add its bin folder to PATH, then reopen PowerShell.'
}
$project = Join-Path $PSScriptRoot 'pixelpulse_app'
if (Test-Path $project) { throw 'pixelpulse_app already exists. To run it, cd pixelpulse_app and run flutter run.' }
flutter create --platforms=android --android-language=kotlin --project-name pixelpulse $project
if ($LASTEXITCODE -ne 0) { throw 'Flutter project creation failed.' }
$gradle = Join-Path $project 'android/app/build.gradle.kts'
$content = Get-Content $gradle -Raw
$pattern = '(?m)^([ \t]*)minSdk\s*=\s*flutter\.minSdkVersion'
if ($content -notmatch $pattern) { throw 'Unexpected Android template. Set minSdk = 35 in android/app/build.gradle.kts before continuing.' }
[IO.File]::WriteAllText($gradle, ($content -replace $pattern, '${1}minSdk = 35'))
Copy-Item lib/main.dart "$project/lib/main.dart" -Force
Copy-Item test/widget_test.dart "$project/test/widget_test.dart" -Force
Set-Location $project
flutter analyze
if ($LASTEXITCODE -ne 0) { throw 'Flutter analysis failed.' }
flutter test
if ($LASTEXITCODE -ne 0) { throw 'Widget test failed.' }
Write-Host 'Ready. Open pixelpulse_app in Android Studio or run cd pixelpulse_app followed by flutter run.'
