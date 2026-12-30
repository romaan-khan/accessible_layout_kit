import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:accessible_layout_kit/accessible_layout_kit.dart';

void main() {
  test('contrast black on white is 21', () {
    expect(contrastRatio(Colors.black, Colors.white), closeTo(21, 0.1));
    expect(meetsWcagAA(Colors.black, Colors.white), isTrue);
    expect(meetsWcagAA(Colors.grey.shade300, Colors.white), isFalse);
  });
  test('audit finds issues', () {
    final issues = auditElement(size: const Size(24, 24));
    expect(issues.map((i) => i.code), containsAll(['touch-target', 'label']));
    expect(
      auditElement(
        size: const Size(48, 48),
        semanticLabel: 'Save',
        foreground: Colors.black,
        background: Colors.white,
      ),
      isEmpty,
    );
  });
}
