# 🤝 Contributing to Odoo SaaS Flutter

Thank you for your interest in contributing to Odoo SaaS Flutter! This document provides guidelines and information for contributors.

## 📋 Table of Contents

- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [Code Style](#code-style)
- [Git Workflow](#git-workflow)
- [Pull Request Process](#pull-request-process)
- [Issue Reporting](#issue-reporting)
- [Testing](#testing)
- [Documentation](#documentation)

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0.0+
- Dart SDK 2.17.0+
- Git
- IDE (VS Code, Android Studio, or IntelliJ IDEA)
- Basic knowledge of Flutter and Dart

### Fork and Clone

1. **Fork the repository** on GitHub
2. **Clone your fork**:
   ```bash
   git clone https://github.com/YOUR_USERNAME/odoo-saas-flutter.git
   cd odoo-saas-flutter
   ```
3. **Add upstream remote**:
   ```bash
   git remote add upstream https://github.com/original-owner/odoo-saas-flutter.git
   ```

## 🛠️ Development Setup

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Configure Environment

```bash
# Copy example configuration
cp lib/core/config/app_config.example.dart lib/core/config/app_config.dart

# Update configuration with your settings
```

### 3. Run the Application

```bash
# Development mode
flutter run

# Run tests
flutter test

# Analyze code
flutter analyze
```

### 4. Code Generation

```bash
# Generate code (if using code generation)
flutter packages pub run build_runner build

# Watch for changes
flutter packages pub run build_runner watch
```

## 📝 Code Style

### Dart/Flutter Style Guide

We follow the official Dart style guide and Flutter conventions:

- Use `dart format` to format code
- Follow naming conventions (camelCase for variables, PascalCase for classes)
- Use meaningful variable and function names
- Add comments for complex logic
- Keep functions small and focused

### File Organization

```
lib/
├── core/
│   ├── config/           # Configuration files
│   ├── models/           # Data models
│   ├── providers/        # Riverpod providers
│   ├── services/         # API services
│   └── theme/            # Theme configuration
├── features/
│   ├── feature_name/
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   └── widgets/
│   │   ├── domain/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   └── data/
│   │       └── datasources/
└── shared/
    ├── presentation/
    │   └── widgets/
    └── utils/
```

### Naming Conventions

- **Files**: snake_case (e.g., `user_profile_screen.dart`)
- **Classes**: PascalCase (e.g., `UserProfileScreen`)
- **Variables**: camelCase (e.g., `userName`)
- **Constants**: SCREAMING_SNAKE_CASE (e.g., `API_BASE_URL`)

### Code Comments

```dart
/// A user profile screen that displays user information
/// and allows editing of profile data.
class UserProfileScreen extends ConsumerStatefulWidget {
  /// The user ID to display profile for
  final String userId;
  
  /// Creates a user profile screen
  const UserProfileScreen({
    super.key,
    required this.userId,
  });
  
  @override
  ConsumerState<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends ConsumerState<UserProfileScreen> {
  // Private variables
  late TextEditingController _nameController;
  
  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }
  
  /// Handles the save button press
  Future<void> _handleSave() async {
    // Implementation
  }
}
```

## 🔄 Git Workflow

### Branch Naming

Use descriptive branch names with prefixes:

- `feature/` - New features
- `bugfix/` - Bug fixes
- `hotfix/` - Critical bug fixes
- `refactor/` - Code refactoring
- `docs/` - Documentation updates
- `test/` - Test additions/updates

Examples:
- `feature/user-profile-screen`
- `bugfix/login-authentication`
- `refactor/api-service`
- `docs/readme-update`

### Commit Messages

Use conventional commit format:

```
type(scope): description

[optional body]

[optional footer]
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes
- `refactor`: Code refactoring
- `test`: Test additions/updates
- `chore`: Build/tooling changes

Examples:
```
feat(auth): add biometric authentication support

fix(api): resolve session token refresh issue

docs(readme): update installation instructions

refactor(ui): extract common button widget
```

### Development Workflow

1. **Create a feature branch**:
   ```bash
   git checkout -b feature/amazing-feature
   ```

2. **Make your changes** and commit them:
   ```bash
   git add .
   git commit -m "feat: add amazing feature"
   ```

3. **Push to your fork**:
   ```bash
   git push origin feature/amazing-feature
   ```

4. **Create a Pull Request** on GitHub

5. **Keep your branch updated**:
   ```bash
   git fetch upstream
   git rebase upstream/main
   ```

## 🔀 Pull Request Process

### Before Submitting

1. **Ensure tests pass**:
   ```bash
   flutter test
   flutter analyze
   ```

2. **Update documentation** if needed

3. **Add screenshots** for UI changes

4. **Test on multiple platforms** (Android, iOS, Web)

### Pull Request Template

Use this template when creating a PR:

```markdown
## Description
Brief description of the changes made

## Type of Change
- [ ] Bug fix (non-breaking change which fixes an issue)
- [ ] New feature (non-breaking change which adds functionality)
- [ ] Breaking change (fix or feature that would cause existing functionality to not work as expected)
- [ ] Documentation update

## Testing
- [ ] Unit tests pass
- [ ] Integration tests pass
- [ ] Manual testing completed
- [ ] Tested on Android
- [ ] Tested on iOS
- [ ] Tested on Web

## Screenshots (if applicable)
Add screenshots for UI changes

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-review completed
- [ ] Documentation updated
- [ ] No breaking changes
- [ ] Added tests for new functionality
- [ ] All tests pass
```

### Review Process

1. **Automated checks** must pass
2. **Code review** by maintainers
3. **Address feedback** and make requested changes
4. **Squash commits** if requested
5. **Merge** after approval

## 🐛 Issue Reporting

### Before Reporting

1. **Search existing issues** to avoid duplicates
2. **Check documentation** for solutions
3. **Try the latest version** of the app

### Issue Template

Use this template when reporting issues:

```markdown
## Bug Description
Clear and concise description of the bug

## Steps to Reproduce
1. Go to '...'
2. Click on '...'
3. Scroll down to '...'
4. See error

## Expected Behavior
What you expected to happen

## Actual Behavior
What actually happened

## Environment
- OS: [e.g. Android 12, iOS 15, Windows 11]
- Flutter Version: [e.g. 3.10.0]
- Dart Version: [e.g. 3.0.0]
- Device: [e.g. Samsung Galaxy S21, iPhone 13]

## Additional Information
- Screenshots if applicable
- Logs if applicable
- Any other context
```

## 🧪 Testing

### Writing Tests

1. **Unit Tests**: Test individual functions and classes
2. **Widget Tests**: Test UI components
3. **Integration Tests**: Test complete user flows

### Test Structure

```dart
// test/features/auth/auth_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

void main() {
  group('AuthService', () {
    late AuthService authService;
    late MockApiService mockApiService;

    setUp(() {
      mockApiService = MockApiService();
      authService = AuthService(mockApiService);
    });

    test('login should return user on successful authentication', () async {
      // Arrange
      when(mockApiService.login(any, any))
          .thenAnswer((_) async => User(id: '1', name: 'Test User'));

      // Act
      final result = await authService.login('test@example.com', 'password');

      // Assert
      expect(result, isA<User>());
      expect(result.name, 'Test User');
    });
  });
}
```

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/auth/auth_service_test.dart

# Run tests with coverage
flutter test --coverage
```

## 📚 Documentation

### Code Documentation

- **Document public APIs** with dartdoc comments
- **Add README files** for complex features
- **Update main README** for new features
- **Include examples** in documentation

### Example Documentation

```dart
/// Service for handling user authentication operations.
/// 
/// This service provides methods for user login, logout, and session management.
/// It uses the underlying [ApiService] for HTTP requests.
/// 
/// Example usage:
/// ```dart
/// final authService = AuthService(apiService);
/// final user = await authService.login('user@example.com', 'password');
/// ```
class AuthService {
  final ApiService _apiService;

  AuthService(this._apiService);

  /// Authenticates a user with email and password.
  /// 
  /// Returns a [User] object on successful authentication.
  /// Throws [AuthException] if authentication fails.
  /// 
  /// Parameters:
  /// - [email]: User's email address
  /// - [password]: User's password
  Future<User> login(String email, String password) async {
    // Implementation
  }
}
```

## 🎯 Areas for Contribution

### High Priority
- Bug fixes
- Performance improvements
- Security enhancements
- Accessibility improvements

### Medium Priority
- New features
- UI/UX improvements
- Documentation updates
- Test coverage

### Low Priority
- Code refactoring
- Style improvements
- Minor optimizations

## 🏆 Recognition

Contributors will be recognized in:
- Project README
- Release notes
- Contributor hall of fame
- GitHub contributors page

## 📞 Getting Help

- **Discord**: Join our community server
- **GitHub Discussions**: Use GitHub Discussions for questions
- **Issues**: Create an issue for bugs or feature requests
- **Email**: Contact maintainers directly

## 📄 License

By contributing to this project, you agree that your contributions will be licensed under the same license as the project (MIT License).

---

Thank you for contributing to Odoo SaaS Flutter! 🚀
