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

## 🛠️ Tech Stack & Packages

- **Framework:** Flutter & Dart
- **Icons:** [`font_awesome_flutter`](https://pub.dev/packages/font_awesome_flutter)

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/Aasa-bit/walletwave.git](https://github.com/Aasa-bit/walletwave.git)
   ```
2. **Navigate to the project directory:**
   ```bash
   cd walletwave
   ```
3. **Install dependencies:**
   ```bash
   flutter pub get
   ```
4. **Run the app:**
   ```bash
   flutter run
   ```
