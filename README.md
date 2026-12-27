# WalletWave 💸

A modern personal finance dashboard built with Flutter to track balance, income, expenses, and transactions in real time. Developed as part of the **SkillMe** Flutter Internship (Week 1 foundation + Week 2 interactive workflows + Week 3 local persistence).

## 📱 Screenshot
![WalletWave Dashboard](assets/screenshot.png)


## ✨ Features

### Week 1 — Dashboard Foundation

* **Dynamic Balance Card:** Computes total balance, total income, and total expenses directly from the transaction list using Dart's `.fold()`.
* **Custom Geometric UI:** Indigo-driven palette (`#4F46E5`), subtle `CustomPainter` accents, summary pills, and soft shadows.
* **Category Breakdown Chips:** Horizontally scrollable chips displaying transaction counts per category.
* **Transaction List:** `SliverList.builder` inside a `CustomScrollView` with `TransactionTile`, FontAwesome category icons, formatted dates, and currency amounts.
* **Modular Architecture:** Separation of models, sample data, screens, and reusable widgets.

### Week 2 — Interactive Transactions

* **Add & Edit Form:** Dedicated form screen with validation (`TextFormField`), category selection, income/expense toggle, and `showDatePicker`.
* **In-Place Editing:** Tap any transaction to edit it using its original index without creating duplicates.
* **Swipe-to-Delete + Undo:** `Dismissible` rows with a transparent track, trash icon feedback, and a floating `SnackBar` with **Undo** that restores the item to its original position.
* **Live Search Bar:** Extracted `TransactionSearchBar` widget for real-time title filtering, centered icon alignment, clear button, and outside-tap unfocus (`onTapOutside`).
* **Safe Filtered Actions:** Preserves original list indices and live totals when searching, editing, or deleting.

### Week 3 — Local Persistence & Startup Flow

* **Hive Initialization:** Initializes Hive on startup using `Hive.initFlutter()` inside `main.dart` before mounting `WalletWaveApp`.
* **Persistent Transactions:** Saves, updates, and deletes transactions locally so balances and history survive app restarts.
* **Dashboard Integration:** Connects `DashboardScreen` with persisted local storage while keeping search, edit, and undo workflows responsive.

## 📂 Project Structure

```text

assets/
├── animations/
├── screenshot.png
lib/
├── data/
│   ├── transaction_repository.dart  # Local storage / Hive persistence layer
│   └── transactions_data.dart       # Sample transaction data / seed helpers
├── models/
│   └── transaction.dart             # Transaction data model
├── screens/
│   ├── add_transaction_screen.dart  # Add & edit transaction form
│   └── dashboard_screen.dart        # Main stateful dashboard
├── widgets/
│   ├── balance_card.dart            # Gradient balance card with CustomPainter
│   ├── transaction_search_bar.dart  # Reusable live search bar widget
│   └── transaction_tile.dart        # Reusable transaction list item
└── main.dart                        # App entry point, Hive init, and theme configuration
```


## 🛠️ Tech Stack & Packages

* **Framework:** Flutter
* **Language:** Dart
* **Local Storage:** [hive_flutter](https://pub.dev/packages/hive_flutter)
* **Icons:** [font_awesome_flutter](https://pub.dev/packages/font_awesome_flutter)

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
