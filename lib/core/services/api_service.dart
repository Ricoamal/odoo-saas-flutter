import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/auth_models.dart';
import '../models/user_model.dart';
import '../config/app_config.dart';

class ApiService {
  static const String _baseUrl = AppConfig.baseUrl;
  static const String _storageKey = 'odoo_saas_token';
  
  late final Dio _dio;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  
  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // Add cache interceptor
    _dio.interceptors.add(DioCacheInterceptor(
      options: CacheOptions(
        store: MemCacheStore(),
        policy: CachePolicy.request,
        hitCacheOnErrorExcept: [401, 403],
        maxStale: const Duration(days: 1),
        priority: CachePriority.normal,
      ),
    ));

    // Add auth interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _storage.read(key: _storageKey);
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          // Token expired, try to refresh
          final refreshToken = await _storage.read(key: '${_storageKey}_refresh');
          if (refreshToken != null) {
            try {
              final response = await refreshAuthToken(refreshToken);
              await _storage.write(key: _storageKey, value: response.accessToken);
              
              // Retry original request
              final originalRequest = error.requestOptions;
              originalRequest.headers['Authorization'] = 'Bearer ${response.accessToken}';
              final retryResponse = await _dio.fetch(originalRequest);
              handler.resolve(retryResponse);
              return;
            } catch (e) {
              // Refresh failed, clear tokens
              await _storage.deleteAll();
            }
          }
        }
        handler.next(error);
      },
    ));
  }

  // Authentication endpoints
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
             // For demo purposes, accept any valid email format
       if (request.email.contains('@') && request.password.isNotEmpty) {
         // Create demo user based on email pattern
         UserRole role;
         String name;
         String companyName;
         
         if (request.email.contains('owner')) {
           role = UserRole.owner;
           name = 'Owner User';
           companyName = 'Odoo SaaS Platform';
         } else if (request.email.contains('provider')) {
           role = UserRole.provider;
           name = 'Provider User';
           companyName = 'Demo Provider Inc.';
         } else if (request.email.contains('tenant')) {
           role = UserRole.tenant;
           name = 'Tenant User';
           companyName = 'Demo Company Ltd.';
         } else {
           // Fallback for any other email
           role = UserRole.tenant;
           name = 'Demo User';
           companyName = 'Demo Company';
         }
         
         final user = User(
           id: '1',
           email: request.email,
           name: name,
           companyName: companyName,
           role: role,
           avatar: null,
           createdAt: DateTime.now(),
           isActive: true,
           permissions: null,
           providerId: role == UserRole.tenant ? 'provider_1' : null,
           ownerId: role == UserRole.provider ? 'owner_1' : null,
         );
        
        final response = AuthResponse(
          accessToken: 'demo_token_${user.id}',
          refreshToken: 'demo_refresh_${user.id}',
          tokenType: 'Bearer',
          expiresIn: 3600,
          user: user,
        );
        
        // Store tokens and user data
        await _storage.write(key: _storageKey, value: response.accessToken);
        await _storage.write(key: '${_storageKey}_refresh', value: response.refreshToken);
        await _storage.write(key: 'user_data', value: jsonEncode(user.toJson()));
        
        return response;
      } else {
        throw Exception('Invalid credentials');
      }
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<AuthResponse> signup(SignupRequest request) async {
    try {
      final response = await _dio.post('/auth/signup', data: request.toJson());
      final authResponse = AuthResponse.fromJson(response.data);
      
      // Store tokens
      await _storage.write(key: _storageKey, value: authResponse.accessToken);
      await _storage.write(key: '${_storageKey}_refresh', value: authResponse.refreshToken);
      
      return authResponse;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<RefreshTokenResponse> refreshAuthToken(String refreshToken) async {
    try {
      final request = RefreshTokenRequest(refreshToken: refreshToken);
      final response = await _dio.post('/auth/refresh', data: request.toJson());
      return RefreshTokenResponse.fromJson(response.data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } catch (e) {
      // Ignore logout errors
    } finally {
      await _storage.deleteAll();
    }
  }

  // Customer endpoints
  Future<Map<String, dynamic>> getCustomerDashboard() async {
    try {
      final response = await _dio.get('/customer/dashboard');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getLeads() async {
    try {
      final response = await _dio.get('/crm/leads');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getOpportunities() async {
    try {
      final response = await _dio.get('/crm/opportunities');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getOrders() async {
    try {
      final response = await _dio.get('/sales/orders');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getInvoices() async {
    try {
      final response = await _dio.get('/sales/invoices');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getProducts() async {
    try {
      final response = await _dio.get('/products');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getStockQuantities() async {
    try {
      final response = await _dio.get('/stock/quant');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Admin endpoints
  Future<Map<String, dynamic>> getAdminDashboard() async {
    try {
      final response = await _dio.get('/admin/dashboard');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getCompanies() async {
    try {
      final response = await _dio.get('/admin/providers');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    try {
      final response = await _dio.get('/admin/users');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getSubscriptions() async {
    try {
      final response = await _dio.get('/admin/subscriptions');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Admin Provider Management
  Future<Map<String, dynamic>> getProviderDetails(String id) async {
    try {
      final response = await _dio.get('/admin/providers/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createProvider(Map<String, dynamic> providerData) async {
    try {
      final response = await _dio.post('/admin/providers', data: providerData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateProvider(String id, Map<String, dynamic> providerData) async {
    try {
      final response = await _dio.put('/admin/providers/$id', data: providerData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateProviderStatus(String id, String status) async {
    try {
      final response = await _dio.patch('/admin/providers/$id/status', data: {'status': status});
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> deleteProvider(String id) async {
    try {
      final response = await _dio.delete('/admin/providers/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Admin User Management
  Future<Map<String, dynamic>> getUserDetails(String id) async {
    try {
      final response = await _dio.get('/admin/users/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createUser(Map<String, dynamic> userData) async {
    try {
      final response = await _dio.post('/admin/users', data: userData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateUser(String id, Map<String, dynamic> userData) async {
    try {
      final response = await _dio.put('/admin/users/$id', data: userData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateUserStatus(String id, bool isActive) async {
    try {
      final response = await _dio.patch('/admin/users/$id/status', data: {'is_active': isActive});
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> resetUserPassword(String id, String newPassword) async {
    try {
      final response = await _dio.patch('/admin/users/$id/reset-password', data: {'newPassword': newPassword});
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> deleteUser(String id) async {
    try {
      final response = await _dio.delete('/admin/users/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Admin Subscription Management
  Future<Map<String, dynamic>> getSubscriptionDetails(String id) async {
    try {
      final response = await _dio.get('/admin/subscriptions/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createSubscription(Map<String, dynamic> subscriptionData) async {
    try {
      final response = await _dio.post('/admin/subscriptions', data: subscriptionData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateSubscription(String id, Map<String, dynamic> subscriptionData) async {
    try {
      final response = await _dio.put('/admin/subscriptions/$id', data: subscriptionData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> cancelSubscription(String id) async {
    try {
      final response = await _dio.patch('/admin/subscriptions/$id/cancel');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Admin Billing & Invoicing
  Future<List<Map<String, dynamic>>> getAdminInvoices() async {
    try {
      final response = await _dio.get('/admin/invoices');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getAdminInvoiceDetails(String id) async {
    try {
      final response = await _dio.get('/admin/invoices/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> generateInvoice(Map<String, dynamic> invoiceData) async {
    try {
      final response = await _dio.post('/admin/invoices/generate', data: invoiceData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> markInvoiceAsPaid(String id) async {
    try {
      final response = await _dio.patch('/admin/invoices/$id/mark-paid');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getAdminPayments() async {
    try {
      final response = await _dio.get('/admin/billing/payments');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Admin System Monitoring
  Future<Map<String, dynamic>> getSystemStatus() async {
    try {
      final response = await _dio.get('/admin/system/status');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> toggleMaintenanceMode(bool enabled) async {
    try {
      final response = await _dio.patch('/admin/system/maintenance', data: {'enabled': enabled});
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Admin Reports & Analytics
  Future<Map<String, dynamic>> getRevenueReport({String? period, String? startDate, String? endDate}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (period != null) queryParams['period'] = period;
      if (startDate != null) queryParams['startDate'] = startDate;
      if (endDate != null) queryParams['endDate'] = endDate;
      
      final response = await _dio.get('/admin/reports/revenue', queryParameters: queryParams);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getUsageReport({String? period, String? startDate, String? endDate}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (period != null) queryParams['period'] = period;
      if (startDate != null) queryParams['startDate'] = startDate;
      if (endDate != null) queryParams['endDate'] = endDate;
      
      final response = await _dio.get('/admin/reports/usage', queryParameters: queryParams);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getProviderPerformanceReport() async {
    try {
      final response = await _dio.get('/admin/reports/providers');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantPerformanceReport() async {
    try {
      final response = await _dio.get('/admin/reports/tenants');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Provider endpoints
  Future<List<Map<String, dynamic>>> getProviders() async {
    try {
      final response = await _dio.get('/admin/providers');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getProviderDashboard() async {
    try {
      final response = await _dio.get('/provider/dashboard');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Provider Tenant Management
  Future<List<Map<String, dynamic>>> getProviderTenants() async {
    try {
      final response = await _dio.get('/provider/tenants');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getProviderTenantDetails(String id) async {
    try {
      final response = await _dio.get('/provider/tenants/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createProviderTenant(Map<String, dynamic> tenantData) async {
    try {
      final response = await _dio.post('/provider/tenants', data: tenantData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateProviderTenant(String id, Map<String, dynamic> tenantData) async {
    try {
      final response = await _dio.put('/provider/tenants/$id', data: tenantData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateProviderTenantStatus(String id, String status) async {
    try {
      final response = await _dio.patch('/provider/tenants/$id/status', data: {'status': status});
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> deleteProviderTenant(String id) async {
    try {
      final response = await _dio.delete('/provider/tenants/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Provider Subscriptions
  Future<List<Map<String, dynamic>>> getProviderSubscriptions() async {
    try {
      final response = await _dio.get('/provider/subscriptions');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getProviderSubscriptionDetails(String id) async {
    try {
      final response = await _dio.get('/provider/subscriptions/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createProviderSubscription(Map<String, dynamic> subscriptionData) async {
    try {
      final response = await _dio.post('/provider/subscriptions', data: subscriptionData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateProviderSubscription(String id, Map<String, dynamic> subscriptionData) async {
    try {
      final response = await _dio.put('/provider/subscriptions/$id', data: subscriptionData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> cancelProviderSubscription(String id) async {
    try {
      final response = await _dio.patch('/provider/subscriptions/$id/cancel');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Provider Revenue Reports
  Future<Map<String, dynamic>> getProviderRevenueReport({String? period, String? startDate, String? endDate}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (period != null) queryParams['period'] = period;
      if (startDate != null) queryParams['startDate'] = startDate;
      if (endDate != null) queryParams['endDate'] = endDate;
      
      final response = await _dio.get('/provider/reports/revenue', queryParameters: queryParams);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Provider Support Center
  Future<List<Map<String, dynamic>>> getProviderSupportTickets() async {
    try {
      final response = await _dio.get('/provider/support/tickets');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createProviderSupportTicket(Map<String, dynamic> ticketData) async {
    try {
      final response = await _dio.post('/provider/support/tickets', data: ticketData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateProviderSupportTicketStatus(String id, String status) async {
    try {
      final response = await _dio.patch(
        '/provider/support/tickets/$id/status',
        data: {'status': status},
      );
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> reassignProviderSupportTicket(String id, Map<String, dynamic> reassignmentData) async {
    try {
      final response = await _dio.patch(
        '/provider/support/tickets/$id/reassign',
        data: reassignmentData,
      );
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getProviderSystemAlerts() async {
    try {
      final response = await _dio.get('/provider/support/alerts');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Tenant endpoints
  Future<Map<String, dynamic>> getTenantDashboard() async {
    try {
      final response = await _dio.get('/tenant/dashboard');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Tenant CRM Module
  Future<List<Map<String, dynamic>>> getTenantLeads() async {
    try {
      final response = await _dio.get('/tenant/crm/leads');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantLeadDetails(String id) async {
    try {
      final response = await _dio.get('/tenant/crm/leads/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createTenantLead(Map<String, dynamic> leadData) async {
    try {
      final response = await _dio.post('/tenant/crm/leads', data: leadData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantLead(String id, Map<String, dynamic> leadData) async {
    try {
      final response = await _dio.put('/tenant/crm/leads/$id', data: leadData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> deleteTenantLead(String id) async {
    try {
      final response = await _dio.delete('/tenant/crm/leads/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getTenantOpportunities() async {
    try {
      final response = await _dio.get('/tenant/crm/opportunities');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Tenant Sales Module
  Future<List<Map<String, dynamic>>> getTenantOrders() async {
    try {
      final response = await _dio.get('/tenant/sales/orders');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantOrderDetails(String id) async {
    try {
      final response = await _dio.get('/tenant/sales/orders/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createTenantOrder(Map<String, dynamic> orderData) async {
    try {
      final response = await _dio.post('/tenant/sales/orders', data: orderData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantOrderStatus(String id, String status) async {
    try {
      final response = await _dio.patch('/tenant/sales/orders/$id/status', data: {'status': status});
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getTenantQuotations() async {
    try {
      final response = await _dio.get('/tenant/sales/quotations');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> generateTenantQuotation(Map<String, dynamic> quotationData) async {
    try {
      final response = await _dio.post('/tenant/sales/quotations', data: quotationData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Tenant Inventory Module
  Future<List<Map<String, dynamic>>> getTenantProducts() async {
    try {
      final response = await _dio.get('/tenant/inventory/products');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantProductDetails(String id) async {
    try {
      final response = await _dio.get('/tenant/inventory/products/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createTenantProduct(Map<String, dynamic> productData) async {
    try {
      final response = await _dio.post('/tenant/inventory/products', data: productData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantProduct(String id, Map<String, dynamic> productData) async {
    try {
      final response = await _dio.put('/tenant/inventory/products/$id', data: productData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantProductStock(String id, int quantityChange) async {
    try {
      final response = await _dio.patch('/tenant/inventory/products/$id/stock', data: {'quantityChange': quantityChange});
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getTenantStockMovements() async {
    try {
      final response = await _dio.get('/tenant/inventory/stock-movements');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Tenant HR Module
  Future<List<Map<String, dynamic>>> getTenantEmployees() async {
    try {
      final response = await _dio.get('/tenant/hr/employees');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantEmployeeDetails(String id) async {
    try {
      final response = await _dio.get('/tenant/hr/employees/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createTenantEmployee(Map<String, dynamic> employeeData) async {
    try {
      final response = await _dio.post('/tenant/hr/employees', data: employeeData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantEmployee(String id, Map<String, dynamic> employeeData) async {
    try {
      final response = await _dio.put('/tenant/hr/employees/$id', data: employeeData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getTenantAttendance() async {
    try {
      final response = await _dio.get('/tenant/hr/attendance');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> recordTenantAttendance(Map<String, dynamic> attendanceData) async {
    try {
      final response = await _dio.post('/tenant/hr/attendance', data: attendanceData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getTenantLeaves() async {
    try {
      final response = await _dio.get('/tenant/hr/leaves');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Tenant Accounting Module
  Future<List<Map<String, dynamic>>> getTenantInvoices() async {
    try {
      final response = await _dio.get('/tenant/accounting/invoices');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantInvoiceDetails(String id) async {
    try {
      final response = await _dio.get('/tenant/accounting/invoices/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createTenantInvoice(Map<String, dynamic> invoiceData) async {
    try {
      final response = await _dio.post('/tenant/accounting/invoices', data: invoiceData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantInvoice(String id, Map<String, dynamic> invoiceData) async {
    try {
      final response = await _dio.put('/tenant/accounting/invoices/$id', data: invoiceData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> markTenantInvoiceAsPaid(String id) async {
    try {
      final response = await _dio.patch('/tenant/accounting/invoices/$id/mark-paid');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getTenantPayments() async {
    try {
      final response = await _dio.get('/tenant/accounting/payments');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> recordTenantPayment(Map<String, dynamic> paymentData) async {
    try {
      final response = await _dio.post('/tenant/accounting/payments', data: paymentData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantFinancialReports() async {
    try {
      final response = await _dio.get('/tenant/accounting/reports');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Tenant Projects Module
  Future<List<Map<String, dynamic>>> getTenantProjects() async {
    try {
      final response = await _dio.get('/tenant/projects');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantProjectDetails(String id) async {
    try {
      final response = await _dio.get('/tenant/projects/$id');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createTenantProject(Map<String, dynamic> projectData) async {
    try {
      final response = await _dio.post('/tenant/projects', data: projectData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantProjectStatus(String id, String status) async {
    try {
      final response = await _dio.patch('/tenant/projects/$id/status', data: {'status': status});
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getTenantTasks() async {
    try {
      final response = await _dio.get('/tenant/projects/tasks');
      return List<Map<String, dynamic>>.from(response.data['data'] ?? []);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createTenantTask(Map<String, dynamic> taskData) async {
    try {
      final response = await _dio.post('/tenant/projects/tasks', data: taskData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantProjectTimeline(String id) async {
    try {
      final response = await _dio.get('/tenant/projects/$id/timeline');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Tenant Profile & Settings
  Future<Map<String, dynamic>> getTenantProfile() async {
    try {
      final response = await _dio.get('/tenant/profile');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantProfile(Map<String, dynamic> profileData) async {
    try {
      final response = await _dio.put('/tenant/profile', data: profileData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getTenantCompanySettings() async {
    try {
      final response = await _dio.get('/tenant/settings/company');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTenantCompanySettings(Map<String, dynamic> companyData) async {
    try {
      final response = await _dio.put('/tenant/settings/company', data: companyData);
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> changeTenantPassword(String currentPassword, String newPassword) async {
    try {
      final response = await _dio.patch('/tenant/settings/change-password', data: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      });
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Utility methods
  Future<String?> getStoredToken() async {
    return await _storage.read(key: _storageKey);
  }

  Future<void> clearTokens() async {
    await _storage.deleteAll();
  }

  Exception _handleError(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return Exception('Connection timeout. Please check your internet connection.');
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          final message = error.response?.data?['message'] ?? 'An error occurred';
          return Exception('Error $statusCode: $message');
        case DioExceptionType.cancel:
          return Exception('Request was cancelled');
        default:
          return Exception('Network error occurred');
      }
    }
    return Exception('An unexpected error occurred');
  }
}
