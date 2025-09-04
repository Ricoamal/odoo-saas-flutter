import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? email;
  final String? emailSuffix; // For dynamic company emails
  final VoidCallback? onActionPressed;
  final String? actionButtonText;
  final IconData? actionIcon;
  final VoidCallback? onEmailTap; // Custom email tap handler
  
  // Additional parameters for backward compatibility
  final IconData? icon;
  final String? actionText;
  final VoidCallback? onAction;
  final String? companyEmail;

  const EmptyStateWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.email,
    this.emailSuffix,
    this.onActionPressed,
    this.actionButtonText,
    this.actionIcon,
    this.onEmailTap,
    // Backward compatibility parameters
    this.icon,
    this.actionText,
    this.onAction,
    this.companyEmail,
  });

  @override
  Widget build(BuildContext context) {
    // Build the email text dynamically with backward compatibility
    String displayEmail = '';
    if (companyEmail != null) {
      displayEmail = companyEmail!;
    } else if (email != null) {
      displayEmail = email!;
    } else if (emailSuffix != null) {
      // You can customize this logic to build company emails
      displayEmail = 'info@$emailSuffix';
    }

    // Use backward compatibility parameters if main ones are not provided
    final effectiveActionIcon = actionIcon ?? icon ?? Icons.add;
    final effectiveActionText = actionButtonText ?? actionText;
    final effectiveOnAction = onActionPressed ?? onAction;

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(
          MediaQuery.of(context).size.width > 600 ? 24.0 : 16.0, // Reduced padding for small screens
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Smiling face illustration
            Container(
              width: MediaQuery.of(context).size.width > 600 ? 100 : 80, // Reduced sizes for small screens
              height: MediaQuery.of(context).size.width > 600 ? 100 : 80, // Reduced sizes for small screens
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryPurple.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Purple ring around the document
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.primaryPurple,
                          width: 3,
                        ),
                      ),
                    ),
                  ),
                  // Document with face
                  Center(
                    child: Container(
                      width: MediaQuery.of(context).size.width > 600 ? 70 : 60, // Reduced sizes
                      height: MediaQuery.of(context).size.width > 600 ? 85 : 70, // Reduced sizes
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppTheme.primaryPurple.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Face
                          Padding(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.width > 600 ? 12 : 8, // Reduced padding
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Eyes
                                Container(
                                  width: 5, // Reduced size
                                  height: 5, // Reduced size
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryPurple,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 10), // Reduced spacing
                                Container(
                                  width: 5, // Reduced size
                                  height: 5, // Reduced size
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryPurple,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6), // Reduced spacing
                          // Smile
                          Container(
                            width: 18, // Reduced size
                            height: 8, // Reduced size
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: AppTheme.primaryPurple,
                                  width: 2,
                                ),
                              ),
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(8),
                                bottomRight: Radius.circular(8),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12), // Reduced spacing
                          // Text lines
                          Container(
                            width: 45, // Reduced size
                            height: 2,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryPurple.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                          const SizedBox(height: 3), // Reduced spacing
                          Container(
                            width: 55, // Reduced size
                            height: 2,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryPurple.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                          const SizedBox(height: 3), // Reduced spacing
                          Container(
                            width: 35, // Reduced size
                            height: 2,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryPurple.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Sparkle effect
                  Positioned(
                    top: 6, // Reduced position
                    left: 12, // Reduced position
                    child: Container(
                      width: 6, // Reduced size
                      height: 6, // Reduced size
                      decoration: BoxDecoration(
                        color: AppTheme.primaryPurple,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16, // Reduced position
                    left: 6, // Reduced position
                    child: Container(
                      width: 3, // Reduced size
                      height: 3, // Reduced size
                      decoration: BoxDecoration(
                        color: AppTheme.primaryPurple,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24), // Reduced spacing
            // Title
            Text(
              title,
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width > 600 ? 20 : 18, // Reduced font size
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis, // Prevent text overflow
            ),
            const SizedBox(height: 12), // Reduced spacing
            // Subtitle
            Text(
              subtitle,
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width > 600 ? 14 : 13, // Reduced font size
                color: Colors.grey[600],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis, // Prevent text overflow
            ),
            if (displayEmail.isNotEmpty) ...[
              const SizedBox(height: 6), // Reduced spacing
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width > 600 ? 14 : 13, // Reduced font size
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
                  children: [
                    const TextSpan(text: 'to test the email gateway.'),
                    const TextSpan(text: ' '),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: onEmailTap ?? () {
                          // Default email handling - you can customize this
                          // Email tapped: $displayEmail
                        },
                        child: Text(
                          displayEmail,
                          style: const TextStyle(
                            color: AppTheme.primaryPurple,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                          overflow: TextOverflow.ellipsis, // Prevent text overflow
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (effectiveOnAction != null && effectiveActionText != null) ...[
              const SizedBox(height: 24), // Reduced spacing
              ElevatedButton.icon(
                onPressed: effectiveOnAction,
                icon: Icon(effectiveActionIcon),
                label: Text(effectiveActionText!),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryPurple,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width > 600 ? 20 : 16, // Reduced padding
                    vertical: 10, // Reduced padding
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
