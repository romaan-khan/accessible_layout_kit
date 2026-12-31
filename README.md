# accessible_layout_kit

[![pub package](https://img.shields.io/pub/v/accessible_layout_kit.svg)](https://pub.dev/packages/accessible_layout_kit) [![pub points](https://img.shields.io/pub/points/accessible_layout_kit)](https://pub.dev/packages/accessible_layout_kit/score) [![likes](https://img.shields.io/pub/likes/accessible_layout_kit)](https://pub.dev/packages/accessible_layout_kit)

**WCAG contrast + touch-target audits you can run in tests.**

## Why

Accessibility reviews happen late, manually, and once. Meanwhile 32px icon buttons, 2.9:1 grey text and unlabelled controls ship. These are computable checks — run them in CI, not in a spreadsheet.

## Features

- WCAG contrast ratio + AA pass/fail (normal and large text)
- `auditElement` returns every issue: touch target, contrast, missing label
- `AccessibleTapTarget` guarantees a 48×48 tap area with semantics
- Pure colour maths — test your whole palette in unit tests
- Zero dependencies beyond Flutter

## Installation

```yaml
dependencies:
  accessible_layout_kit: ^0.1.1
```

```bash
flutter pub add accessible_layout_kit
```

## Usage

```dart
import 'package:flutter/material.dart';
import 'package:accessible_layout_kit/accessible_layout_kit.dart';

// Audit in a widget test or debug screen:
final issues = auditElement(
  size: const Size(32, 32),
  foreground: Colors.grey,
  background: Colors.white,
  semanticLabel: null,
);
// [touch-target: ..., contrast: ..., label: ...]

contrastRatio(Colors.black, Colors.white); // 21.0
meetsWcagAA(Colors.black, Colors.white);   // true

// Fix small targets without changing the visual design:
AccessibleTapTarget(
  label: 'Save',
  onTap: save,
  child: const Icon(Icons.save, size: 20), // tap area is still 48x48
)
```

## API

| API | Description |
| --- | --- |
| `contrastRatio(a, b)` | WCAG ratio 1.0–21.0 |
| `meetsWcagAA(fg, bg, largeText)` | ≥4.5 normal text, ≥3.0 large text |
| `auditElement(...)` | `size`, colours, `semanticLabel`, `minTarget` (48) → `List<AuditIssue>` |
| `AccessibleTapTarget` | `child`, `onTap`, `label`, `minSize` (48) |
| `relativeLuminance(color)` | WCAG relative luminance |

## How it works

Contrast uses the WCAG 2.x sRGB channel linearisation and relative-luminance formula, so results match external checkers. The audit is a pure function returning structured issues — assert it is empty in tests for your key components and regressions fail the build.

## Example

See [`example/example.dart`](example/example.dart) for a runnable minimal example.

## Contributing

Issues and pull requests are welcome on [GitHub](https://github.com/romaan-khan/accessible_layout_kit).

## License

MIT © Romaan Ahmad Khan
