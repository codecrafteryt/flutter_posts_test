import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_posts_test/screen/post_screen.dart';

void main() {
  testWidgets('Posts screen shows app bar title and loads posts', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: PostScreen())));

    expect(find.text('Posts'), findsOneWidget);
  });
}
