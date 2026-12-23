# vet-project-grp-5B
resources for vet project 
INTEGRATED MOBILE APP FOR PET CARE AND SERVICES 
# flutter_application_1
# PawCare Flutter App
A new Flutter project.
PawCare is a Flutter prototype for an integrated pet-care and veterinary services application.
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
   ```sh
   cd flutter_application_1
   ```
3. Install dependencies:
   ```sh
   flutter pub get
   ```
4. Run the app:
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

Planned uses:

- **Authentication and profiles:** sign-up, sign-in, password recovery, and user profile data for pet owners and clinic owners.
- **Pets and health records:** pet details, vaccination history, appointments, and medical-record metadata.
- **Clinics:** clinic listings, contact details, services, and opening hours, used by clinic profiles and “Care near you.”
- **Appointments:** persist booking requests and let clinic owners update their status.
- **Lost-and-found reports:** save report details and store associated pet photos in Supabase Storage.

Database access should be implemented through a separate data/service layer rather than directly in UI widgets. Enable Row Level Security (RLS) and add policies so users can access only the data they are authorized to see or change. Clinic-owner permissions must be verified securely; a role selected in the app must not by itself grant access to clinic management data.

The nearby map and location features will also require a location/maps provider; Supabase can store clinic locations but does not provide the map UI itself.
