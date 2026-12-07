<div align="center">

# 🛠️ Zuno AI Admin

**The control room for [Zuno AI](https://github.com/Zunairshaikh19/zunoai).** A Flutter Web dashboard to manage AI styles, users, support, push campaigns and the in-app coin economy, live, without shipping an app update.

![Flutter Web](https://img.shields.io/badge/Flutter-Web-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore%20%7C%20Hosting-FFCA28?logo=firebase&logoColor=black)
![Supabase](https://img.shields.io/badge/Supabase-Edge%20Functions-3ECF8E?logo=supabase&logoColor=white)
![Riverpod](https://img.shields.io/badge/State-Riverpod-5C6BC0)

![Admin dashboard](docs/screenshots/dashboard.png)

</div>

## About

Zuno AI Admin is the internal web panel behind the Zuno AI photo app. Admins sign in with Firebase Auth (access is checked against an `admins` collection) and get one place to run the whole product: publish new style prompts, keep an eye on revenue and users, answer support tickets, send push campaigns with coin vouchers, and tune the coin economy that the mobile app reads live.

## Screenshots

| Dashboard | Style prompts |
|:---:|:---:|
| <img src="docs/screenshots/dashboard.png" width="440"> | <img src="docs/screenshots/prompts.jpg" width="440"> |
| **User management** | **Support inbox** |
| <img src="docs/screenshots/users.jpg" width="440"> | <img src="docs/screenshots/support.png" width="440"> |
| **Marketing & vouchers** | **Admin login** |
| <img src="docs/screenshots/marketing.png" width="440"> | <img src="docs/screenshots/login.png" width="440"> |

> Screenshots use demo data. Style thumbnails are sample AI-generated artwork, not the live catalogue.

## Features

**Dashboard**
- Total, premium, free and blocked users at a glance
- Estimated MRR (net of the 15% Play fee, counting only real purchases), active users today, free-to-paid conversion and coins in circulation
- Total and premium prompt counts

**Style prompts**
- Gallery of every style with search, status filters (All, Published, Draft, Needs Cleanup) and paged, live-updating lists
- Add or edit a style: sample image, category, secret prompt, premium flag and audience (unisex, male, female, couple)
- Multi-select bulk actions: publish / unpublish, make premium / free, delete
- Bulk JSON import with de-duplication and progress, plus a CLI importer in `tool/` that avoids browser CORS limits
- Copy image or prompt to the clipboard, flag broken images for cleanup

**Users**
- Table of all users with tier, premium expiry, coins, referrals, last activity and push status
- Block / unblock and grant or extend premium

**Support**
- Ticket inbox with open / resolved state and a full chat thread
- Quick actions next to the chat: block user, grant coins, grant premium

**Marketing**
- Compose push announcements with an optional coin voucher
- Target all users, selected users or one specific user

**Settings & tools**
- Pick the AI image model and API key used for generation (OpenRouter)
- Edit the live coin economy: generation cost, bonuses, ad rewards, limits and streak rewards
- Prompt security: download a backup and move secret prompts to an admin-only collection
- Image storage: move style images to Cloudflare R2 and repair broken image links
- Cost calculator: model price per image, margin check for premium plans, revenue projections in USD and PKR

## Tech stack

| Layer | Tools |
|---|---|
| App | Flutter Web, Dart 3, Riverpod, intl, cached_network_image, shimmer |
| Backend | Firebase Auth, Cloud Firestore, Firebase Storage, Supabase Edge Functions |
| Media | image_picker_web, file_picker, Cloudflare R2 / ImgBB |
| Hosting | Firebase Hosting (`deploy.ps1`) |

## Project structure

```
lib/
├── features/
│   ├── auth/         admin login
│   ├── dashboard/    navigation rail + stats dashboard
│   ├── prompts/      style prompt management, bulk upload
│   ├── users/        user table and actions
│   ├── support/      support ticket inbox
│   ├── marketing/    push notifications and vouchers
│   ├── calculator/   cost and margin calculator
│   └── settings/     AI model, economy, security, storage tools
├── models/           ImagePrompt, UserModel, SupportMessage, ImageModelInfo
└── services/         FirebaseService (all Firestore / Storage / backend calls)
tool/
└── bulk_import_prompts.dart   command-line prompt importer
```

## Getting started

```bash
git clone https://github.com/Zunairshaikh19/zunoai_admin.git
cd zunoai_admin
flutter pub get
flutter run -d chrome
```

Point the `FirebaseOptions` in `lib/main.dart` at your own Firebase project, and add your account's uid to the `admins` collection to get access.

```bash
# Build and deploy to Firebase Hosting
flutter build web --release
firebase deploy --only hosting
```

## Related

- **[Zuno AI](https://github.com/Zunairshaikh19/zunoai)**: the Flutter mobile app this panel manages.
