# Pocket Finance

<div align="center">

**A clean, offline personal finance tracker built with Flutter**

[Features](#features) • [Screens](#app-screens) • [Tech Stack](#tech-stack) • [Getting Started](#getting-started) • [Project Structure](#project-structure) • [Testing](#testing)

</div>

Pocket Finance helps you record income and expenses, understand spending patterns, and monitor monthly financial activity. Transactions are stored locally, so your financial data remains available on your device without an account or internet connection.

## Features

- **Transaction management** — Add, view, edit, and delete income or expense entries.
- **Detailed records** — Include a title, amount, category, date, and optional notes.
- **Transaction history** — Search records and filter by transaction type or date range.
- **Financial dashboard** — View total balance, income, expenses, and recent activity.
- **Analytics** — Explore category spending, monthly comparisons, and daily spending trends.
- **Currency options** — Choose from PKR, USD, EUR, GBP, INR, AED, SAR, or CAD.
- **Flexible appearance** — Switch between light, dark, or system theme.
- **Offline storage** — Persist data locally with SQLite and preferences.
- **Clear data controls** — Permanently remove all saved transactions with confirmation.

## App Screens

| Home | Transactions | Analytics | Settings |
|---|---|---|---|
| Balance overview and recent transactions | Searchable history with date and type filters | Monthly summaries and charts | Currency, theme, and data management |

## Tech Stack

| Area | Technology |
|---|---|
| Framework | Flutter |
| Language | Dart |
| State management | GetX |
| Local database | SQLite through `sqflite` |
| Preferences | `shared_preferences` |
| Charts | `fl_chart` |
| Formatting | `intl` |
| Identifiers | `uuid` |
| Testing | `flutter_test` and `sqflite_common_ffi` |

## Getting Started

### Prerequisites

- Flutter SDK with Dart `3.14.0` or a compatible later Dart 3 release
- Android Studio or VS Code with the Flutter and Dart extensions
- Android SDK and JDK 17 for Android builds
- A physical device or emulator

Check your local environment:

```bash
flutter doctor
flutter --version
```

### Installation

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd finance_tracker_app
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app:

   ```bash
   flutter run
   ```

To select a specific device, run:

```bash
flutter devices
flutter run -d <device-id>
```

### Android Release Build

The current Android configuration uses a debug signing configuration. For a distributable release, configure a private upload or release keystore before building.

```bash
flutter build apk --release
flutter build appbundle --release
```

Generated artifacts are written to:

- `build/app/outputs/flutter-apk/app-release.apk`
- `build/app/outputs/bundle/release/app-release.aab`

## Project Structure

```text
lib/
├── app/
│   ├── bindings/          # GetX dependency registration
│   ├── routes/            # Named routes and navigation
│   └── theme/             # Colors, typography, and themes
├── core/
│   ├── constants/         # App and currency constants
│   ├── utils/             # Currency and date formatting
│   └── widgets/           # Shared widgets
├── data/
│   ├── datasources/local/ # SQLite and SharedPreferences access
│   ├── models/            # Transaction models and enums
│   └── repositories/      # Data access abstraction
├── features/
│   ├── analytics/         # Charts and financial analytics
│   ├── dashboard/         # Balance overview and quick actions
│   ├── navigation/        # Bottom navigation
│   ├── settings/          # Currency, theme, and data settings
│   └── transactions/      # CRUD, history, filtering, and details
└── main.dart              # Application entry point
```

## Architecture

Pocket Finance follows a feature-oriented layered structure:

```text
UI Screens/Widgets
        ↓
GetX Controllers
        ↓
Repositories
        ↓
SQLite / SharedPreferences
```

- Screens and widgets display reactive state.
- Controllers handle UI state and application workflows.
- Repositories isolate feature code from storage details.
- `DatabaseHelper` manages the `pocket_finance.db` SQLite database.
- `SharedPrefsHelper` stores the selected currency and theme.
- `InitialBinding` registers and lazily creates application dependencies.

## Data Model

Each transaction contains:

| Field | Description |
|---|---|
| `id` | Unique UUID |
| `title` | Transaction name |
| `amount` | Positive transaction amount |
| `category` | Income or expense category |
| `type` | `income` or `expense` |
| `date` | Transaction date |
| `notes` | Optional details |
| `createdAt` | Record creation timestamp |
| `updatedAt` | Most recent update timestamp |

Income categories include Salary, Freelance, Business, Investment, Gift, and Other. Expense categories include Food, Shopping, Transportation, Bills, Healthcare, Education, Entertainment, Rent, Travel, and Other.

## Testing

Run all tests:

```bash
flutter test
```

Run static analysis:

```bash
flutter analyze
```

The test suite currently covers database behavior, financial calculations, and dashboard widget rendering.

## Privacy and Storage

Pocket Finance is designed to work locally:

- No account or login is required.
- No remote database or API is used.
- Transactions are stored in SQLite on the device.
- Currency and theme preferences are stored locally.
- Clearing all data permanently removes the transaction history.

## Development

Format the Dart source:

```bash
dart format lib test
```

Before submitting a change, run:

```bash
dart format lib test
flutter analyze
flutter test
```

