# Food Ordering App 🍕

A modern, feature-rich food ordering application built with Flutter and Firebase, providing users with a seamless experience for browsing menus, placing orders, and managing their food delivery preferences.

## 📱 Features

### User Authentication
- Firebase Authentication integration
- Phone number verification with OTP
- Email/password login and registration
- Secure user session management
- Profile management with image upload capabilities

### Food Browsing & Ordering
- Browse food items by categories (Sandwiches, Puffs, and more)
- Detailed product pages with descriptions and pricing
- Interactive food selection with customization options
- Real-time cart management
- Search and filter functionality

### Shopping Cart
- Add/remove items from cart
- Update item quantities
- Real-time price calculations
- Persistent cart state using Provider pattern
- Cart preview and checkout flow

### Payment Integration
- Google Pay integration
- Secure payment processing
- Order confirmation screens
- Payment status tracking

### User Profile
- View and edit profile information
- Upload and update profile pictures
- View order history
- Manage delivery addresses
- Preferences and settings

### Theme Support
- Dark mode support
- Customizable UI themes
- Responsive design for multiple screen sizes

## 🛠️ Tech Stack

- **Framework:** Flutter (SDK >= 2.17.0)
- **Language:** Dart
- **State Management:** Provider
- **Backend:** Firebase
  - Firebase Authentication
  - Cloud Firestore
  - Firebase Core
- **Payment:** Google Pay (pay package)
- **Additional Libraries:**
  - `shared_preferences` - Local data persistence
  - `image_picker` - Image selection from gallery/camera
  - `pinput` - OTP input widgets
  - `cupertino_icons` - iOS-style icons

## 📦 Installation

### Prerequisites
- Flutter SDK (version 2.17.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Firebase account and project setup

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/tushar-patel28/FoodOrderingApp.git
   cd FoodOrderingApp
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Configuration**
   - Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Add your Android/iOS app to the Firebase project
   - Download `google-services.json` (Android) and place it in `android/app/`
   - Download `GoogleService-Info.plist` (iOS) and place it in `ios/Runner/`
   - Enable Authentication methods in Firebase Console
   - Set up Cloud Firestore database

4. **Run the app**
   ```bash
   flutter run
   ```

## 📂 Project Structure

```
lib/
├── main.dart                    # App entry point
├── CartModel.dart              # Cart data model
├── CartPage.dart               # Shopping cart UI
├── categories.dart             # Food categories widget
├── categories_model.dart       # Category data model
├── food_model.dart             # Food item data model
├── food_categories_model.dart  # Food category data model
├── homepagef.dart             # Main home page
├── detail_page.dart           # Food item detail view
├── login.dart                 # Login screen
├── finallogin.dart            # Final login implementation
├── sign.dart                  # Sign up screen
├── signupf.dart              # Final sign up implementation
├── phone.dart                # Phone authentication
├── verify.dart               # OTP verification
├── profile.dart              # User profile page
├── checkout.dart             # Checkout process
├── confirmation page.dart    # Order confirmation
├── confirmation success.dart # Success confirmation
├── PaymentScreen.dart        # Payment processing
├── my_provider.dart          # State management provider
├── preferences.dart          # User preferences
├── DarkThemeStyle.dart       # Dark theme configuration
└── ...                       # Other supporting files
```

## 🎨 Screenshots

*(Add screenshots of your app here)*

## 🔐 Firebase Security Rules

Make sure to configure appropriate security rules in Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /orders/{orderId} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## 🚀 Features in Development

- Order tracking system
- Multiple payment gateway integration
- Restaurant ratings and reviews
- Push notifications for order updates
- Loyalty points and rewards system
- Multi-language support

## 🤝 Contributing

Contributions are welcome! If you'd like to contribute to this project, please follow these steps:

1. Fork the repository
2. Create a new branch (`git checkout -b feature/YourFeature`)
3. Commit your changes (`git commit -m 'Add some feature'`)
4. Push to the branch (`git push origin feature/YourFeature`)
5. Open a Pull Request

## 📝 License

This project is available for educational purposes. Please check with the repository owner for specific licensing terms.

## 👥 Contributors

- Tushar Vimalbhai Patel - [@tushar-patel28](https://github.com/tushar-patel28)
- Siyapatel27 - [@Siyapatel27](https://github.com/Siyapatel27)
- Vraj08 - [@Vraj08](https://github.com/Vraj08)
- Dipschamp - [@Dipschamp](https://github.com/Dipschamp)

## 📧 Contact

For questions or feedback, please reach out to:
- Email: tusharptl1525@gmail.com
- GitHub: [@tushar-patel28](https://github.com/tushar-patel28)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- All contributors who helped shape this project

---

**Note:** This is a student project developed as part of coursework. Make sure to configure your own Firebase project and API keys before running the application.
