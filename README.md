# 🛍️ TrendStore - Modern E-commerce Flutter App

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

**TrendStore** is a sleek and modern e-commerce mobile application built with Flutter. It provides a seamless shopping experience by fetching real-time product data from a REST API, allowing users to browse through a variety of categories with a premium UI/UX.

---

## 📱 App Preview

<div align="center">
  <img src="assets/img.png" width="350" alt="Home Screen">
  <img src="assets/img_1.png" width="350" alt="Update Product Screen">
</div>

---

## ✨ Key Features

- **🌐 Live Data Fetching:** Integrates with REST APIs to fetch current product information.
- **🎨 Premium UI:** Features a modern, clean, and responsive grid layout.
- **✏️ Product Management:** Ability to update product details including title, price, and description.
- **🚀 Performance Optimized:** Uses efficient state management and optimized widget rebuilds.
- **🛒 Shopping Experience:** Intuitive navigation and interactive elements.

## 🛠️ Tech Stack & Architecture

- **Framework:** [Flutter](https://flutter.dev)
- **Language:** [Dart](https://dart.dev)
- **State Management:** `FutureBuilder` for asynchronous data handling.
- **Networking:** [Http Package](https://pub.dev/packages/http) for API integration.
- **UI Components:** 
  - `font_awesome_flutter` for premium icons.
  - `modal_progress_hud_nsn` for smooth loading states.
- **Architecture:** Clean & Modular (Services, Models, Screens, Widgets).

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK Installed
- Android Studio / VS Code
- A valid API endpoint (e.g., FakeStoreAPI)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/TrendStore-Flutter.git
   ```

2. **Navigate to project directory**
   ```bash
   cd store_app
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

---

## 📂 Project Structure

```text
lib/
├── helper/          # API Helper classes
├── models/          # Data models (ProductModel)
├── screens/         # UI Screens (Home, Update)
├── services/        # API Service logic
├── widgets/         # Reusable custom components
└── main.dart        # Entry point
```

## 🤝 Contributing

Contributions are welcome! If you'd like to improve the app, please:
1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---

<div align="center">
  <p>Built with ❤️ by [Your Name]</p>
  <a href="https://github.com/YOUR_USERNAME">
    <img src="https://img.shields.io/badge/GitHub-Follow-black?style=flat&logo=github" alt="GitHub">
  </a>
</div>
