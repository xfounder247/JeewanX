# JeevanX — Native Android Customer App

A native Android Studio project for the JeevanX ambulance-booking customer app. This is not a website/PWA wrapper.

## Included customer-side features

- Native Android app and launcher icon
- Ola/Rapido-style home, category cards and bottom navigation
- BLS, ALS, ICU and patient-transport selection
- Emergency / patient-transfer booking
- Customer name and mobile number validation
- Pickup and destination fields
- Android runtime location permission, GPS and reverse-geocoded address (where supported)
- One-tap open dialer for India's emergency number 112
- Local SQLite booking persistence and booking history
- Booking-detail screen, local cancellation and remote status refresh
- Founder profile for Vishal X Singh using the supplied portrait
- Optional HTTPS backend connection
- Optional Node.js booking API and secured admin status endpoints

## Build an APK with Android Studio

The build machine used to prepare this source did not have Android SDK / Gradle installed, so an APK could not be compiled or device-tested here.

1. Install the latest stable Android Studio and Android SDK Platform 36.
2. Open this `JeevanX` folder in Android Studio.
3. Use JDK 17 or the JDK bundled with Android Studio.
4. The included `gradlew` / `gradlew.bat` bootstrap downloads Gradle 9.6.0 on first run. Android Studio will also download the Android Gradle Plugin during sync.
5. Select **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
6. The debug APK will be generated at `app/build/outputs/apk/debug/app-debug.apk`.

To install on a connected Android device, enable USB debugging and run `adb install -r app/build/outputs/apk/debug/app-debug.apk`, or transfer the APK to the phone and install it. A release APK must be signed with your own private signing key before public distribution.

## Run the optional booking backend

From the `backend` folder:

```bash
npm install
JEEVANX_ADMIN_KEY="replace-with-a-long-random-secret" PORT=3000 npm start
```

Deploy this backend behind HTTPS. Do not expose it over plain HTTP. Set the Android app's backend base URL in **Profile → Backend connection**, for example `https://api.yourdomain.com`.

### API endpoints

- `GET /api/health`
- `POST /api/bookings`
- `GET /api/bookings/:id`
- `POST /api/bookings/:id/cancel` — requires the same 10-digit customer phone number
- `GET /api/admin/bookings` — requires `X-JeevanX-Admin-Key`
- `PATCH /api/admin/bookings/:id/status` — requires `X-JeevanX-Admin-Key`

Admin status values: `received`, `partner_assigned`, `ambulance_arriving`, `patient_onboard`, `completed`, `cancelled`.

## Important: what is and is not live

**Works in the app:** native screens, validation, device location permission, emergency dialer action, local database, booking history and local cancellation.

**Works after backend deployment/configuration:** create remote booking requests and refresh a server-side status. The supplied backend stores requests and allows an authorised admin to update a status.

**Not included / needs real integrations:** ambulance operator/driver app, dispatch team workflow, GPS tracking of an ambulance, customer OTP/SMS, online payment, verified operator onboarding, hospital integrations, pricing engine, push notifications, production monitoring and support centre. A request marked `received` is not an ambulance assignment. Do not use the MVP as an emergency dispatch service until verified operators and a staffed dispatch operation are in place.

## Security and launch checklist

- Deploy only behind HTTPS.
- Replace the sample admin key with a long random secret held in a secret manager.
- Add authentication and role-based access for dispatch staff and ambulance partners.
- Add phone verification / OTP through an SMS provider.
- Add data retention, privacy notice, consent, encryption and audit logs.
- Verify ambulance permits, fitness, insurance, medical equipment, driver and clinical staff credentials.
- Have local legal and clinical experts review the operating model before launch.
- Configure crash monitoring, backups, alerting, rate limiting and abuse prevention.
- Integrate live partner acceptance before telling customers a vehicle is on the way.

This package is a working native customer-app foundation, not a certified medical-device or emergency-dispatch system.


## Automated APK build (GitHub)

The project includes `.github/workflows/android-build.yml`. Push the source to a GitHub repository on the `main` branch, or run the workflow manually from the repository's Actions tab. GitHub Actions will install the Android SDK, build the debug APK, and expose `jeevanx-debug-apk` as a workflow artifact. The repository must remain private if you do not want to make the source and founder photo public.

You can also run `./BUILD_APK.sh` on Linux/macOS or `gradlew.bat assembleDebug` on Windows after Android Studio / Android SDK are installed.
