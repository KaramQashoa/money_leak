# 💸 הכסף נוזל (Money Leak)
 
A local-first subscription tracker built with Flutter. It helps you see where your money goes every month and spot overlapping subscriptions.
 
> 🚧 **Work in progress.** Data is currently kept in memory and is lost when the app closes.
 
## Features
 
**Working now**
- Add subscriptions with category, price, billing cycle, next payment date and trial period
- Monthly total, with yearly plans divided by 12
- Warning when two subscriptions share a category
- Hebrew, Arabic and English, with RTL/LTR layout
- ILS / USD display using a fixed exchange rate
- Dark mode
 
**Planned**
- Local database (Drift / SQLite)
- Real local accounts with salted password hashing (the login screen is UI only for now)
- Payment and trial-end reminders
- Edit and delete subscriptions
- Category insights
- Backup and restore
 
## Tech stack
 
Flutter and Dart. Planned: Drift, Riverpod, flutter_local_notifications.
 
## Run it
 
```bash
git clone https://github.com/KaramQashoa/money_leak.git
cd money_leak
flutter pub get
flutter run -d macos
```
 
## Project structure
 
```text
lib/
├── core/       theme, translations, shared widgets
├── domain/     models and shared data
├── features/   screens: auth, home, categories, subscriptions, settings
└── main.dart
```
 
## About
 
A learning project: I'm picking up Dart and Flutter while building it, with the help of an AI assistant.
 
