# WalletWave 💸

A modern, clean personal finance dashboard built with **Flutter** to track your total balance, income, and expenses at a glance.

Developed as part of the **Week 1 milestone** for the **SkillMe Flutter Internship**.

## 📱 Screenshot

![WalletWave Dashboard](assets/screenshot.png)

## ✨ Features

- **Dynamic Balance Card:** Automatically calculates total balance, income, and expenses from the transaction list using Dart's `.fold()` method.
- **Custom Geometric UI:** Features a modern indigo color palette (`#4F46E5`), subtle `CustomPainter` background accents, frosted summary pills, and soft shadows.
- **Category Breakdown Chips:** Horizontally scrollable chips displaying the exact number of transactions in each category.
- **Categorized Transaction List:** Displays transactions using `SliverList.builder` inside a `CustomScrollView`, featuring:
  - Reusable custom `TransactionTile` widgets.
  - Dynamic Font Awesome category icons.
  - Formatted transaction dates.
  - Color-coded Indian Rupee (`₹`) amounts.
- **Modular Architecture:** Organized codebase with a clear separation of data models, mock data, screens, and reusable UI components.

## 📂 Project Structure

```text
lib/
├── data/
│   └── transactions_data.dart   # Sample transaction data
├── models/
│   └── transaction.dart         # Transaction data model
├── screens/
│   └── dashboard_screen.dart    # Main dashboard screen
├── widgets/
│   ├── balance_card.dart        # Gradient balance card with CustomPainter
│   └── transaction_tile.dart   # Reusable transaction list item
└── main.dart                    # App entry point and theme configuration
```

## 🛠️ Tech Stack & Packages

- **Framework:** Flutter
- **Language:** Dart
- **Icons:** [font_awesome_flutter](https://pub.dev/packages/font_awesome_flutter)

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/Aasa-bit/walletwave.git
```

### 2. Navigate to the project directory

```bash
cd walletwave
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the application

```bash
flutter run
```

---
