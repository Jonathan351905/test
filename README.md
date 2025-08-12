# Accounts App

A Flutter application that displays account information with a modern, responsive UI. The app simulates API calls to a remote server and provides dummy Future data for accounts.

## Features

- **Modern UI Design**: Clean, responsive interface with Material Design principles
- **Dummy Data Service**: Simulates remote API calls with realistic network delays
- **Search Functionality**: Search accounts by name, number, or type
- **Filter System**: Filter accounts by type (Savings, Checking, Investment, Business)
- **Responsive Design**: Adapts to different screen sizes and orientations
- **Pull-to-Refresh**: Refresh account data with pull-to-refresh gesture
- **Account Details**: Tap on accounts to view detailed information
- **Error Handling**: Graceful error handling with retry functionality

## Project Structure

```
lib/
├── main.dart                 # Main application entry point
├── models/
│   └── account_model.dart   # Account data model and state management
├── services/
│   └── account_service.dart # Dummy API service for accounts
├── screens/
│   └── accounts_screen.dart # Main accounts display screen
└── widgets/
    ├── account_card.dart    # Individual account card widget
    └── search_bar.dart      # Custom search bar widget
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.1.3)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or iOS Simulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd account_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run
```

## Architecture

### State Management
The app uses the Provider pattern for state management, with `AccountModel` as the main state provider.

### Service Layer
`AccountService` simulates remote API calls with:
- Network delay simulation (800ms)
- Random data generation
- Error simulation (5% chance)
- Search and filtering capabilities

### Data Model
The `Account` class represents account data with:
- Account identification (ID, name, number)
- Financial information (balance, currency)
- Status and type information
- Transaction history

## UI Components

### Account Card
- Displays account information in a clean card layout
- Color-coded account types and status indicators
- Tap to view detailed account information
- Responsive design for different screen sizes

### Search Bar
- Real-time search functionality
- Clear button for easy reset
- Modern design with shadow effects

### Filter Chips
- Filter accounts by type
- Horizontal scrollable layout
- Visual feedback for selected filters

## Responsive Design

The app is designed to work on various screen sizes:
- **Mobile**: Optimized for phone screens with appropriate spacing
- **Tablet**: Enhanced layout for larger screens
- **Desktop**: Responsive grid layout for desktop applications

## Customization

### Colors
The app uses a consistent color scheme:
- Primary: `#007AFF` (Blue)
- Success: `#28A745` (Green)
- Warning: `#FF9500` (Orange)
- Error: `#DC3545` (Red)
- Neutral: `#6C757D` (Gray)

### Themes
Custom Material Design theme with:
- Rounded corners (12px radius)
- Consistent spacing (16px, 20px, 24px)
- Modern typography
- Subtle shadows and elevations

## Future Enhancements

- Real API integration
- User authentication
- Transaction history
- Account management features
- Push notifications
- Offline support

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the GitHub repository.
