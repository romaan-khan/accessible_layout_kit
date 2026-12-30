import 'package:flutter/material.dart';
import 'package:accessible_layout_kit/accessible_layout_kit.dart';

void main() => runApp(
      const MaterialApp(
        home: Scaffold(
          body: AccessibleTapTarget(label: 'Save', child: Icon(Icons.save)),
        ),
      ),
    );
