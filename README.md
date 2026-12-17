# 💰 Expense Tracker (SpendWise)

A feature-rich, modern Flutter application designed to help users effortlessly track their income, manage expenses, set budgets, and visualize financial analytics with a clean and responsive UI supporting both Light and Dark modes.

---

## ✨ Key Features

- **Dashboard & Overview**: Quick view of total balance, monthly income, expenses, and budget tracking cards.
- **Transaction Management**: Add, view, edit, and delete income and expense transactions categorized by type and date.
- **Advanced Analytics**:
  - **Category Distribution**: Interactive pie charts (`fl_chart`) showing spending breakdowns per category.
  - **Daily Expenses Calendar**: Integrated calendar (`table_calendar`) highlighting daily expense markers and totals.
- **Local Persistence**: Secure and fast local data storage using SQLite (`sqflite`).
- **State Management**: Reactive state management powered by the `provider` package.
- **Theme Support**: Seamless switching between Light and Dark themes with customizable color palettes.
- **Onboarding & Splash**: Engaging onboarding flow (`smooth_page_indicator`) and branded splash screen (`flutter_native_splash`).

---

## 🛠️ Tech Stack & Packages

- **Framework**: [Flutter](https://flutter.dev) (Dart SDK `^3.11.5`)
- **State Management**: `provider` (`^6.1.5`)
- **Local Database**: `sqflite` (`^2.4.2`)
- **Charts & Visualization**: `fl_chart` (`^0.70.2`)
- **Calendar**: `table_calendar` (`^3.1.2`)
- **Date Formatting**: `intl` (`^0.19.0`)
- **UI & UX Helpers**:
  - `smooth_page_indicator` (`^1.2.1`)
  - `shared_preferences` (`^2.5.2`)
  - `flutter_native_splash` (`^2.4.4`)
  - `flutter_launcher_icons` (`^0.13.1`)

---

## 📁 Project Architecture

```text
lib/
├── core/
│   ├── theme/          # App colors, themes, dark/light styling
│   └── widgets/        # Reusable custom UI components
├── data/
│   ├── local/          # SQLite database helper and migrations
│   └── models/         # Transaction data models
├── features/
│   ├── add_transaction/# Add/Edit transaction flows
│   ├── analytics/      # Pie charts and calendar analytics
│   ├── expense/        # Splash screen & startup logic
│   ├── home/           # Dashboard, balance card, budget cards
│   ├── onboarding/     # Onboarding walkthrough pages
│   └── transactions/   # Transaction history and details
├── providers/          # Theme and Transaction state providers
└── main.dart           # App entry point
```

---

## 🚀 Getting Started

### Prerequisites
Make sure you have Flutter installed on your machine:
- [Flutter Installation Guide](https://docs.flutter.dev/get-started/install)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/expense_tracker.git
   cd expense_tracker
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

---

## 🎨 Assets & Generation

To regenerate app icons or native splash screens after modifying assets:
- **Launcher Icons:**
  ```bash
  flutter pub run flutter_launcher_icons:main
  ```
- **Native Splash Screen:**
  ```bash
  flutter pub run flutter_native_splash:create
  ```

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
