# Daraz-Style Product Listing — Flutter Hiring Task 2026

## Run Instructions

```bash
flutter pub get
flutter run
```

**Demo Login:**
- Username: `mor_2314`
- Password: `83r5^_`

---

## Project Structure

```
lib/
├── main.dart
├── api_access.dart                        ← all global Rx objects (your pattern)
├── gen/
│   ├── colors.gen.dart                    ← AppColors
│   └── fonts.gen.dart                     ← FontFamily
├── constants/
│   └── text_font_style.dart               ← TextFontStyle
├── helpers/
│   ├── all_routes.dart
│   ├── navigation_service.dart
│   ├── ui_helpers.dart
│   └── error_message_handler.dart
├── common_widgets/
│   └── waiting_widget.dart
├── networks/
│   ├── rx_base.dart                       ← RxResponseInt base class
│   ├── endpoints.dart                     ← Fakestore endpoints
│   ├── dio/
│   │   └── dio.dart                       ← getHttp / postHttp
│   └── exception_handler/
│       └── data_source.dart
└── features/
    └── daraz/
        ├── model/
        │   ├── product_response_model.dart
        │   └── user_response_model.dart
        ├── data/
        │   ├── rx_post_login/             ← api.dart + rx.dart
        │   ├── rx_get_products/           ← api.dart + rx.dart
        │   ├── rx_get_categories/         ← api.dart + rx.dart
        │   └── rx_get_user_profile/       ← api.dart + rx.dart
        └── presentation/
            ├── screen/
            │   ├── login_screen.dart
            │   └── daraz_home_screen.dart ← core scroll architecture
            └── widget/
                ├── product_card.dart
                ├── shimmer_product_grid.dart
                └── user_profile_sheet.dart
```

---

## Scroll Architecture Explanation

### 1. How Horizontal Swipe Was Implemented

A `PageView` with `physics: ClampingScrollPhysics()` handles left/right tab swiping.
Because `scrollDirection` is `Axis.horizontal`, it **only** consumes horizontal
drag gestures — vertical gestures pass through to the parent `CustomScrollView`.

Bidirectional sync:
- **Tab tap → PageView:** `_tabController.addListener` → `pageController.animateToPage(...)`
- **PageView swipe → Tab:** `onPageChanged` → `tabController.animateTo(...)`

A `bool _syncingTabs` guard prevents circular callback loops.

### 2. Who Owns the Vertical Scroll and Why

**One `CustomScrollView` owns ALL vertical scrolling.**

```
CustomScrollView  (THE single scroll owner)
├── SliverAppBar              ← collapsible banner + search
├── SliverPersistentHeader    ← sticky tab bar (pinned: true)
└── SliverFillRemaining
      └── PageView            ← horizontal only
            └── GridView × 3 ← NeverScrollableScrollPhysics + shrinkWrap
```

Each tab's `GridView` uses:
- `physics: NeverScrollableScrollPhysics()` → never steals vertical gestures
- `shrinkWrap: true` → sizes itself to content, all events go to parent

`RefreshIndicator` wraps the entire `CustomScrollView` → pull-to-refresh
works from any tab at any scroll position.

### 3. Trade-offs and Limitations

| Decision | Benefit | Trade-off |
|---|---|---|
| Single CSV | Zero scroll conflicts | All tabs share one scroll position |
| shrinkWrap GridView | Simple, conflict-free | All items render at once |
| Shared scroll position | Tab switching never jumps | User sees same Y after tab switch |
| ClampingScrollPhysics on PageView | Predictable gestures | No iOS rubber-band on horizontal overscroll |
| Per-category Rx objects | Independent streams, clear ownership | One BehaviorSubject per tab |
