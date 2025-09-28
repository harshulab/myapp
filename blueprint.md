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
*   **Color Scheme**: A harmonious color palette is generated using `ColorScheme.fromSeed` with a **classic blue** color as the primary seed color. Both **light and dark themes** are fully supported.
*   **Typography**: The **Noto Sans** font family is used throughout the application, loaded via the `google_fonts` package. Specific text styles are defined in the `appTextTheme`.
*   **Component Styling**: Key widgets like `AppBar`, `ElevatedButton`, and `Card` are centrally styled within the `ThemeData` to ensure UI consistency.

### **Core Features**

#### **1. Authentication**

*   **Login Screen (`/login`)**:
    *   A visually appealing login screen with a gradient background and modern typography.
    *   Users enter their phone number to begin.
    *   An OTP (One-Time Password) input field appears for verification, using the `pinput` package for a polished user experience.
    *   The flow simulates OTP verification and navigates the user to the home screen upon success.

#### **2. Main Application (Shell Route)**

*   **Scaffold With Nav Bar**: A `ScaffoldWithNavBar` widget wraps the main app content and includes a `BottomNavigationBar` for persistent, top-level navigation between the "Home" and "Profile" sections.

#### **3. Home Screen (`/`)**

*   **Balance Card**: A prominent card displays the total balance from all welfare schemes.
*   **Scan & Pay Button**: A large "Scan & Pay" button is available for initiating payments.
*   **Recent Transactions**: A list of recent transactions is displayed, with a "View All" button to navigate to the full transaction history.

#### **4. Profile Screen (`/profile`)**

*   **User Information**: Displays the user's name and phone number in a profile card with a placeholder avatar.
*   **Aadhaar Card**: A section to display the user's masked Aadhaar card number, with an option to view more details.

#### **5. Transactions Screen (`/transactions`)**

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

## 3. Current Plan (Completed)

This section outlines the steps that were taken to implement the latest requested changes.

1.  **Remove Payments Tab**: The "Payments" tab was removed from the bottom navigation bar, and the corresponding screen was deleted.

