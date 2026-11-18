# 🛍️ ShopLite

> **Little finds. Big happiness.**
> A clean, modern shopping app built with **Flutter** and **Cubit (flutter_bloc)**.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State-Cubit%20(flutter__bloc)-536DFE)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey)

---

## ✨ Features

- **Animated splash screen** that runs startup logic in parallel and routes the user to the right page
- **Authentication:** login and logout with a confirmation dialog
- **Product browsing** with a responsive grid (adapts to screen width)
- **Real-time search** and **category filters**
- **Favorites:** add or remove a product in one tap, with a dedicated favorites page
- **Product details** page with image, category, rating, description and price
- **Pull-to-refresh**
- **Polished UX states:** skeleton loading, empty state with *Clear filters*, and an error state with *Try Again*
- Image loading and error fallbacks

---

## 🧱 Tech Stack

| Area | Technology |
|---|---|
| Framework | Flutter and Dart |
| State management | Cubit (`flutter_bloc`) |
| Architecture | Feature-based (data / presentation) |
| Networking | REST API |
| Local storage | Hive (for persisted data) |

---

## 📁 Project Structure

```
lib/
├── features/
│   ├── auth/
│   │   └── presentaion/
│   │       ├── cubit/          # AuthCubit
│   │       └── views/          # LoginView
│   └── products/
│       ├── data/               # ProductModel
│       └── presentaion/
│           ├── cubit/          # ProductCubit, ProductState
│           └── views/          # HomeView, ProductDetails, FavView
├── splash_screen.dart
└── main.dart
```

> Adjust this tree to match your actual folders.

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or newer)
- Dart 3.x
- Android Studio or VS Code with the Flutter extension
- An emulator or a physical device

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/<your-repo>.git

# 2. Go to the project folder
cd <your-repo>

# 3. Install dependencies
flutter pub get

# 4. (If you use Hive generated adapters)
dart run build_runner build --delete-conflicting-outputs

# 5. Run the app
flutter run
```

---

## 🧠 How It Works

1. **Splash** runs the intro animation and startup work together, then opens the next page.
2. **HomeView** asks `ProductCubit` to load products and listens to its states: `loading`, `loaded`, `error`.
3. **Search** calls the cubit's filter method, while **categories** are filtered locally in the view.
4. **Favorites** are toggled through the cubit and shown in `FavView`.

---

## 🗺️ Roadmap

- [ ] Shopping cart and checkout
- [ ] Persistent login (token storage)
- [ ] Dark mode
- [ ] Sort and filter by price and rating
- [ ] Arabic localization (RTL)
- [ ] Unit and widget tests

---

## 🤝 Contributing

Contributions, issues and feature requests are welcome. Feel free to open an issue or submit a pull request.

---

## 👨‍💻 Author

**Abdelrahman Ayman Ragab Anani**
Computer Science graduate | Flutter developer

📧 abduayman8090@gmail.com

---

## 🙏 Acknowledgements

A big thank you to **Eng. [hossam ezzat]** for the guidance, patience and honest feedback throughout this project.

---

## 🇪🇬 نبذة بالعربي

**ShopLite** تطبيق تسوق مبني بـ Flutter وبيستخدم Cubit لإدارة الحالة. فيه تسجيل دخول، عرض منتجات مع بحث وفلترة بالأقسام، مفضلة، وصفحة تفاصيل لكل منتج، مع حالات تحميل وخطأ واضحة.