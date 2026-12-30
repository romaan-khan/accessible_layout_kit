/// WCAG contrast + touch-target audit helpers.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

double _channel(double c) =>
    c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
double relativeLuminance(Color color) =>
    0.2126 * _channel(color.r) +
    0.7152 * _channel(color.g) +
    0.0722 * _channel(color.b);

/// WCAG contrast ratio between two colors (1.0 - 21.0).
double contrastRatio(Color a, Color b) {
  final la = relativeLuminance(a), lb = relativeLuminance(b);
  final hi = math.max(la, lb), lo = math.min(la, lb);
  return (hi + 0.05) / (lo + 0.05);
}

bool meetsWcagAA(Color fg, Color bg, {bool largeText = false}) =>
    contrastRatio(fg, bg) >= (largeText ? 3.0 : 4.5);

class AuditIssue {
  const AuditIssue(this.code, this.message);
  final String code;
  final String message;
  @override
  String toString() => '$code: $message';
}

/// Audits one element; returns every issue found (empty = pass).
List<AuditIssue> auditElement({
  required Size size,
  Color? foreground,
  Color? background,
  String? semanticLabel,
  double minTarget = 48,
}) {
  final issues = <AuditIssue>[];
  if (size.width < minTarget || size.height < minTarget) {
    issues.add(
      AuditIssue(
        'touch-target',
        'Target ${size.width}x${size.height} is below ${minTarget}px',
      ),
    );
  }
  if (foreground != null &&
      background != null &&
      !meetsWcagAA(foreground, background)) {
    issues.add(
      AuditIssue(
        'contrast',
        'Contrast ${contrastRatio(foreground, background).toStringAsFixed(2)}:1 fails WCAG AA',
      ),
    );
  }
  if (semanticLabel == null || semanticLabel.trim().isEmpty) {
    issues.add(const AuditIssue('label', 'Missing semantic label'));
  }
  return issues;
}

/// Guarantees a minimum 48x48 tap area around [child].
class AccessibleTapTarget extends StatelessWidget {
  const AccessibleTapTarget({
    super.key,
    required this.child,
    this.onTap,
    this.label,
    this.minSize = 48,
  });
  final Widget child;
  final VoidCallback? onTap;
  final String? label;
  final double minSize;
  @override
  Widget build(BuildContext context) => Semantics(
        button: onTap != null,
        label: label,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: minSize, minHeight: minSize),
            child: Center(child: child),
          ),
        ),
      );
}
