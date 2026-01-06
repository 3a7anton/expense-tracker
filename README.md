# 💰 Expense Tracker

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.8.1+-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

A lightweight Flutter expense tracker app with Firebase integration. Track your expenses, view spending patterns, and manage your budget with real-time cloud sync across all your devices.

[Features](#features) • [Screenshots](#screenshots) • [Installation](#installation) • [Usage](#usage) • [Contributing](#contributing)

</div>

---

## ✨ Features

- 📝 **Add & Edit Expenses** - Track expenses with name, amount, date, category, and optional description
- 📊 **Expense Overview** - View all your expenses in a clean, organized list
- 💵 **Total Calculation** - Auto-calculated total with category-wise breakdown
- 🏷️ **Category Filtering** - Filter by Food, Transport, Entertainment, Shopping, Bills, or Other
- 🔍 **Search Functionality** - Quickly find expenses by name
- 🔀 **Smart Sorting** - Sort by date (newest first) or amount (highest to lowest)
- ☁️ **Firebase Sync** - Real-time cloud sync across all devices
- 🎨 **Clean UI** - Modern, intuitive interface built with Flutter
- ⚡ **Provider State Management** - Efficient and reactive state management
- 🗑️ **Swipe to Delete** - Easy expense removal with swipe gestures
- ✏️ **Tap to Edit** - Quick editing with a single tap

## 🏗️ Architecture

### Firebase Structure

```
/expenses
  /expenseId
    name: String
    amount: Number
    date: Timestamp
    category: String
    description: String
    createdAt: Timestamp
```

### Project Structure

```
lib/
├── main.dart                          # App entry point with Provider setup
├── firebase_options.dart              # Firebase configuration
├── models/
│   └── expense.dart                   # Expense model (matches Firebase structure)
├── services/
│   └── firebase_service.dart          # Firestore CRUD operations
├── providers/
│   └── expense_provider.dart          # State management with Provider
└── screens/
    ├── home_screen.dart               # Main screen with list, filters, search
    └── add_edit_expense_screen.dart   # Add/Edit expense form
```

## 🚀 Installation

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)
- Firebase project ([Create one here](https://console.firebase.google.com/))
- Android Studio / VS Code with Flutter extensions
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/3a7anton/expense_tracker.git
cd expense_tracker
```

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Firebase Configuration

**IMPORTANT:** You need to configure Firebase for your project.

#### Option A: Using FlutterFire CLI (Recommended)
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase (run in project root)
flutterfire configure
```

This will automatically generate the `firebase_options.dart` file with correct credentials.

#### Option B: Manual Configuration
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project or use an existing one
3. Add your Android/iOS/Web app
4. Download configuration files:
   - Android: `google-services.json` → `android/app/`
   - iOS: `GoogleService-Info.plist` → `ios/Runner/`
5. Update `lib/firebase_options.dart` with your Firebase credentials

### Step 4: Firebase Firestore Setup
1. Enable **Firestore Database** in your Firebase project
2. Set up Firestore security rules (for development):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /expenses/{expenseId} {
      allow read, write: if true; // Change to auth-based rules in production
    }
  }
}
```

> **Note:** For production, implement proper authentication and security rules.

### Step 5: Run the App

```bash
# Run on connected device/emulator
flutter run

# Run on specific platform
flutter run -d chrome        # Web
flutter run -d android       # Android
flutter run -d ios           # iOS (macOS only)
```

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `firebase_core` | ^3.8.1 | Firebase initialization |
| `cloud_firestore` | ^5.5.1 | Cloud Firestore database |
| `firebase_auth` | ^5.3.3 | Firebase authentication (future use) |
| `provider` | ^6.1.2 | State management |
| `intl` | ^0.19.0 | Date formatting |
| `cupertino_icons` | ^1.0.8 | iOS style icons |

## 📱 Usage

### Adding an Expense
1. Tap the **"Add Expense"** floating action button
2. Fill in the expense details:
   - Name (required)
   - Amount (required)
   - Date (defaults to today)
   - Category (select from dropdown)
   - Description (optional)
3. Tap **"Add Expense"** to save

### Editing an Expense
1. Tap on any expense card in the list
2. Modify the details as needed
3. Tap **"Update Expense"** to save changes

### Deleting an Expense
1. Swipe left on any expense card
2. Tap the delete icon
3. Confirm deletion in the dialog (or it may auto-delete based on implementation)

### Filtering & Sorting
- **Filter by Category:** Use the category dropdown to filter expenses
- **Search:** Use the search bar to find expenses by name
- **Sort:** Toggle between sorting by date or amount

## 🛠️ Tech Stack

- **Framework:** Flutter 3.8.1+
- **Language:** Dart 3.8.1+
- **Backend:** Firebase (Firestore)
- **State Management:** Provider
- **UI Components:** Material Design

## 🚧 Future Enhancements

- [ ] User authentication (Firebase Auth)
- [ ] Budget tracking and alerts
- [ ] Expense analytics and charts
- [ ] Export data to CSV/PDF
- [ ] Recurring expenses
- [ ] Multi-currency support
- [ ] Expense categories customization
- [ ] Dark mode support
- [ ] Offline mode with local storage

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

Please ensure your code follows the existing style and includes appropriate tests.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**ABU AHAD ANTON**

- GitHub: [@3a7anton](https://github.com/3a7anton)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for the backend infrastructure
- The open-source community for various packages and inspiration

## 📞 Support

If you have any questions or run into issues, please open an issue on GitHub.

---

<div align="center">
Made with ❤️ by ABU AHAD ANTON
</div>
1. Swipe left on any expense card
2. Tap the delete icon
3. Confirm deletion in the dialog (or it may auto-delete based on implementation)

### Filtering & Sorting
- **Filter by Category:** Use the category dropdown to filter expenses
- **Search:** Use the search bar to find expenses by name
- **Sort:** Toggle between sorting by date or amount

### Filtering & Searching
- Use category chips to filter by category
- Use the search bar to find expenses by name
- Use the sort menu (top-right) to sort by date or amount

## Known Issues / TODO

- [ ] Replace placeholder API keys in `firebase_options.dart`
- [ ] Add user authentication
- [ ] Add data export functionality
- [ ] Add charts/visualizations
- [ ] Add expense budget limits

## License

This project is for personal/educational use.
