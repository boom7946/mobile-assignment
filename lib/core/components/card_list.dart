import 'package:flutter/material.dart';

class CardList extends StatelessWidget {
  final Widget icon;
  final Widget title;
  final Widget description;
  final Widget? leading;
  final Color? bgColor;
  final VoidCallback? onTap;

  const CardList({
    super.key,
    this.onTap,
    required this.icon,
    required this.title,
    required this.description,
    this.leading,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bgColor ?? Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 16),
            icon,
            SizedBox(width: 16),
            Flexible(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 1,
                      color: const Color.fromARGB(255, 202, 202, 202),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [title, description],
                      ),
                    ),
                    // Spacer(),
                    if (leading != null) ...[
                      const SizedBox(width: 12),
                      leading!,
                    ],
                    SizedBox(width: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
