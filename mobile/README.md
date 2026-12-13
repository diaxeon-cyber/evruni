# EVRUNI Mobile

Flutter application targeting Android and iOS.

## Current status

This is the initial UI bootstrap. It does not yet authenticate users or call production APIs.
No balance, payment, generation, or account data is mocked as real.

## Run

```bash
cd mobile
flutter pub get
flutter run
```

## Backend integration plan

The app is intended to use the existing Evruni account and backend on evruni.ru / evruni.com.
Before wiring authentication and wallet features, inspect the deployed backend's actual routes,
session/token model, CSRF requirements, and account/currency behavior. The mobile app must
never create a second wallet or calculate an independent balance.

Configure the production API base only after the backend contract is verified.
