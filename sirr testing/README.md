# Sirr Chat - Flutter Implementation

This is a Flutter implementation of a chat screen design from Figma. The app features a modern Arabic chat interface with stories, filters, and a comprehensive chat list.

## Features

- **Status Bar**: Custom status bar with time and system indicators
- **Header**: Logo and navigation buttons with Arabic text support
- **Stories Section**: Horizontal scrollable user stories with avatars
- **Filter Chips**: Categorized chat filters (All, Unread, Scheduled, etc.)
- **Chat List**: Individual chat items with:
  - User avatars with status indicators
  - Unread message counts
  - Message type icons (image, voice, location, etc.)
  - Message status indicators (sent, delivered, read)
  - Typing indicators
  - Business account badges
  - Disappearing message indicators
- **Bottom Navigation**: Three-tab navigation with active state
- **Floating Action Button**: Gradient-styled FAB for new chats
- **Home Indicator**: iOS-style home indicator

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── chat_model.dart      # Data models for chats and users
└── screens/
    └── chat_screen.dart     # Main chat screen implementation
```

## Key Components

### ChatModel
- Comprehensive chat data model with all necessary properties
- Support for different message types and statuses
- Arabic text support

### ChatScreen
- Complete implementation of the Figma design
- Responsive layout with proper spacing
- Arabic RTL text support
- Custom styling matching the design specifications

## Design Specifications

- **Primary Color**: #3656A7 (Blue)
- **Background**: #F7F7F7 (Light Gray)
- **Text Colors**: 
  - Primary: #0A0A0A (Black)
  - Secondary: #767779 (Gray)
  - Accent: #177FFE (Blue)
- **Font**: SF Pro Text (iOS system font)

## Getting Started

1. Ensure you have Flutter SDK installed
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Assets

The implementation uses placeholder image URLs from localhost. In a real implementation, you would:
1. Download the actual images from the Figma design
2. Add them to the `assets/images/` folder
3. Update the `pubspec.yaml` to include the assets
4. Replace the network image URLs with local asset references

## Customization

The app is built with modularity in mind. You can easily:
- Modify colors by updating the Color constants
- Add new message types by extending the MessageType enum
- Customize the chat list by modifying the ChatModel properties
- Add new filter categories by updating the filter list

## Arabic Support

The app includes proper Arabic text support with:
- RTL text alignment
- Arabic font families
- Proper text direction handling
