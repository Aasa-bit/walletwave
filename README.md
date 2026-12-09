# WalletWave 💸

A modern, clean personal finance dashboard built with Flutter to track total balance, income, and expenses at a glance. Developed as part of the Week 1 milestone for the **SkillMe** Flutter Internship.

## 📱 Screenshot

![WalletWave Dashboard](assets/screenshot.png)

## ✨ Features

- **Dynamic Balance Card:** Automatically computes total balance, total income, and total expenses directly from the transaction list using Dart's `.fold()` method.
- **Custom Geometric UI:** Built with an indigo color palette (`#4F46E5`), subtle `CustomPainter` background accents, frosted summary pills, and soft shadows.
- **Category Breakdown Chips:** Horizontal scrollable chips above the transaction list showing the exact count of transactions per category.
- **Categorized Transaction List:** Displays transactions using `ListView.builder` and a custom `TransactionTile` (`ListTile`) with dynamic FontAwesome category icons, formatted dates, and color-coded Indian Rupee (`₹`) amounts.
- **Modular Architecture:** Clean separation between data models, mock data, screens, and reusable UI widgets.

## 📂 Project Structure

```text
lib/
├── data/
│   └── transactions_data.dart   # Hardcoded sample transaction list
├── models/
│   └── transaction.dart         # Transaction data model
├── screens/
│   └── dashboard_screen.dart    # Main dashboard with balance, chips & list
├── widgets/
│   ├── balance_card.dart        # Custom gradient balance card with CustomPainter
│   └── transaction_tile.dart    # Reusable ListTile widget with category icons
└── main.dart                    # App entry point and theme configuration

```

🛠️ Tech Stack & Packages
Framework: Flutter & Dart

Icons: font_awesome_flutter

🚀 Getting Started
Clone the repository:

Bash
git clone [https://github.com/Aasa-bit/walletwave.git](https://github.com/Aasa-bit/walletwave.git)
Navigate to the project directory:

Bash
cd walletwave
Install dependencies:

Bash
flutter pub get
Run the app:

Bash
flutter run
