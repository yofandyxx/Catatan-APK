// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:catatanharianmodern/models/note.dart';
import 'package:catatanharianmodern/screens/detail_screen.dart';

void main() {
  testWidgets('Detail screen shows note content', (WidgetTester tester) async {
    final note = Note(
      title: 'Judul Test',
      content: 'Isi catatan test',
      date: '30 Apr 2026',
    );

    await tester.pumpWidget(MaterialApp(home: DetailScreen(note: note)));

    expect(find.text('Judul Test'), findsOneWidget);
    expect(find.text('Isi catatan test'), findsOneWidget);
    expect(find.text('30 Apr 2026'), findsOneWidget);
  });
}
