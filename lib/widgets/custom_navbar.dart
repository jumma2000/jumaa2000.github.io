import 'package:flutter/material.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/responsive.dart';

class CustomNavbar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = ['الرئيسية', 'عني', 'أعمالي', 'مهاراتي', 'تواصل'];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 14,
      ),
      color: AppTheme.card.withOpacity(0.85),
      child: Row(
        children: [
          Text(
            AppStrings.shortName,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.accent,
            ),
          ),
          const Spacer(),
          if (!Responsive.isMobile(context))
            Row(
              children: List.generate(items.length, (i) {
                final active = i == currentIndex;
                return TextButton(
                  onPressed: () => onTap(i),
                  child: Text(
                    items[i],
                    style: TextStyle(
                      color: active ? AppTheme.accent : AppTheme.secondary,
                      fontWeight: active ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                );
              }),
            )
          else
            PopupMenuButton<int>(
              icon: const Icon(Icons.menu, color: AppTheme.accent),
              onSelected: onTap,
              itemBuilder: (_) => List.generate(
                items.length,
                (i) => PopupMenuItem(value: i, child: Text(items[i])),
              ),
            ),
        ],
      ),
    );
  }
}
