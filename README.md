# vet-project-grp-5B
resources for vet project 
clayton make the readme put what u did in here to know about it take help of copilot 
# PawCare
PawCare is a Flutter application prototype for integrated pet care, veterinary
appointments, clinic management, and community lost-and-found support.
The app provides separate interfaces for **pet owners** and **clinic owners**.
Both interfaces run from a shared in-app data model and do not currently require
or connect to a backend.
-clayton:
## Frontend Development – Work Completed
## Features
I was responsible for developing and modifying the Flutter frontend of the PawCare application. The following screens and features have been worked on:
### Pet Owner
### 1. Authentication
- Modified the Sign In screen UI.
- Created the Forgot Password screen.
- Worked on the authentication navigation flow.
- Sign in with role selection and create an account
- View a personalized pet-care dashboard
- Add, view, and manage pet profiles
- Browse nearby care services and community lost/found reports
- Book appointments and view appointment confirmations
- View upcoming and past pet appointments
- Update profile information and notification preferences
- Access health, medical-record, and vaccination screens
- Use help and support screens
### 2. Pet Owner Dashboard
- Developed and modified the Home Dashboard.
- Added pet information display.
- Added quick-action sections for booking veterinary appointments, finding nearby pet services and submitting lost or found reports.
- Added upcoming appointment information.
- Integrated the owner bottom navigation.
### Clinic Owner
### 3. Pet Management
- Created the Add Pet screen.
- Created the My Pets screen.
- Modified the Pet Profile screen.
- Created the Pet Appointments screen.
- Worked on displaying individual pet information.
- View clinic dashboard activity and appointment summaries
- Accept or decline appointment requests
- View upcoming and completed appointments
- Mark accepted appointments as completed
- Upload or attach PDF, JPG, JPEG, or PNG medical records
- Enter vaccination information for completed appointments
- Edit clinic profile and clinic opening hours
- View and manage clinic community alerts
- Navigate between clinic tools using the clinic bottom navigation
### 4. Appointment Management
- Modified the Book Appointment screen.
- Modified the Appointment Confirmation screen.
- Created the My Appointments screen.
- Worked on appointment navigation and status display.
## Screens and Navigation
### 5. Clinic Management
- Developed and modified the Clinic Dashboard.
- Created the Clinic Appointment Store for managing appointment data.
- Created the Clinic Appointments screen.
- Implemented Upcoming and Completed appointment filters.
- Added functionality to mark appointments as completed.
- Worked on the Appointment Requests screen.
- Modified the Clinic Profile screen.
- Created the Edit Clinic Profile screen.
- Worked on the Clinic Navigation screen.
- Modified the Clinic Hours screen navigation and layout.
The app starts at `SignInScreen`. The selected role determines the destination:
### 6. Medical Records and Vaccination Records
- Implemented the medical record upload interface on the clinic side.
- Added the ability for veterinary clinic users to upload medical records after completing an appointment.
- Added support for PDF, JPG, JPEG and PNG file selection.
- Added vaccination record entry functionality for completed appointments.
- Added medical record upload status indicators on appointment cards.
- Worked on storing uploaded record information in the frontend appointment store.
- **Pet Owner** opens the owner dashboard and owner bottom navigation.
- **Clinic Owner** opens the clinic dashboard and clinic bottom navigation.
### 7. Community Features
- Modified the Care Near You screen.
- Worked on the Community Alerts screen.
- Created the Report Submitted screen.
- Worked on the Lost and Found reporting flow.
The main implementation areas are:
### 8. Profile and Navigation
- Modified the My Profile screen.
- Developed and modified the Owner Bottom Navigation.
- Worked on navigation between the different pet owner sections.
- Worked on clinic-side bottom navigation and screen navigation.
```text
flutter_application_1/lib/
├── core/                 # Shared colors and theme
├── screens/
│   ├── appointments/     # Booking and appointment screens
│   ├── auth/             # Sign in, sign up, and password recovery
│   ├── clinic/           # Clinic dashboard and management
│   ├── community/        # Lost-and-found reporting
│   ├── explore/          # Nearby care discovery
│   ├── health/           # Medical and vaccination records
│   ├── home/             # Pet-owner dashboard
│   ├── notification/     # Notification settings
│   ├── pets/             # Pet creation and profile screens
│   ├── profile/          # Pet-owner profile
│   ├── services/         # Nearby service details
│   └── support/          # Help and support
├── widgets/
│   └── owner_bottom_navigation.dart
└── main.dart             # Application entry point
```
### 9. Additional Screens and Project Configuration
- Created or worked on screens within the following modules:
  - Health
  - Notifications
  - Services
  - Support
- Updated `pubspec.yaml` with project dependencies.
- Updated `pubspec.lock`.
- Updated the macOS Flutter plugin registration file.
## Requirements
### Main Files and Directories Worked On
- Flutter SDK compatible with Dart `^3.14.0`
- Dart/Flutter tooling
- One supported platform target:
  - Android
  - iOS
  - Web
  - Windows
  - macOS
  - Linux
- `lib/screens/appointments/`
- `lib/screens/auth/`
- `lib/screens/clinic/`
- `lib/screens/community/`
- `lib/screens/explore/`
- `lib/screens/health/`
- `lib/screens/home/`
- `lib/screens/notification/`
- `lib/screens/pets/`
- `lib/screens/profile/`
- `lib/screens/services/`
- `lib/screens/support/`
- `lib/widgets/owner_bottom_navigation.dart`
Check the local toolchain with:
INTEGRATED MOBILE APP FOR PET CARE AND SERVICES 
# flutter_application_1
# PawCare Flutter App
A new Flutter project.
PawCare is a Flutter prototype for an integrated pet-care and veterinary services application.
```sh
flutter doctor
```
## Getting Started
## Overview
This project is a starting point for a Flutter application.
The app provides separate experiences for pet owners and clinic owners:
A few resources to get you started if this is your first Flutter project:
- Pet-owner sign-in and sign-up
- Pet profile management
- Veterinary appointment booking and confirmation
- Nearby pet-care service discovery
- Lost-and-found community reports
- Clinic owner dashboard and appointment requests
- Clinic business profile, opening hours, and community alerts
- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)
The app currently starts on the sign-in screen. Signing in routes to the pet-owner or clinic-owner interface based on the selected role.
For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
## Project Structure
- `lib/main.dart` - app entry point, theme, and initial route
- `lib/core/` - shared colors and theme resources
- `lib/screens/auth/` - sign-in and sign-up screens
- `lib/screens/home/` - pet-owner dashboard
- `lib/screens/pets/` - pet profile screen
- `lib/screens/appointments/` - appointment booking and confirmation
- `lib/screens/explore/` - nearby care discovery
- `lib/screens/community/` - lost-and-found reports
- `lib/screens/clinic/` - clinic dashboard and clinic management screens
- `lib/screens/profile/` - pet-owner profile
- `lib/widgets/` - shared widgets such as owner navigation
- `test/` - Flutter widget tests
## Setup
1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Open this directory:
1. Clone the repository:
   ```sh
   cd flutter_application_1
   git clone https://github.com/velroy-fernandes05/vet-project-grp-5B.git
   cd vet-project-grp-5B/flutter_application_1
   ```
3. Install dependencies:
2. Install dependencies:
   ```sh
   flutter pub get
   ```
4. Run the app:
3. Run the app:
   ```sh
   flutter run
   ```
## Current Status
Authentication is currently UI-only: submitted credentials and selected roles are not verified by a backend. The pet, appointment, clinic, and report screens primarily use local or hardcoded data, and persistence is not implemented.
The current `test/widget_test.dart` is still the default Flutter counter test. It looks for a counter value and a `+` button, neither of which exists in PawCare, so it does not test the current application and must be replaced with tests for the PawCare screens.
## Improvements
- Add real authentication and role-based authorization for pet owners and clinic owners.
- Connect app features to a backend or database for users, pets, clinics, appointments, lost-and-found reports, and community alerts.
- Replace hardcoded sample data with typed models and state-management or repository layers.
- Replace the default counter test with focused widget tests for sign-in role selection, navigation, appointment booking, and clinic request flows.
- Add form validation and clear loading, success, and error states.
- Add user-facing password recovery and account verification flows.
- Improve accessibility through semantics, keyboard navigation, text scaling, and sufficient color contrast.
- Add responsive layouts for tablets, desktop, and smaller mobile screens.
- Add image assets and persistent pet, clinic, and report images.
- Add routing, localization, and configuration support for environments such as development and production.
- Run `flutter analyze` and add CI for formatting, analysis, tests, and builds.
## Planned Backend: Supabase
PawCare plans to use [Supabase](https://supabase.com/) for its PostgreSQL database, authentication, and file storage. The current screens use sample or local UI data; Supabase is not integrated yet.
4. Use one of the available device targets shown by Flutter:
Planned uses:
   ```sh
   flutter devices
   flutter run -d <device-id>
   ```
- **Authentication and profiles:** sign-up, sign-in, password recovery, and user profile data for pet owners and clinic owners.
- **Pets and health records:** pet details, vaccination history, appointments, and medical-record metadata.
- **Clinics:** clinic listings, contact details, services, and opening hours, used by clinic profiles and “Care near you.”
- **Appointments:** persist booking requests and let clinic owners update their status.
- **Lost-and-found reports:** save report details and store associated pet photos in Supabase Storage.
## Dependencies
Database access should be implemented through a separate data/service layer rather than directly in UI widgets. Enable Row Level Security (RLS) and add policies so users can access only the data they are authorized to see or change. Clinic-owner permissions must be verified securely; a role selected in the app must not by itself grant access to clinic management data.
The Flutter project uses:
The nearby map and location features will also require a location/maps provider; Supabase can store clinic locations but does not provide the map UI itself.
- `material_ui` for shared UI components
- `cupertino_icons` for Cupertino icons
- `file_picker` for selecting medical record files
- `flutter_dropzone` for desktop/web file-drop support
- `flutter_lints` for development analysis rules
Dependency declarations are maintained in
[`flutter_application_1/pubspec.yaml`](flutter_application_1/pubspec.yaml).
## Development
Run static analysis:
```sh
cd flutter_application_1
flutter analyze
```
Format source files:
```sh
dart format lib test
```
Run the available test suite:
```sh
flutter test
```
> The current generated widget test is still the default Flutter counter test
> and does not validate PawCare screens. Replace it with PawCare-focused tests
> before relying on it as a release check.
## Current Data and Storage
PawCare currently uses sample, hardcoded, or in-memory state:
- Authentication validates screen input but does not authenticate against a
  backend.
- Pet, appointment, clinic, and report data is not persisted across app restarts.
- `ClinicAppointmentStore` keeps clinic appointments and uploaded record metadata
  in static in-memory collections.
- `ValueNotifier` revisions notify clinic screens when stored appointment data
  changes.
- File selection is supported, but selected files are not uploaded to remote
  storage.
## Recent Changes
The frontend was expanded in the latest development work to include:
- Pet-owner authentication, dashboard, pet management, and profile flows
- Appointment booking, confirmation, pet appointment, and owner appointment views
- Clinic dashboard, appointment requests, appointment status, clinic hours, and
  clinic profile management
- In-app clinic appointment storage with upcoming/completed filtering
- Medical-record file selection and vaccination-record entry
- Lost-and-found reporting and report-confirmation screens
- Nearby care and service-detail screens
- Notification, health, and support screens
- Owner and clinic navigation components
- Updated Flutter dependencies and plugin registration
## Planned Improvements
- Add real authentication and role-based authorization
- Add Supabase or another backend for users, pets, clinics, appointments,
  records, and community reports
- Persist pets, profiles, and selected files
- Replace static sample data with typed models and repository/state-management
  layers
- Add loading, empty, success, and error states
- Replace the default counter test with focused widget and integration tests
- Add CI for formatting, analysis, tests, and builds
- Improve responsive layouts, accessibility, localization, and configuration
‎vet-project-grp-5B/flutter_application_1/README.md‎
+98
-11
Lines changed: 98 additions & 11 deletions
Original file line number	Diff line number	Diff line change
# flutter_application_1
# PawCare Flutter App
A new Flutter project.
PawCare is an integrated pet-care and veterinary-services Flutter prototype.
It includes separate experiences for pet owners and clinic owners.
## Getting Started
The app starts on the sign-in screen. Selecting a role routes the user to:
This project is a starting point for a Flutter application.
- **Pet Owner**: owner dashboard, pets, appointments, services, community reports,
  health records, profile, notifications, and support
- **Clinic Owner**: clinic dashboard, appointment requests, appointments,
  records, clinic profile, opening hours, and community alerts
A few resources to get you started if this is your first Flutter project:
## Prerequisites
- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)
- Flutter SDK with Dart `^3.14.0`
- Flutter-supported device, emulator, or browser
For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
Verify the environment:
```sh
flutter doctor
```
## Run Locally
From the repository root:
```sh
cd flutter_application_1
flutter pub get
flutter run
```
List available targets and run on a specific one:
```sh
flutter devices
flutter run -d <device-id>
```
## Project Structure
```text
lib/
├── core/                 # App colors and shared theme resources
├── screens/
│   ├── appointments/     # Booking and appointment management
│   ├── auth/             # Sign in, sign up, and password recovery
│   ├── clinic/           # Clinic workflows and in-memory appointment store
│   ├── community/        # Lost-and-found reports
│   ├── explore/          # Nearby care discovery
│   ├── health/           # Medical and vaccination records
│   ├── home/             # Pet-owner dashboard
│   ├── notification/     # Notification settings
│   ├── pets/             # Pet creation and profiles
│   ├── profile/          # Pet-owner profile
│   ├── services/         # Nearby service details
│   └── support/          # Help and support
├── widgets/              # Shared owner navigation
└── main.dart             # App entry point
```
## Development Checks
```sh
flutter pub get
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```
## Data and Limitations
This is currently a frontend prototype:
- Login and registration do not call an authentication service.
- Pet, appointment, clinic, report, and record data is mostly sample or
  in-memory data.
- Clinic appointment and record data resets when the app restarts.
- `file_picker` is used for medical-record selection, but files are not uploaded
  to remote storage.
- The generated counter smoke test in `test/widget_test.dart` is not meaningful
  for PawCare and should be replaced with tests for the sign-in role selection,
  owner navigation, appointment booking, and clinic request flows.
## Key Dependencies
- `material_ui`
- `cupertino_icons`
- `file_picker`
- `flutter_dropzone`
- `flutter_lints`
See `pubspec.yaml` for versions and `pubspec.lock` for the resolved dependency set.
## Suggested Next Steps
- Connect authentication and data to Supabase or another backend
- Add persistent users, pets, clinics, appointments, records, and reports
- Replace static/in-memory state with typed repositories or state management
- Add form validation and loading/error/empty states
- Implement remote file storage
- Add PawCare-specific widget and integration tests
- Add CI formatting, analysis, test, and build checks
