import 'package:flutter/material.dart';
import '../theme.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final VoidCallback? onTap;
  const AppCard(
      {super.key,
      required this.child,
      this.padding = const EdgeInsets.all(14),
      this.color = AppColors.card,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: AppColors.shadow, blurRadius: 12, offset: Offset(0, 4))
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color soft;
  const StatusChip(
      {super.key, required this.label, required this.color, required this.soft});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration:
            BoxDecoration(color: soft, borderRadius: BorderRadius.circular(8)),
        child: Text(label,
            style: TextStyle(
                color: color, fontSize: 12, fontWeight: FontWeight.w700)),
      );
}

class LogoMark extends StatelessWidget {
  final double size;
  const LogoMark({super.key, this.size = 96});
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.navyDark, AppColors.blue]),
          borderRadius: BorderRadius.circular(size * 0.26),
          border: Border.all(color: Colors.white, width: size * 0.04),
        ),
        child: Stack(alignment: Alignment.center, children: [
          Icon(Icons.receipt_long, color: Colors.white, size: size * 0.55),
          Positioned(
            bottom: size * 0.14,
            right: size * 0.14,
            child: Container(
              decoration: const BoxDecoration(
                  color: AppColors.green, shape: BoxShape.circle),
              padding: EdgeInsets.all(size * 0.03),
              child: Icon(Icons.check, color: Colors.white, size: size * 0.22),
            ),
          ),
        ]),
      );
}

PreferredSizeWidget backBar(BuildContext context, String title,
    {List<Widget>? actions}) {
  return AppBar(
    title: Text(title),
    // In RTL, arrow_back_ios points right which is "back".
    leading: IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => Navigator.maybePop(context),
    ),
    actions: actions,
  );
}
