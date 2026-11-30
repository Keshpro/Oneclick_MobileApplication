# 📱 OneClick – Multi-Service Mobile Application

### One App. Multiple Services. Endless Convenience.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Gemini](https://img.shields.io/badge/Gemini_AI-8E75B2?style=for-the-badge&logo=googlegemini&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3FCF8E?style=for-the-badge&logo=supabase&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

---

## 📖 Project Overview

OneClick is a multi-service mobile application developed using Flutter
and Firebase, designed to bring essential everyday services together
in one convenient digital platform.

The application connects customers with service providers, simplifies
service bookings, supports centralized payment workflows, and provides
access to personal information and transaction records.

OneClick aims to reduce the need for multiple applications by offering
a unified, user-friendly digital experience.

---

## 🎯 Project Objectives

- Centralize essential everyday services in a single application.
- Simplify appointment booking and service management.
- Provide dedicated customer and service provider dashboards.
- Support real-time data synchronization.
- Integrate a common payment system across multiple services.
- Improve user convenience and accessibility.
- Introduce AI-powered healthcare assistance.
- Provide centralized personal and financial record management.

---

## 🚀 Application Modules

| Module | Description |
|---|---|
| 🩺 Doctor | Doctor discovery and appointment management |
| 🤖 AI Assistant | Gemini-powered general healthcare assistance |
| 🛒 Grocery | Online grocery shopping and order management |
| 🍔 Food | Food ordering and checkout management |
| 🛠️ QuickFix | Home maintenance and professional service bookings |
| 🚘 Drink & Drive | Driver and transportation assistance |
| 🔐 Personal Vault | Personal information and financial management |
| 💳 Common Payment | Centralized payment workflow |
| 🔔 Notifications | Service and booking-related updates |
| 📊 Activity Logs | User activities and service history |
| ⚙️ Admin Dashboard | User and service provider management |

---

## ✨ Key Features

### 🩺 Doctor Appointment Management

- Doctor discovery and profile viewing
- Appointment booking
- Appointment scheduling
- Appointment history
- Appointment cancellation and rescheduling
- Doctor dashboard
- Patient profile management
- Payment integration
- Appointment status tracking

### 🤖 Gemini AI Assistant

The Doctor module integrates Gemini through Firebase AI to provide
general healthcare information and help users explore relevant
medical specialties.

- AI-powered conversational assistance
- General healthcare information
- Medical specialty suggestions
- Doctor discovery integration
- Interactive chat interface
- Medical disclaimer

> **Medical Disclaimer:** The AI assistant provides general
> information only and does not replace professional medical
> advice, diagnosis, or treatment.

### 🛒 Grocery Shopping

- Product browsing
- Shopping cart management
- Checkout workflow
- Order placement
- Payment integration
- Order history

### 🍔 Food Ordering

- Food item browsing
- Shopping cart
- Order placement
- Checkout management
- Payment integration
- Order history

### 🛠️ QuickFix – Home Services

- Service provider discovery
- Professional worker profiles
- Service booking
- Customer dashboard
- Worker dashboard
- Booking status management
- Income tracking
- Payment integration

### 🚘 Drink & Drive

- Driver registration
- Driver discovery
- Transportation service requests
- Booking management
- Customer and provider interfaces
- Payment integration

### 🔐 Personal Vault

- Personal information management
- Transaction history
- Expense management
- Financial summaries
- Payment records
- User-specific data access

### 💳 Common Payment System

OneClick uses a shared payment workflow designed to support
multiple application modules.

Supported service modules:

- Doctor
- Grocery
- Food
- QuickFix
- Drink & Drive

Payment features:

- Demo card payment workflow
- Cash on Delivery (where applicable)
- Payment confirmation
- Transaction records
- Personal Vault integration
- Payment status tracking

> **Payment Notice:** Card payments are implemented for academic
> demonstration purposes. No real banking transactions are processed.
> Do not enter real payment card details.

### 🔔 Notifications and Activity Logs

- Booking-related notifications
- Service status updates
- User activity history
- Transaction-related records
- Service activity tracking

### ⚙️ Admin Dashboard

- Administrative account management
- Service provider registration review
- Pending account management
- Provider approval workflows
- User management

---

## 👥 User Roles

| Role | Responsibilities |
|---|---|
| Customer | Browse services, place orders and make bookings |
| Patient | Explore doctors and manage appointments |
| Doctor | Manage patient appointments |
| Worker | Manage home-service bookings |
| Driver | Manage transportation service requests |
| Administrator | Manage users and service provider approvals |

---

## 🛠️ Technology Stack

### Frontend

- Flutter
- Dart
- Material Design

### Backend & Database

- Firebase Authentication
- Cloud Firestore
- Firebase App Check
- Firebase Cloud Functions
- Supabase

### Artificial Intelligence

- Google Gemini
- Firebase AI

### Development Tools

- Visual Studio Code
- Android Studio
- Git
- GitHub
- Firebase CLI
- FlutterFire CLI

---

## 🏗️ System Architecture

```mermaid
flowchart TD
    A[OneClick Flutter Application] --> B[Firebase Authentication]
    A --> C[Service Modules]
    A --> D[Admin Dashboard]

    C --> E[Doctor]
    C --> F[Grocery]
    C --> G[Food]
    C --> H[QuickFix]
    C --> I[Drink and Drive]

    E --> J[Gemini AI Assistant]

    E --> K[Common Payment System]
    F --> K
    G --> K
    H --> K
    I --> K

    K --> L[Cloud Firestore]
    K --> M[Personal Vault]

    D --> L
    C --> L
    L --> N[Notifications and Activity Logs]
```

---

## 📂 Project Structure

```text
OneClick_MobileApplication/
│
├── android/
├── ios/
├── web/
├── assets/
│
├── lib/
│   ├── app/
│   │   └── app.dart
│   │
│   ├── core/
│   │   └── theme/
│   │
│   ├── features/
│   │   ├── auth/
│   │   ├── doctor/
│   │   ├── payment/
│   │   └── other service modules
│   │
│   ├── shared/
│   └── main.dart
│
├── functions/
├── test/
├── pubspec.yaml
├── .gitignore
└── README.md
```

The structure above represents a simplified overview of the
feature-based application architecture.

---

## 🔄 Application Workflow

```mermaid
flowchart TD
    A[Launch OneClick] --> B[Login or Register]
    B --> C[Home Dashboard]
    C --> D[Select Service]
    D --> E[Browse Available Options]
    E --> F[Book Service or Place Order]
    F --> G[Review Details]
    G --> H[Common Payment System]
    H --> I[Confirmation]
    I --> J[Activity Logs]
    I --> K[Personal Vault]
```

---

## ⚙️ Installation and Setup

### Prerequisites

Before running the application, ensure the following tools
are installed:

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Git
- Firebase CLI
- FlutterFire CLI
- Node.js

### Step 01 – Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
```

Navigate to the project directory:

```bash
cd YOUR_REPOSITORY
```

### Step 02 – Install Dependencies

```bash
flutter pub get
```

### Step 03 – Configure Firebase

Login to Firebase:

```bash
firebase login
```

Configure the Firebase project:

```bash
flutterfire configure
```

Configure the required Firebase services:

- Firebase Authentication
- Cloud Firestore
- Firebase App Check
- Firebase AI
- Cloud Functions, where required

Additional backend configuration and an eligible Firebase
billing plan may be required for certain services.

### Step 04 – Check Flutter Environment

```bash
flutter doctor
```

### Step 05 – Run the Application

Run on an Android device or emulator:

```bash
flutter run
```

Run on Chrome:

```bash
flutter run -d chrome
```

### Step 06 – Build the Application

Generate Android APK:

```bash
flutter build apk --release
```

Generate Android App Bundle:

```bash
flutter build appbundle --release
```

Generate web build:

```bash
flutter build web --release
```

---

## 🔒 Security and Data Privacy

The application is designed with the following security
considerations:

- Firebase Authentication
- User-specific data access
- Role-based access control
- Firestore Security Rules
- Firebase App Check
- Protected transaction records
- Secure credential management

Sensitive information such as private API keys, service account
credentials, signing keys, and App Check debug tokens must not
be committed to the public repository.

Production deployment requires additional security testing
and verification.

---

## 🧪 Testing and Code Quality

Run static code analysis:

```bash
flutter analyze
```

Run automated tests:

```bash
flutter test
```

Check code formatting:

```bash
dart format --output=none --set-exit-if-changed lib
```

### Testing Areas

- User authentication
- Role-based navigation
- Appointment booking
- Service booking
- Payment workflows
- Database integration
- User interface functionality
- Input validation
- Error handling

---

## 📸 Application Screenshots

Application screenshots and demonstration materials
can be added to this section.

<!--
Add screenshots using the following format:

![Home Screen](screenshots/home.png)
![Doctor Module](screenshots/doctor.png)
![AI Assistant](screenshots/ai_assistant.png)
![QuickFix](screenshots/quickfix.png)
![Personal Vault](screenshots/personal_vault.png)
![Admin Dashboard](screenshots/admin.png)
-->

---

## 🔮 Future Enhancements

- Production payment gateway integration
- Advanced AI-powered assistance
- Real-time location tracking
- Enhanced push notifications
- Advanced booking analytics
- Intelligent service recommendations
- Multi-language support
- Provider performance analytics
- Improved accessibility
- Application performance optimization

---

## 🎓 Academic Information

| Information | Details |
|---|---|
| Project Name | OneClick |
| Project Type | Multi-Service Mobile Application |
| Module | Mobile Application Development |
| Module Code | SE 303.3 |
| Academic Year | 3rd Year – 1st Semester |
| Development Framework | Flutter |
| Primary Backend | Firebase |
| Project Year | 2026 |
| Purpose | Academic and Educational |

---

## 👨‍💻 Contributors

Developed by the **OneClick Project Team**.

This project represents a collaborative effort involving
application design, software development, backend integration,
database management, artificial intelligence, testing,
and project documentation.

---

## 📄 License

This project was developed for academic and educational purposes.

Reuse and distribution are subject to the applicable permissions
and any separate license provided in the repository.

---

## 🙏 Acknowledgements

Special thanks to our lecturers, project team members, and
everyone who provided guidance and support throughout the
development of this application.

---

<div align="center">

# OneClick

### One Platform. Multiple Possibilities.

**Simplifying Everyday Services Through Technology.**

Developed with ❤️ by the (Group 21 )OneClick Project Team

© 2026 OneClick Project Team

</div>
