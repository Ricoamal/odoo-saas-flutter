// Example configuration file
// Copy this file to app_config.dart and update with your settings

class AppConfig {
  // Odoo Configuration
  static const String baseUrl = 'https://your-odoo-domain.com'; // Update this to your Odoo server URL
  static const String odooBaseUrl = 'https://your-odoo-domain.com'; // Update this to your Odoo server URL
  
  // Development/Staging URLs (uncomment and use as needed)
  // static const String baseUrl = 'https://staging-api.odoo-saas.com';
  // static const String baseUrl = 'http://localhost:8069';
  
  // Odoo API Endpoints
  static const String apiVersion = '/api/v1';
  static const String odooApiVersion = '/api/v1';
  static const String authEndpoint = '$baseUrl$apiVersion/auth';
  static const String adminEndpoint = '$baseUrl$apiVersion/admin';
  static const String providerEndpoint = '$baseUrl$apiVersion/provider';
  static const String tenantEndpoint = '$baseUrl$apiVersion/tenant';
  
  // Odoo-specific endpoints
  static const String odooAuthEndpoint = '$odooBaseUrl/web/session/authenticate';
  static const String odooApiEndpoint = '$odooBaseUrl/web/dataset';
  
  // App Configuration
  static const String appName = 'Odoo SaaS';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'A modern SaaS front-end for Odoo with role-based access control';
  
  // Feature Flags
  static const bool enableAnalytics = true;
  static const bool enablePushNotifications = false;
  static const bool enableRealTimeUpdates = false;
  
  // Timeouts
  static const int connectionTimeout = 30; // seconds
  static const int receiveTimeout = 30; // seconds
  
  // Cache Configuration
  static const int cacheMaxAge = 86400; // 24 hours in seconds
  static const int cacheMaxStale = 86400; // 24 hours in seconds
  
  // File Upload Configuration
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedFileTypes = [
    'image/jpeg',
    'image/png',
    'image/gif',
    'application/pdf',
    'application/msword',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  ];
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const String passwordRegex = r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]';
  
  // UI Configuration
  static const double defaultBorderRadius = 12.0;
  static const double defaultElevation = 4.0;
  static const double defaultIconSize = 24.0;
  static const double defaultSpacing = 16.0;
  
  // Colors (can be overridden by theme)
  static const String primaryColorHex = '#6366F1';
  static const String accentColorHex = '#EC4899';
  static const String successColorHex = '#00D4AA';
  static const String errorColorHex = '#FF1744';
  static const String warningColorHex = '#F59E0B';
  
  // Environment
  static const String environment = 'production'; // 'development', 'staging', 'production'
  
  // Odoo Configuration
  static const String defaultDatabase = 'odoo_main';
  static const bool enableMultiTenancy = true;
  static const bool enableRealTimeUpdates = true;
  
  // Debug Configuration
  static const bool enableDebugLogging = false;
  static const bool enableNetworkLogging = false;
  
  // Security
  static const bool enableCertificatePinning = false;
  static const bool enableBiometricAuth = false;
  
  // Performance
  static const bool enableImageCompression = true;
  static const bool enableLazyLoading = true;
  static const bool enableCaching = true;
}
