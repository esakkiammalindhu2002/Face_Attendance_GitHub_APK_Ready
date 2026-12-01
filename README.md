# Face Attendance APK project

## GitHub upload
Upload the CONTENTS of this folder to the root of your GitHub repository (branch: main).
The `.github/workflows/build-apk.yml` workflow builds a debug APK on every push to `main`.

## Download APK
GitHub repository -> Actions -> latest successful "Build Face Attendance APK" run
-> Artifacts -> `face-attendance-debug-apk` -> download ZIP -> extract `app-debug.apk`.

## API URL
The bundled `www/index.html` is configured to call:
https://iot-projects.eweb.org.in/Face_attendance/api.php

The PHP API is hosted separately on Hostinger. It is not bundled into the APK.

## Hostinger API
Use `hosting/api.php.example` as the PHP source. Copy it to Hostinger as `api.php`,
fill in the actual Hostinger DB username, database name, and newly rotated password.
Never put real database credentials in this GitHub repository.

## Database
`hosting/database.sql` is for a NEW database setup only. It creates the attendance
foreign key to `userss(id)`. If tables already exist, do not run it again blindly.

## App details
Capacitor app ID: `com.faceattendance.app`
Capacitor app name: `Face Attendance`
Web assets: `www/`
