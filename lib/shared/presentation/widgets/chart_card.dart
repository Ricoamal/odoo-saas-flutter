import 'package:flutter/material.dart';

class ChartCard extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget>? actions;

  const ChartCard({
    super.key,
    required this.title,
    required this.child,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(MediaQuery.of(context).size.width > 600 ? 20.0 : 16.0), // Responsive padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: MediaQuery.of(context).size.width > 600 ? null : 18, // Reduced font size for small screens
                    ),
                    overflow: TextOverflow.ellipsis, // Prevent text overflow
                  ),
                ),
                if (actions != null) ...actions!,
              ],
            ),
            SizedBox(height: MediaQuery.of(context).size.width > 600 ? 20 : 16), // Responsive spacing
            child,
          ],
        ),
      ),
    );
  }
}
