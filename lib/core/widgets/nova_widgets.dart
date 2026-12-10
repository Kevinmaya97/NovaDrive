import 'dart:io';

import 'package:flutter/foundation.dart';

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/nova_theme.dart';
import '../formatters.dart';

class NovaCard extends StatelessWidget {
  const NovaCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(NovaTheme.cardPadding),
    this.gradient,
    this.borderColor,
    this.onTap,
  });
  final Widget child;
  final EdgeInsets padding;
  final Gradient? gradient;
  final Color? borderColor;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(NovaTheme.cardRadius),
      child: Ink(
        padding: padding,
        decoration: BoxDecoration(
          gradient: gradient ?? NovaTheme.cardGradient,
          borderRadius: BorderRadius.circular(NovaTheme.cardRadius),
          border: Border.all(color: borderColor ?? NovaColors.border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: child,
      ),
    ),
  );
}

class NovaGradientCard extends NovaCard {
  const NovaGradientCard({
    super.key,
    required super.child,
    super.padding,
    super.onTap,
  }) : super(
         gradient: NovaTheme.heroGradient,
         borderColor: NovaColors.emeraldDark,
       );
}

class NovaButton extends StatelessWidget {
  const NovaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.expanded = true,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expanded;
  @override
  Widget build(BuildContext context) => Opacity(
    opacity: onPressed == null ? .45 : 1,
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          height: 52,
          decoration: BoxDecoration(
            gradient: NovaTheme.actionGradient,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: NovaColors.bright.withValues(alpha: .6)),
          ),
          child: Row(
            mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: NovaColors.background),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: NovaColors.background,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class NovaOutlinedButton extends StatelessWidget {
  const NovaOutlinedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, color: NovaColors.emerald, size: 20),
    label: Text(label),
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(52),
      side: const BorderSide(color: NovaColors.emerald),
      foregroundColor: NovaColors.text,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
    ),
  );
}

class NovaIconButton extends StatelessWidget {
  const NovaIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.badge = false,
    this.tooltip,
  });
  final IconData icon;
  final VoidCallback onPressed;
  final bool badge;
  final String? tooltip;
  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      IconButton.filledTonal(
        onPressed: onPressed,
        tooltip: tooltip,
        icon: Icon(icon, color: NovaColors.textSecondary),
        style: IconButton.styleFrom(
          backgroundColor: NovaColors.elevated,
          minimumSize: const Size(44, 44),
        ),
      ),
      if (badge)
        const Positioned(
          right: 4,
          top: 3,
          child: CircleAvatar(radius: 4, backgroundColor: NovaColors.expense),
        ),
    ],
  );
}

class NovaMetricCard extends StatelessWidget {
  const NovaMetricCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.accent = NovaColors.emerald,
    this.detail,
    this.compact = false,
  });
  final IconData icon;
  final String value;
  final String label;
  final Color accent;
  final String? detail;
  final bool compact;
  @override
  Widget build(BuildContext context) => NovaCard(
    padding: EdgeInsets.all(compact ? 7 : 12),
    child: Row(
      children: [
        NovaIconSurface(icon: icon, color: accent, size: compact ? 30 : 42),
        SizedBox(width: compact ? 6 : 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: compact ? 9 : 12,
                  color: NovaColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: TextStyle(
                  fontSize: compact ? 14 : 18,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        if (detail != null) NovaStatusBadge(label: detail!, color: accent),
      ],
    ),
  );
}

class NovaIconSurface extends StatelessWidget {
  const NovaIconSurface({
    super.key,
    required this.icon,
    this.color = NovaColors.emerald,
    this.size = 42,
  });
  final IconData icon;
  final Color color;
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: .13),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Icon(icon, size: size * .55, color: color),
  );
}

class NovaStatusBadge extends StatelessWidget {
  const NovaStatusBadge({
    super.key,
    required this.label,
    this.color = NovaColors.emerald,
    this.icon,
  });
  final String label;
  final Color color;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .14),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
        ],
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    ),
  );
}

class NovaProgressBar extends StatelessWidget {
  const NovaProgressBar({super.key, required this.value, this.height = 12});
  final double value;
  final double height;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(height),
    child: SizedBox(
      height: height,
      child: LayoutBuilder(
        builder: (context, c) => Stack(
          children: [
            const ColoredBox(
              color: NovaColors.elevated,
              child: SizedBox.expand(),
            ),
            SizedBox(
              width: c.maxWidth * value.clamp(0, 1).toDouble(),
              height: height,
              child: const DecoratedBox(
                decoration: BoxDecoration(gradient: NovaTheme.actionGradient),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class NovaSectionHeader extends StatelessWidget {
  const NovaSectionHeader({
    super.key,
    required this.title,
    required this.icon,
    this.action,
    this.onAction,
  });
  final String title;
  final IconData icon;
  final String? action;
  final VoidCallback? onAction;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 21, color: NovaColors.emerald),
      const SizedBox(width: 9),
      Expanded(
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      if (action != null)
        TextButton(
          onPressed: onAction,
          child: Text(
            action!,
            style: const TextStyle(fontSize: 12, color: NovaColors.emerald),
          ),
        ),
      if (action != null)
        const Icon(
          Icons.chevron_right,
          size: 19,
          color: NovaColors.textSecondary,
        ),
    ],
  );
}

class NovaFinancialValue extends StatelessWidget {
  const NovaFinancialValue({
    super.key,
    required this.value,
    this.size = 34,
    this.color = NovaColors.bright,
    this.hidden = false,
  });
  final num value;
  final double size;
  final Color color;
  final bool hidden;
  @override
  Widget build(BuildContext context) => Text(
    hidden ? '\$••••••' : money(value),
    style: TextStyle(
      color: color,
      fontSize: size,
      fontWeight: FontWeight.w800,
      fontFeatures: const [FontFeature.tabularFigures()],
      letterSpacing: -1.2,
    ),
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
  );
}

class NovaTransactionTile extends StatelessWidget {
  const NovaTransactionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
    this.onTap,
  });
  final String title;
  final String subtitle;
  final num amount;
  final IconData icon;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          NovaIconSurface(
            icon: icon,
            color: amount >= 0 ? NovaColors.emerald : NovaColors.cyan,
            size: 38,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: NovaColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Text(
            money(amount, signed: true),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: amount >= 0 ? NovaColors.bright : NovaColors.expense,
            ),
          ),
        ],
      ),
    ),
  );
}

class NovaVehicleCard extends NovaCard {
  const NovaVehicleCard({super.key, required super.child, super.onTap})
    : super(padding: EdgeInsets.zero);
}

class NovaChartCard extends NovaCard {
  const NovaChartCard({super.key, required super.child})
    : super(padding: const EdgeInsets.all(16));
}

class NovaEmptyState extends StatelessWidget {
  const NovaEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });
  final IconData icon;
  final String title;
  final String message;
  final Widget? action;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
    child: Column(
      children: [
        NovaIconSurface(icon: icon, size: 56),
        const SizedBox(height: 12),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 5),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: NovaColors.textSecondary),
        ),
        if (action != null) ...[const SizedBox(height: 16), action!],
      ],
    ),
  );
}

class NovaInputField extends StatelessWidget {
  const NovaInputField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType,
    this.suffix,
    this.validator,
    this.onChanged,
    this.enabled = true,
  });
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? suffix;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    validator: validator,
    onChanged: onChanged,
    enabled: enabled,
    decoration: InputDecoration(labelText: label, suffixText: suffix),
  );
}

class NovaBottomSheet extends StatelessWidget {
  const NovaBottomSheet({super.key, required this.title, required this.child});
  final String title;
  final Widget child;
  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget child,
  }) => showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    useSafeArea: true,
    builder: (_) => NovaBottomSheet(title: title, child: child),
  );
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.fromLTRB(
      20,
      12,
      20,
      MediaQuery.viewInsetsOf(context).bottom + 24,
    ),
    decoration: const BoxDecoration(
      color: NovaColors.backgroundSecondary,
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      border: Border(top: BorderSide(color: NovaColors.border)),
    ),
    child: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: NovaColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    ),
  );
}

class NovaAdContainer extends StatefulWidget {
  const NovaAdContainer({super.key});
  @override
  State<NovaAdContainer> createState() => _NovaAdContainerState();
}

class _NovaAdContainerState extends State<NovaAdContainer> {
  BannerAd? banner;
  bool loaded = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb || !Platform.isAndroid) return;
    banner = BannerAd(
      adUnitId: 'ca-app-pub-3940256099942544/6300978111',
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => loaded = true);
        },
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          banner = null;
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    banner?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!loaded || banner == null) return const SizedBox.shrink();
    return Column(
      children: [
        const Text(
          'PUBLICIDAD',
          style: TextStyle(
            fontSize: 10,
            color: NovaColors.muted,
            letterSpacing: 1.3,
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: banner!.size.width.toDouble(),
          height: banner!.size.height.toDouble(),
          child: AdWidget(ad: banner!),
        ),
      ],
    );
  }
}
