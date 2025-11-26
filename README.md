# Chemical Equation Balancer

Una aplicación Flutter profesional para balancear ecuaciones químicas con arquitectura moderna, sistema de temas e internacionalización.

## Features

### ⚗️ Chemical Equation Balancing
- **Automatic balancing** of chemical equations
- **Input validation** with regex for chemical formulas
- **Real-time results** with coefficients display
- **Support for complex equations** with multiple reactants and products
- **Error handling** for invalid equations

### 🔐 Authentication System
- **JWT-based authentication** with secure token storage
- **Professional login interface**
- **Session management** with automatic navigation
- **Error handling** for authentication failures

### 🏗️ Architecture
- **Clean Architecture** with separation of concerns
- **Riverpod** for state management
- **Freezed** for immutable data classes
- **Repository pattern** for API integration
- **Typed exceptions** for robust error handling

### 🎨 Design System
- **Professional theming** with Mexican flag colors
- **Google Fonts** (Montserrat) typography system
- **Responsive cards** and components
- **Loading states** and error messaging
- **Coefficient display** with styled chips

### 🌍 Internationalization
- **Spanish and English** support
- **ARB files** for translations
- **Auto-generated** localization classes

### 🔒 Security & Quality
- **Secure API communication** with JWT tokens
- **Input validation** with chemical equation regex
- **Professional error management**
- **Secure logging** system

## Getting Started

### Prerequisites
- Flutter SDK (>=3.4.3)
- Dart SDK
- IDE with Flutter support

### Installation

1. **Clone the repository**
2. **Install dependencies**:
   ```bash
   flutter pub get
   ```
3. **Generate code**:
   ```bash
   dart run build_runner build
   ```
4. **Generate localizations**:
   ```bash
   flutter gen-l10n
   ```

### Configuration

1. **Update API configuration** in `lib/core/config/app_config.dart`:
   - Change `baseUrl` to your equation balancer API endpoint
   - Current: `http://192.168.0.9:8080`

2. **API Endpoints**:
   - **Login**: `POST /api/v1/auth/login`
   - **Balance**: `POST /api/v1/balance`

3. **Customize theme** in `lib/core/theme/`:
   - Modify colors in `app_theme.dart`
   - Update typography in `app_typography.dart`

## Project Structure

```
lib/
├── core/
│   ├── config/           # App configuration
│   ├── error_handling/   # Error management
│   ├── theme/           # Theme system
│   └── utils/           # Utilities (logging, etc.)
├── data/
│   ├── models/          # Data models (Auth & Balance)
│   ├── network/         # API client
│   └── repositories/    # Auth & Balance repositories
├── features/
│   ├── auth/           # Authentication feature
│   │   ├── provider/   # Login state management
│   │   └── ui/         # Login screen
│   └── balance/        # Equation balancer feature
│       ├── provider/   # Balance state management
│       └── ui/         # Balance screen
├── l10n/               # Internationalization
├── shared/
│   └── widgets/        # Reusable components
└── main.dart
```

## Usage

### Chemical Equation Balancing

1. **Login** with your credentials:
   - Username: `admin`
   - Password: `admin123`

2. **Enter chemical equation**:
   - Format: `Fe2O3 + C -> Fe + CO2`
   - Must follow chemical notation rules
   - Use `->` to separate reactants and products

3. **View results**:
   - Balanced equation with coefficients
   - Individual coefficient values
   - Success/error messages

### API Integration

**Login Request**:
```bash
curl -X POST http://192.168.0.9:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username": "admin", "password": "admin123"}'
```

**Balance Request**:
```bash
curl -X POST http://192.168.0.9:8080/api/v1/balance \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{"equation": "Fe2O3 + C -> Fe + CO2"}'
```

### Input Validation

The app validates chemical equations using regex:
```regex
^\s*([A-Z][a-z]?\d*)+\s*(?:\+\s*([A-Z][a-z]?\d*)+\s*)*\s*->\s*([A-Z][a-z]?\d*)+\s*(?:\+\s*([A-Z][a-z]?\d*)+\s*)*\s*$
```

## API Response Examples

**Login Response**:
```json
{
  "token": "eyJhbGciOiJSUzI1NiJ9...",
  "tokenType": "Bearer",
  "expiresAt": "2025-11-26T15:02:09.198253881Z",
  "user": {
    "username": "admin",
    "email": "admin@apibalanceo.com",
    "firstName": "Admin",
    "lastName": "System",
    "roles": ["ADMIN"]
  }
}
```

**Balance Response**:
```json
{
  "status": "success",
  "original_equation": "Fe2O3 + C -> Fe + CO2",
  "balanced_equation_display": "2 Fe2O3 + 3 C -> 4 Fe + 3 CO2",
  "coefficients": {
    "Fe2O3": 2,
    "C": 3,
    "Fe": 4,
    "CO2": 3
  },
  "message": "La ecuación ha sido balanceada exitosamente."
}
```

## Error Handling

Centralized error handling with typed exceptions:

```dart
try {
  final result = await repository.getData();
  switch (result) {
    case Success():
      // Handle success
    case Failure():
      // Handle error with result.exception
  }
} catch (e) {
  final exception = ErrorHandler.mapException(e);
  final message = ErrorHandler.getErrorMessage(context, exception);
}
```

## Technical Details

- **Flutter SDK**: >=3.4.3
- **State Management**: Riverpod
- **Code Generation**: Freezed + JSON Serializable
- **HTTP Client**: Built-in HTTP package
- **Authentication**: JWT Bearer tokens
- **Validation**: Regex-based chemical equation parsing

## Contributing

1. Follow Clean Architecture patterns
2. Use Riverpod for state management
3. Add proper error handling
4. Include input validation
5. Maintain consistent theming

![Login Screen](screenshots/login-screen.png)
![Balance Screen](screenshots/balancer-screen.png)


## License

This application is provided for educational and development purposes.