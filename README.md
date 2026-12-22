<div align="right">

**English** · [Bahasa Indonesia](README.id.md)

</div>

# Pacu: sports car rental app

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](#tech-stack)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](#tech-stack)
[![Provider](https://img.shields.io/badge/Provider-5C6BC0?style=flat-square)](#tech-stack)

Pacu is a rental app for luxury sports cars. Renters browse featured cars and brands, filter, open a car, book it with pick-up and drop-off dates, and later see their booking history and notifications.

**Product form:** a mobile app for Android and iOS with light and dark themes. It is a UI study with sample cars, not a rental service.

## Table of contents

- [Screenshots](#screenshots)
- [Background](#background)
- [Features](#features)
- [Architecture](#architecture)
- [Tech stack](#tech-stack)
- [Testing](#testing)
- [Status](#status)
- [Getting started](#getting-started)
- [Author](#author)

## Screenshots

|   |   |   |
|---|---|---|
| <img src="assets/img/car1.png" alt="Pacu 1" width="200" /> | <img src="assets/img/detailImg.png" alt="Pacu 2" width="200" /> | <img src="assets/img/bookCarImg.png" alt="Pacu 3" width="200" /> |

## Background

A rental app has to show availability and dates clearly before it asks for a booking. This project practises that flow with a date-time picker, a filter page and Provider for theme and booking state.

## Features

**Browse**
- Home with featured cars and all brands.
- Brand pages and a filter page.
- Car detail with availability.

**Booking**
- Book a car with pick-up and drop-off dates.
- Booking confirmation, history and reminders.

**Account**
- Profile, edit profile and settings with dark mode and language.
- Notifications, help and logout confirmation.

## Architecture

```mermaid
flowchart LR
    U["User"] --> S["Flutter screens"]
    S --> W["Shared widgets and theme"]
    S --> D["Sample data in Dart<br/>no back end"]
```

## Tech stack

| Layer | Technology |
| --- | --- |
| Language and framework | Flutter, Dart (SDK `>=3.1.3 <4.0.0`) |
| State management | Provider |
| Interface | Google Fonts, responsive_sizer, flutter_svg, cached_network_image, intl |
| Animation | animate_do |

## Testing

No project tests yet. The only test is the counter test that `flutter create` generates, and it does not match this app.

## Status

A UI slicing project for practice and portfolio. Screens run on static sample data: there is no back end, real sign-in or payment, and the code is not production ready.

## Getting started

### Requirements

- Flutter 3.13 or a later 3.x release (Dart SDK `>=3.1.3 <4.0.0`)

### Run

```bash
git clone https://github.com/Rizky28eka/pacu.git
cd pacu
flutter pub get
flutter run
```

## Author

**Rizky Eka Haryadi**  
[GitHub](https://github.com/Rizky28eka) · [LinkedIn](https://www.linkedin.com/in/rizky28eka/) · [Portfolio](https://heyeka.io)
