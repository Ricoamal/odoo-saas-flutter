import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class NotificationBadge extends StatelessWidget {
  final int count;
  final VoidCallback? onPressed;
  final bool hasNotifications;

  const NotificationBadge({
    super.key,
    this.count = 0,
    this.onPressed,
    this.hasNotifications = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main notification button with luminous effect
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: hasNotifications ? [
              BoxShadow(
                color: AppTheme.primaryPurple.withOpacity(0.3),
                blurRadius: 12,
                spreadRadius: 2,
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.1),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ] : null,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: hasNotifications 
                      ? AppTheme.primaryPurple.withOpacity(0.2)
                      : Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: hasNotifications 
                        ? AppTheme.primaryPurple.withOpacity(0.5)
                        : Colors.white.withOpacity(0.2),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  hasNotifications ? Icons.notifications_active : Icons.notifications_none,
                  color: hasNotifications ? AppTheme.primaryPurple : Colors.white.withOpacity(0.7),
                  size: 20,
                ),
              ),
            ),
          ),
        ),
        
        // Notification count badge
        if (count > 0)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.4),
                    blurRadius: 6,
                    spreadRadius: 1,
                  ),
                ],
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Text(
                count > 99 ? '99+' : count.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
