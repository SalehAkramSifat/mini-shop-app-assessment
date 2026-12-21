# Mini Shop App

**Mini Shop** is a lightweight, responsive Flutter e-commerce mobile application powered by the public [DummyJSON Products API](https://dummyjson.com/docs/products). It lets users browse a paginated product catalog, search with live debouncing, filter by category, inspect detailed product information, manage a persistent local shopping cart, complete a simulated checkout flow, and switch between Light and Dark themes.

---

## App Flow & Core Screens

1. **Splash Screen** — Displays the Mini Shop brand screen with a loader before entering the app.
2. **Home (Product Listing)** — A 2-column responsive product grid loading 10 items per page with infinite scroll, 400 ms debounced search, horizontal API category chips (`All` + categories), pull-to-refresh, shimmer placeholders, and a live cart count badge.
3. **Product Details** — Swipeable image gallery with Hero transition, brand, category, rating, stock status, discounted & strikethrough original pricing, description, warranty/shipping/return highlights, `"Add to Cart"`, and `"Purchase"`.
4. **Cart** — Lists added items (preventing duplicates by incrementing quantity), item selection checkboxes, `+`/`−` quantity controls, item removal, line totals, subtotal, fixed `$5.00` delivery charge, and total, persisted locally with `shared_preferences`.
5. **Checkout Summary & Order Success** — Reviews order items, subtotal, fixed `$5.00` delivery charge, and final total; `"Place Order"` clears the cart and opens the confirmation screen.
6. **Settings** — Persisted Light / Dark / System theme switcher and basic app information.

---

## Screenshots

### Core Screens (Light & Dark Mode)

| Home (Light) | Home (Dark) | Product Details (Light) | Product Details (Dark) |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/home_lightmode.jpg" width="180" /> | <img src="assets/screenshots/home_darkmode.jpg" width="180" /> | <img src="assets/screenshots/product_details_lightmode.jpg" width="180" /> | <img src="assets/screenshots/product_details_darkmode.jpg" width="180" /> |

| Cart (Light) | Cart (Dark) | Settings (Light) | Settings (Dark) |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/cart_lightmode.jpg" width="180" /> | <img src="assets/screenshots/cart_darkmode.jpg" width="180" /> | <img src="assets/screenshots/settings_lightmode.jpg" width="180" /> | <img src="assets/screenshots/settings_darkmode.jpg" width="180" /> |

### Loading, Search & Connectivity States

| Shimmer (Light) | Shimmer (Dark) | Search Results (Light) | Search Results (Dark) |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/home_loading_lightmode.jpg" width="180" /> | <img src="assets/screenshots/home_loading_darkmode.jpg" width="180" /> | <img src="assets/screenshots/search_product_lightmode.jpg" width="180" /> | <img src="assets/screenshots/search_product_darkmode.jpg" width="180" /> |

| Empty Search (Light) | Empty Search (Dark) | No Internet (Light) | No Internet (Dark) |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/no_result_lightmode.jpg" width="180" /> | <img src="assets/screenshots/no_result_darkmode.jpg" width="180" /> | <img src="assets/screenshots/no_internet_lightmode.jpg" width="180" /> | <img src="assets/screenshots/no_internet_darkmode.jpg" width="180" /> |

---

## Tech Stack & Architecture

- **Flutter / Dart:** Flutter `3.44.9` (`stable`), Dart `3.12.2`
- **State Management:** `flutter_riverpod` (`^3.5.0`) — chosen for clean separation between UI, state, and data layers, scoped widget rebuilds via `.select()`, and safe lifecycle cleanup (`autoDispose`, `onDispose`).
- **Routing:** `go_router` (`^18.2.1`)
- **Networking:** `dio` (`^5.11.1`) + `connectivity_plus` (`^7.3.2`)
- **Local Storage:** `shared_preferences` (`^2.3.0`) for cart items and theme persistence

### Folder Structure

```text
lib/
├── main.dart
├── app.dart
├── routes/
├── core/
│   ├── constants/
│   ├── errors/
│   ├── extensions/
│   ├── logging/
│   ├── models/
│   ├── network/
│   ├── storage/
│   ├── theme/
│   └── widgets/
└── feature/
    ├── splash/
    │   ├── presentation/
    │   └── provider/
    ├── navbar/
    │   ├── presentation/
    │   │   ├── screen/
    │   │   └── widget/
    │   └── provider/
    ├── home/
    │   ├── data/
    │   ├── model/
    │   ├── state/
    │   ├── provider/
    │   └── presentation/
    │       ├── screen/
    │       └── widget/
    ├── cart/
    │   ├── data/
    │   ├── model/
    │   ├── state/
    │   ├── provider/
    │   └── presentation/
    │       ├── screen/
    │       └── widget/
    └── settings/
        └── presentation/
            └── widget/
```

---

## Getting Started

```bash
# 1. Clone the repository
git clone https://github.com/SalehAkramSifat/mini-shop-app-assessment.git
cd mini-shop-app-assessment

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run

# 4. Run static analysis
flutter analyze
```

---

## Notes / Incomplete Items

- Unit tests (`test/unit/product_model_test.dart`, `test/unit/cart_logic_test.dart`) and widget tests (`test/widget_test.dart`) are included.
- Images currently use standard `Image.network` instead of `cached_network_image`.
- The release APK will be attached with the final submission.
