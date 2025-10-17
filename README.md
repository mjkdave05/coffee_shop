# Brew Cafe - Modern Coffee Shop App

A beautiful and modern Flutter application for a coffee shop, built with MVVM architecture, Riverpod state management, and Material Design 3.

## Features

### Core Functionality
- 🏠 **Home Screen** with coffee discovery and quick actions
- 🛒 **Shopping Cart** with real-time updates and persistent state
- ⭐ **Favorites System** with heart toggle functionality
- 🍵 **Product Details** with customization options
- 💳 **Checkout Flow** with payment processing
- 🎯 **Order Tracking** and history

### Design & UX
- 🎨 **Coffee-inspired Theme** with custom color palette (#6F4E37, #D2B48C, #F5DEB3, #4B2E05)
- ☀️ **Material Design 3** with modern UI components
- 🌟 **Smooth Animations** powered by Flutter Animate
- 📱 **Responsive Design** optimized for mobile devices
- 🎭 **Staggered Animations** for engaging user experience

### Technical Architecture
- 🏗️ **MVVM Pattern** for clean separation of concerns
- 🌊 **Riverpod State Management** for reactive UI updates
- 🧭 **Go Router** for type-safe navigation
- 📦 **Clean Folder Structure** with organized code
- 🔧 **Custom Widgets** for reusable UI components

## Screenshots

The app includes the following screens:
- Splash Screen with animated progress bar
- Home Screen with featured coffees and categories
- Menu Screen for browsing coffee items
- Product Details with customization options
- Shopping Cart with item management
- Checkout flow with payment options
- Order Success confirmation
- User Profile management

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0+) installed
- Dart SDK (3.0.0+) installed
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd coffee_shop
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build Commands

- **Debug build**: `flutter run`
- **Release build**: `flutter build apk --release`
- **Web build**: `flutter build web`
- **Test**: `flutter test`

## Project Structure

```
lib/
├── core/
│   ├── constants/      # App-wide constants
│   ├── routes/         # Navigation setup
│   └── themes/         # App theming
├── models/             # Data models
├── providers/          # Riverpod state providers
├── viewmodels/         # Business logic layer
├── views/              # Screen widgets
└── widgets/            # Reusable UI components
```

## Dependencies

### State Management
- `flutter_riverpod: ^2.5.1` - Reactive state management
- `riverpod_annotation: ^2.3.5` - Code generation for providers

### Navigation & UI
- `go_router: ^14.2.5` - Declarative routing
- `google_fonts: ^6.2.1` - Custom typography
- `flutter_animate: ^4.5.0` - Smooth animations
- `flutter_staggered_animations: ^1.1.1` - Staggered list animations

### Utilities
- `cached_network_image: ^3.4.1` - Image caching
- `intl: ^0.19.0` - Internationalization
- `uuid: ^4.4.2` - Unique ID generation
- `icons_plus: ^5.0.0` - Extended icon library

## Architecture Overview

### MVVM Pattern
- **Models**: Pure data classes with business logic
- **ViewModels**: State management and UI logic
- **Views**: UI components that react to ViewModel changes
- **Providers**: Riverpod state containers

### State Management
The app uses Riverpod for reactive state management:
- Cart state with items and totals
- User profile and favorites
- Coffee menu data
- Navigation state

### Theme System
Custom Material Design 3 theme with:
- Coffee-inspired color scheme
- Poppins typography from Google Fonts
- Consistent spacing and component styles
- Responsive breakpoints

## Development Notes

- 🎯 **Hot Reload**: Use `r` in terminal for instant UI updates
- 🧪 **Testing**: Run `flutter test` to execute unit tests
- 🔧 **Code Generation**: Use `flutter pub run build_runner build` after provider changes
- 📊 **Performance**: Optimized with proper state management and widget reuse

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request
