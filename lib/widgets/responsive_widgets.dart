import 'package:flutter/material.dart';

import '../utils/responsive_helper.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget? mobile;
  final Widget? tablet;
  final Widget? desktop;
  final Widget child;

  const ResponsiveLayout({Key? key, this.mobile, this.tablet, this.desktop, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (ResponsiveHelper.isDesktop(context) && desktop != null) {
      return desktop!;
    }
    if (ResponsiveHelper.isTablet(context) && tablet != null) {
      return tablet!;
    }
    if (ResponsiveHelper.isMobile(context) && mobile != null) {
      return mobile!;
    }
    return child;
  }
}

class ResponsiveCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? color;
  final double? elevation;
  final BorderRadius? borderRadius;

  const ResponsiveCard({Key? key, required this.child, this.padding, this.margin, this.color, this.elevation, this.borderRadius})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? context.responsiveMargin,
      constraints: ResponsiveHelper.responsiveConstraints(context),
      child: Card(
        elevation: elevation ?? 2,
        color: color ?? Colors.white,
        shape: RoundedRectangleBorder(borderRadius: borderRadius ?? BorderRadius.circular(16)),
        child: Padding(padding: padding ?? context.responsivePadding, child: child),
      ),
    );
  }
}

class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double? spacing;
  final double? runSpacing;
  final int? forceColumns;

  const ResponsiveGrid({Key? key, required this.children, this.spacing, this.runSpacing, this.forceColumns}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final columns = forceColumns ?? ResponsiveHelper.gridColumns(context);
    final itemSpacing = spacing ?? context.spacing;
    final itemRunSpacing = runSpacing ?? context.spacing;

    if (columns == 1) {
      return Column(
        children: children
            .map(
              (child) => Padding(
                padding: EdgeInsets.only(bottom: itemRunSpacing),
                child: child,
              ),
            )
            .toList(),
      );
    }

    return Wrap(
      spacing: itemSpacing,
      runSpacing: itemRunSpacing,
      children: children
          .map((child) => SizedBox(width: (context.screenWidth - (itemSpacing * (columns + 1))) / columns, child: child))
          .toList(),
    );
  }
}

class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final ResponsiveTextType type;

  const ResponsiveText(
    this.text, {
    Key? key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.type = ResponsiveTextType.body,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double fontSize;
    FontWeight fontWeight = FontWeight.normal;

    switch (type) {
      case ResponsiveTextType.heading:
        fontSize = context.headingFontSize;
        fontWeight = FontWeight.bold;
        break;
      case ResponsiveTextType.title:
        fontSize = context.titleFontSize;
        fontWeight = FontWeight.w600;
        break;
      case ResponsiveTextType.body:
        fontSize = context.bodyFontSize;
        break;
      case ResponsiveTextType.small:
        fontSize = context.smallFontSize;
        break;
    }

    return Text(
      text,
      style: TextStyle(fontSize: fontSize, fontWeight: fontWeight).merge(style),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

enum ResponsiveTextType { heading, title, body, small }

class ResponsiveButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  const ResponsiveButton({
    Key? key,
    required this.onPressed,
    required this.child,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.padding,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: ResponsiveHelper.buttonHeight(context),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Colors.blue,
          foregroundColor: foregroundColor ?? Colors.white,
          padding: padding ?? EdgeInsets.symmetric(horizontal: context.spacing, vertical: context.spacing * 0.5),
          shape: RoundedRectangleBorder(borderRadius: borderRadius ?? BorderRadius.circular(12)),
        ),
        child: child,
      ),
    );
  }
}

class ResponsiveIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final double? size;
  final EdgeInsets? padding;

  const ResponsiveIconButton({
    Key? key,
    required this.onPressed,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.size,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.all(context.spacing * 0.5),
      decoration: backgroundColor != null ? BoxDecoration(color: backgroundColor, borderRadius: BorderRadius.circular(8)) : null,
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: size ?? context.iconSize, color: color),
      ),
    );
  }
}
