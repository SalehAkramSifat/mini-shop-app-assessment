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

> _App screenshots will be added here._

| Home | Product Details | Cart | Checkout | Settings |
| :---: | :---: | :---: | :---: | :---: |
| _Pending_ | _Pending_ | _Pending_ | _Pending_ | _Pending_ |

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
├── main.dart                 # App entry point & storage initialization
├── app.dart                  # Root MaterialApp.router, theme & connectivity overlay
├── routes/app_router.dart    # GoRouter route definitions
├── core/                     # Shared network client, theme, storage, constants & reusable widgets
└── feature/
    ├── splash/               # Splash screen & timer controller
    ├── navbar/               # Bottom navigation shell (Home, Cart, Settings)
    ├── home/                 # Product listing, search, categories & product details
    ├── cart/                 # Local cart, checkout summary & order success
    └── settings/             # Theme preferences & app info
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

- Automated unit tests and widget tests (`test/widget_test.dart`) are still pending.
- Images currently use standard `Image.network` instead of `cached_network_image`.
- App screenshots and the release APK will be added with final submission.
