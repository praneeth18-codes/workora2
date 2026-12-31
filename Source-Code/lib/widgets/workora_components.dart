import 'package:flutter/material.dart';

/// Shared responsive breakpoints for mobile, tablet, and web/desktop layouts.
class WorkoraBreakpoints {
  WorkoraBreakpoints._();

  static const double mobileMax = 599;
  static const double tabletMin = 600;
  static const double navigationRailMin = 720;
  static const double webMin = 1024;

  static bool isMobile(double width) => width < tabletMin;
  static bool isTablet(double width) => width >= tabletMin && width < webMin;
  static bool isWeb(double width) => width >= webMin;

  static double maxContentWidth(double width) {
    if (isWeb(width)) return 1040;
    if (isTablet(width)) return 820;
    return 640;
  }

  static EdgeInsets pagePadding(double width) {
    if (isWeb(width)) {
      return const EdgeInsets.symmetric(horizontal: 32, vertical: 24);
    }
    if (isTablet(width)) {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 20);
    }
    return const EdgeInsets.all(16);
  }
}

/// Smooth fade-and-slide entrance animation for page content and cards.
class WorkoraFadeSlideIn extends StatelessWidget {
  const WorkoraFadeSlideIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 280),
  });

  final Widget child;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, value, animatedChild) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 10),
            child: animatedChild,
          ),
        );
      },
      child: child,
    );
  }
}

/// Standard page padding and responsive max-width container for readable layouts
/// across mobile, tablet, and web viewports.
class WorkoraPageLayout extends StatelessWidget {
  const WorkoraPageLayout({
    super.key,
    required this.child,
    this.padding,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : MediaQuery.sizeOf(context).width;
          final resolvedPadding = padding ?? WorkoraBreakpoints.pagePadding(width);
          final maxWidth = WorkoraBreakpoints.maxContentWidth(width);

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Padding(
                padding: resolvedPadding,
                child: WorkoraFadeSlideIn(child: child),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Reusable accessible card component with smooth hover/tap feedback.
class WorkoraCard extends StatelessWidget {
  const WorkoraCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.semanticLabel,
    this.semanticHint,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final String? semanticLabel;
  final String? semanticHint;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);

    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      hint: semanticHint,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: onTap != null
            ? InkWell(onTap: onTap, child: content)
            : content,
      ),
    );
  }
}

/// Reusable section header with consistent readable typography.
class WorkoraSectionHeader extends StatelessWidget {
  const WorkoraSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
  });

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      header: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge,
            softWrap: true,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              softWrap: true,
            ),
          ],
        ],
      ),
    );
  }
}

/// Accessible primary action button with minimum 48dp touch target.
class WorkoraPrimaryButton extends StatelessWidget {
  const WorkoraPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final button = icon != null
        ? FilledButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: Text(label, overflow: TextOverflow.ellipsis),
          )
        : FilledButton(
            onPressed: onPressed,
            child: Text(label, overflow: TextOverflow.ellipsis),
          );

    if (semanticLabel == null) return button;
    return Semantics(label: semanticLabel, button: true, child: button);
  }
}
