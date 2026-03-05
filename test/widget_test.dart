import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_posts_test/model/post_model.dart';
import 'package:flutter_posts_test/provider/post_provider.dart';
import 'package:flutter_posts_test/screen/post_screen.dart';

void main() {
  testWidgets('Posts screen shows app bar title and list of posts', (WidgetTester tester) async {
    final fakePosts = <PostModel>[
      PostModel(id: 1, title: 'First post', body: 'Body of first post'),
      PostModel(id: 2, title: 'Second post', body: 'Body of second post'),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          postProvider.overrideWith((ref) => Future<List<PostModel>>.value(fakePosts)),
        ],
        child: const MaterialApp(home: PostScreen()),
      ),
    );

    await tester.pump();

    expect(find.text('Posts'), findsOneWidget);
    expect(find.text('First post'), findsOneWidget);
    expect(find.text('Second post'), findsOneWidget);
  });
}
