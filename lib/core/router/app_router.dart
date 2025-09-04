import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/admin/presentation/screens/provider_dashboard_screen.dart';
import '../../features/admin/presentation/screens/customer_management_screen.dart';
import '../../features/admin/presentation/screens/billing_screen.dart';
import '../../features/admin/presentation/screens/monitoring_screen.dart';
import '../../features/admin/presentation/screens/admin_controls_screen.dart';
import '../../features/admin/presentation/screens/admin_billing_dashboard.dart';
import '../../features/admin/presentation/screens/subscription_plans_screen.dart';
import '../../features/admin/presentation/screens/payment_history_screen.dart';
import '../../features/admin/presentation/screens/admin_support_dashboard.dart';
import '../../features/admin/presentation/screens/support_ticket_management_screen.dart';
import '../../features/admin/presentation/screens/admin_reports_screen.dart';
import '../../features/admin/presentation/screens/provider_support_screen.dart';
import '../../features/admin/presentation/screens/reports_screen.dart';
import '../../features/customer/presentation/screens/customer_dashboard_screen.dart';
import '../../features/customer/presentation/screens/crm_screen.dart';
import '../../features/customer/presentation/screens/sales_screen.dart';
import '../../features/customer/presentation/screens/inventory_screen.dart';
import '../../features/customer/presentation/screens/hr_screen.dart';
import '../../features/customer/presentation/screens/accounting_screen.dart';
import '../../features/customer/presentation/screens/projects_screen.dart';
import '../../features/customer/presentation/screens/profile_screen.dart';
import '../../shared/presentation/widgets/admin_layout.dart';
import '../../shared/presentation/widgets/customer_layout.dart';
import '../../features/admin/presentation/screens/provider_management_screen.dart';
import '../../features/admin/presentation/screens/create_provider_screen.dart';
import '../../features/admin/presentation/screens/provider_details_screen.dart';
import '../../features/admin/presentation/screens/edit_provider_screen.dart';
import '../../features/admin/presentation/screens/user_management_screen.dart';
import '../../features/admin/presentation/screens/user_details_screen.dart';
import '../../features/admin/presentation/screens/subscription_management_screen.dart';
import '../../features/admin/presentation/screens/system_monitoring_screen.dart';
import '../../features/admin/presentation/screens/system_controls_screen.dart';
import '../../features/admin/presentation/screens/provider_revenue_analytics_screen.dart';
import '../../features/admin/presentation/screens/support_ticket_management_screen.dart';
import '../../features/admin/presentation/screens/add_tenant_screen.dart';
import '../../features/customer/presentation/screens/opportunities_screen.dart';
import '../../features/customer/presentation/screens/stock_movements_screen.dart';
import '../../features/customer/presentation/screens/new_lead_screen.dart';
import '../../features/customer/presentation/screens/new_order_screen.dart';
import '../../features/customer/presentation/screens/new_invoice_screen.dart';
import '../../features/admin/presentation/screens/theme_settings_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authNotifierProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      // Handle async authentication state
      if (authState.isLoading) {
        // Still loading, show loading screen
        if (state.matchedLocation != '/loading' && 
            state.matchedLocation != '/splash' &&
            state.matchedLocation != '/login' &&
            state.matchedLocation != '/signup') {
          return '/loading';
        }
        return null;
      }

      if (authState.hasError) {
        // Error occurred, redirect to splash
        if (state.matchedLocation != '/splash') {
          return '/splash';
        }
        return null;
      }

      final user = authState.value;
      final isAuthenticated = user != null;

      // If not authenticated, redirect to splash
      if (!isAuthenticated) {
        if (state.matchedLocation != '/splash' && 
            state.matchedLocation != '/login' && 
            state.matchedLocation != '/signup') {
          return '/splash';
        }
        return null;
      }

      // If authenticated, redirect based on role
      if (user!.isOwner) {
        // Owner routes (super admin)
        if (state.matchedLocation.startsWith('/admin')) {
          return null;
        }
        // Redirect to owner dashboard if accessing other routes
        if (state.matchedLocation.startsWith('/provider') || 
            state.matchedLocation.startsWith('/customer')) {
          return '/admin/dashboard';
        }
        // Default owner route
        if (state.matchedLocation == '/' || state.matchedLocation == '/splash') {
          return '/admin/dashboard';
        }
      } else if (user.isProvider) {
        // Provider routes (admin level 2)
        if (state.matchedLocation.startsWith('/provider')) {
          return null;
        }
        // Redirect to provider dashboard if accessing other routes
        if (state.matchedLocation.startsWith('/admin') || 
            state.matchedLocation.startsWith('/customer')) {
          return '/provider/dashboard';
        }
        // Default provider route
        if (state.matchedLocation == '/' || state.matchedLocation == '/splash') {
          return '/provider/dashboard';
        }
      } else if (user.isTenant) {
        // Tenant routes (customer)
        if (state.matchedLocation.startsWith('/customer')) {
          return null;
        }
        // Redirect to customer dashboard if accessing admin/provider routes
        if (state.matchedLocation.startsWith('/admin') || 
            state.matchedLocation.startsWith('/provider')) {
          return '/customer/dashboard';
        }
        // Default customer route
        if (state.matchedLocation == '/' || state.matchedLocation == '/splash') {
          return '/customer/dashboard';
        }
      }

      return null;
    },
    routes: [
      // Splash and Auth routes
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      
      // Loading route for smooth transitions
      GoRoute(
        path: '/loading',
        builder: (context, state) => Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF1a1a2e),
                  const Color(0xFF16213e),
                ],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                                      child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/logo.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.business,
                            size: 40,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),
                  ),
                  const SizedBox(height: 24),
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Loading...',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      
      // Admin routes with layout (Owner)
      ShellRoute(
        builder: (context, state, child) => AdminLayout(child: child),
        routes: [
          GoRoute(
            path: '/admin/dashboard',
            builder: (context, state) => const AdminDashboardScreen(),
          ),
          GoRoute(
            path: '/admin/providers',
            builder: (context, state) => const ProviderManagementScreen(),
          ),
          GoRoute(
            path: '/admin/providers/create',
            builder: (context, state) => const CreateProviderScreen(),
          ),
          GoRoute(
            path: '/admin/providers/:id',
            builder: (context, state) => ProviderDetailsScreen(
              providerId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: '/admin/providers/:id/edit',
            builder: (context, state) => EditProviderScreen(
              providerId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: '/admin/users',
            builder: (context, state) => const UserManagementScreen(),
          ),
          GoRoute(
            path: '/admin/users/:id',
            builder: (context, state) => UserDetailsScreen(
              userId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: '/admin/subscriptions',
            builder: (context, state) => const SubscriptionManagementScreen(),
          ),
          GoRoute(
            path: '/admin/monitoring',
            builder: (context, state) => const SystemMonitoringScreen(),
          ),
          GoRoute(
            path: '/admin/billing',
            builder: (context, state) => const AdminBillingDashboard(),
          ),
          GoRoute(
            path: '/admin/billing/plans',
            builder: (context, state) => const SubscriptionPlansScreen(),
          ),
          GoRoute(
            path: '/admin/billing/payments',
            builder: (context, state) => const PaymentHistoryScreen(),
          ),
          GoRoute(
            path: '/admin/controls',
            builder: (context, state) => const AdminControlsScreen(),
          ),
          GoRoute(
            path: '/admin/reports',
            builder: (context, state) => const AdminReportsScreen(),
          ),
          GoRoute(
            path: '/admin/support',
            builder: (context, state) => const AdminSupportDashboard(),
          ),
          GoRoute(
            path: '/admin/support-tickets',
            builder: (context, state) => const SupportTicketManagementScreen(),
          ),
          GoRoute(
            path: '/admin/monitoring',
            builder: (context, state) => const SystemMonitoringScreen(),
          ),
          GoRoute(
            path: '/admin/controls',
            builder: (context, state) => const SystemControlsScreen(),
          ),
          GoRoute(
            path: '/admin/customers',
            builder: (context, state) => const CustomerManagementScreen(),
          ),
          GoRoute(
            path: '/admin/add-tenant',
            builder: (context, state) => const AddTenantScreen(),
          ),
          GoRoute(
            path: '/admin/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
          GoRoute(
            path: '/admin/theme-settings',
            builder: (context, state) => const ThemeSettingsScreen(),
          ),
        ],
      ),
      
      // Provider routes with layout
      ShellRoute(
        builder: (context, state, child) => AdminLayout(child: child),
        routes: [
          GoRoute(
            path: '/provider/dashboard',
            builder: (context, state) => const ProviderDashboardScreen(),
          ),
          GoRoute(
            path: '/provider/tenants',
            builder: (context, state) => const CustomerManagementScreen(),
          ),
          GoRoute(
            path: '/provider/tenants/new',
            builder: (context, state) => const AddTenantScreen(),
          ),
          GoRoute(
            path: '/provider/subscriptions',
            builder: (context, state) => const BillingScreen(), // Provider Subscriptions
          ),
          GoRoute(
            path: '/provider/revenue',
            builder: (context, state) => const ReportsScreen(), // Provider Revenue
          ),
          GoRoute(
            path: '/provider/support',
            builder: (context, state) => const ProviderSupportScreen(),
          ),
          GoRoute(
            path: '/provider/revenue-analytics',
            builder: (context, state) => const ProviderRevenueAnalyticsScreen(),
          ),
          GoRoute(
            path: '/provider/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
      
      // Customer routes with layout
      ShellRoute(
        builder: (context, state, child) => CustomerLayout(child: child),
        routes: [
          GoRoute(
            path: '/customer/dashboard',
            builder: (context, state) => const CustomerDashboardScreen(),
          ),
          GoRoute(
            path: '/customer/crm',
            builder: (context, state) => const CrmScreen(),
          ),
          GoRoute(
            path: '/customer/crm/new-lead',
            builder: (context, state) => const NewLeadScreen(),
          ),
          GoRoute(
            path: '/customer/opportunities',
            builder: (context, state) => const OpportunitiesScreen(),
          ),
          GoRoute(
            path: '/customer/sales',
            builder: (context, state) => const SalesScreen(),
          ),
          GoRoute(
            path: '/customer/sales/new-order',
            builder: (context, state) => const NewOrderScreen(),
          ),
          GoRoute(
            path: '/customer/inventory',
            builder: (context, state) => const InventoryScreen(),
          ),
          GoRoute(
            path: '/customer/stock-movements',
            builder: (context, state) => const StockMovementsScreen(),
          ),
          GoRoute(
            path: '/customer/hr',
            builder: (context, state) => const HrScreen(),
          ),
          GoRoute(
            path: '/customer/accounting',
            builder: (context, state) => const AccountingScreen(),
          ),
          GoRoute(
            path: '/customer/accounting/new-invoice',
            builder: (context, state) => const NewInvoiceScreen(),
          ),
          GoRoute(
            path: '/customer/projects',
            builder: (context, state) => const ProjectsScreen(),
          ),
          GoRoute(
            path: '/customer/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF1a1a2e),
              const Color(0xFF16213e),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/logo.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.error_outline,
                          size: 40,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Icon(
                Icons.error_outline, 
                size: 64, 
                color: Colors.red.shade300,
              ),
              const SizedBox(height: 16),
              Text(
                'Navigation Error',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'We encountered an issue while navigating.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1a1a2e),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Go Home'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
});
