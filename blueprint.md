# Blueprint: Welfare Scheme Management App

## 1. Overview

This document outlines the architecture, design, and features of the Welfare Scheme Management App. The application is a Flutter-based mobile app designed for Indian citizens to easily access, manage, and utilize funds received from various government welfare schemes. It provides a secure and user-friendly interface to view account balances, track transaction history, and make payments.

## 2. Style, Design, and Features

The application is built using Flutter and adheres to modern design principles and a robust architecture.

### **Architecture**

*   **Structure**: The project follows a feature-first directory structure, with code organized by screens (`lib/screens`), routing (`lib/routing`), and data models (`lib/models`).
*   **State Management**: The `provider` package is used for app-wide state management, specifically for managing the theme (light/dark mode).
*   **Navigation**: The `go_router` package handles declarative routing, providing a clear and maintainable navigation structure, including a shell route for the main app interface.

### **Theme & Styling**

*   **Design System**: The UI is built on **Material Design 3**, ensuring a modern and consistent look and feel.
*   **Color Scheme**: A harmonious color palette is generated using `ColorScheme.fromSeed` with `Colors.deepPurple` as the primary seed color. Both **light and dark themes** are fully supported.
*   **Typography**: Custom fonts are implemented via the `google_fonts` package:
    *   **Oswald** for large display text (e.g., screen titles).
    *   **Roboto** for standard titles and buttons.
    *   **Open Sans** for body text.
*   **Component Styling**: Key widgets like `AppBar`, `ElevatedButton`, and `Card` are centrally styled within the `ThemeData` to ensure UI consistency.

### **Core Features**

#### **1. Authentication**

*   **Login Screen (`/login`)**:
    *   A visually appealing login screen with a gradient background and modern typography.
    *   Users enter their phone number to begin.
    *   An OTP (One-Time Password) input field appears for verification, using the `pinput` package for a polished user experience.
    *   The flow simulates OTP verification and navigates the user to the home screen upon success.

#### **2. Main Application (Shell Route)**

*   **Shell Screen**: A `ShellScreen` wraps the main app content and includes a `BottomNavigationBar` for persistent, top-level navigation between the "Home" and "Transactions" sections.

#### **3. Home Screen (`/home`)**

*   **Profile Summary**: Displays the user's basic information (placeholder name, phone, and Aadhaar number) in a clean, organized `Card`.
*   **Balance Display**: A prominent, styled card highlights the user's available welfare fund balance, making it immediately visible.
*   **Quick Actions**: A "Scan & Pay" `ElevatedButton` is provided for future implementation of QR code-based payments.

#### **4. Transactions Screen (`/transactions`)**

*   **History**: Shows a detailed history of all transactions.
*   **Grouping**: Transactions are logically grouped by date (e.g., "Today", "Yesterday", or the specific date) for easy scanning.
*   **Transaction Details**: Each transaction is represented by a `Card` that clearly shows:
    *   Recipient name.
    *   Transaction time and status (Completed, Pending, Failed).
    *   Amount, styled differently for sent (debit) and received (credit) funds.
    *   Visual indicators (icons and colors) to quickly differentiate between sent (red, upward arrow) and received (green, downward arrow) money.

### **Dependencies**

The project leverages the following key packages:

*   `provider`: For state management.
*   `go_router`: For declarative routing.
*   `google_fonts`: For rich typography.
*   `pinput`: For the OTP input UI.
*   `intl`: For date and number formatting.

## 3. Development Plan (Completed)

This section outlines the steps that were taken to build the initial version of the application.

1.  **Project Initialization**:
    *   A new Flutter project named "myapp" was created.
    *   The `pubspec.yaml` file was updated to include all necessary dependencies.

2.  **Core Architecture Setup**:
    *   Implemented `ThemeProvider` using `ChangeNotifier` to manage light/dark modes.
    *   Defined the application's light and dark `ThemeData` in `lib/main.dart`, including color schemes, text themes, and component styles.

3.  **Routing Implementation**:
    *   Configured `go_router` in `lib/routing/app_router.dart`.
    *   Defined routes for `/login`, `/home`, and `/transactions`.
    *   Created a `ShellRoute` to manage the bottom navigation bar for the main app screens.

4.  **Screen Development**:
    *   Built the `LoginScreen` with phone number and OTP input fields.
    *   Built the `HomeScreen` to display the user profile and balance.
    *   Built the `TransactionsScreen` with sample data to display a grouped list of transactions.
    *   Implemented the `ShellScreen` to host the main navigation structure.

5.  **Data Modeling**:
    *   Created the `Transaction` model in `lib/models/transaction.dart` with enums for `TransactionType` and `TransactionStatus`.

6.  **Code Quality and Refinement**:
    *   Ran `flutter analyze` to identify issues.
    *   Corrected all syntax errors, formatting issues, unused imports, and deprecated API calls.
    *   Ensured the project is clean and free of analysis errors.
    *   This blueprint file was created to document the final state of the initial development.
