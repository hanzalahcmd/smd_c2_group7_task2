# 💬 WhatsApp UI Clone — Flutter

A pixel-faithful **WhatsApp UI clone** built with Flutter. Replicates the core home screen experience including Chats, Status, and Calls tabs using Material 3 and WhatsApp's signature green color scheme.

---

## 📱 Screenshots

> _Add your screenshots here_

---

## ✨ Features

- **Chats Tab** — Scrollable chat list with avatars, last message preview, timestamps, and unread message badges
- **Status Tab** — Status list with green ring indicators and an "add status" shortcut for your own entry
- **Calls Tab** — Call history with incoming/outgoing indicators and audio/video call type icons
- **Tab Navigation** — Smooth tab switching with a persistent `TabBar` inside the `AppBar`
- **Dynamic FAB** — Floating action button icon changes contextually per tab (message / camera / add call)
- **WhatsApp Theme** — Authentic color palette (`#075E54` header, `#25D366` accents)
- **Material 3** — Built on the latest Flutter Material design system

---

## 🏗️ Project Structure

```
lib/
└── main.dart
    ├── MyApp                   # App entry point, theme configuration
    ├── WhatsAppHomePage        # Stateful home screen with TabController
    │   ├── _chats              # Sample chat data list
    │   ├── _statuses           # Sample status data list
    │   ├── _calls              # Sample call log data list
    │   ├── _buildChatsTab()    # Chats list view
    │   ├── _buildStatusTab()   # Status list view
    │   └── _buildCallsTab()    # Call log list view
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) `>=3.0.0`
- Dart `>=3.0.0`

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/flutter-whatsapp-clone.git
   cd flutter-whatsapp-clone
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

No external packages are required — this project uses only the Flutter SDK.

---

## 🎨 Color Reference

| Element | Color | Hex |
|---------|-------|-----|
| App bar / Header | WhatsApp Dark Green | `#075E54` |
| FAB / Unread badges / Status ring | WhatsApp Green | `#25D366` |
| Tab indicator | White | `#FFFFFF` |
| Incoming call icon | Green | Flutter `Colors.green` |
| Outgoing call icon | Red | Flutter `Colors.red` |

---

## 📂 Data Structure

All data is currently hardcoded as `List<Map<String, dynamic>>`. Each entry follows these shapes:

**Chat**
```dart
{
  'name': 'John Doe',
  'message': 'Hey! How are you?',
  'time': '10:30 AM',
  'unread': 2,
  'avatar': 'J',
  'color': Colors.blue,
}
```

**Status**
```dart
{
  'name': 'John Doe',
  'time': 'Today, 9:30 AM',
  'avatar': 'J',
  'color': Colors.blue,
  'isOwn': false,
}
```

**Call**
```dart
{
  'name': 'John Doe',
  'time': 'Today, 10:30 AM',
  'avatar': 'J',
  'color': Colors.blue,
  'type': 'video',      // 'video' | 'audio'
  'incoming': true,
}
```

---

## 🔮 Possible Extensions

- Connect to a real backend (Firebase, Supabase, etc.)
- Add a chat detail screen with message bubbles
- Implement real-time messaging via WebSockets
- Add contact search functionality
- Persist data locally with `sqflite` or `hive`
- Add actual camera / status upload support

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
```

No third-party packages required.

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-feature`
3. Commit your changes: `git commit -m 'Add some feature'`
4. Push to the branch: `git push origin feature/my-feature`
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

> **Disclaimer:** This is a UI clone created for educational purposes only. WhatsApp is a trademark of Meta Platforms, Inc. This project is not affiliated with or endorsed by WhatsApp or Meta.
