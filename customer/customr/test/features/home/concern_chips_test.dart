import 'package:customr/src/core/l10n/l10n.dart';
import 'package:customr/src/core/theme/app_theme.dart';
import 'package:customr/src/features/articles/data/models/article.dart';
import 'package:customr/src/features/home/presentation/view/widgets/concern_chips.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

/// The home chips and article categories follow the lists staff manage.
void main() {
  tearDown(Masters.reset);

  Future<List<String>> open(WidgetTester tester, String language) async {
    final visited = <String>[];
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(
            body: SingleChildScrollView(child: ConcernChips()),
          ),
        ),
        GoRoute(
          path: '/:rest(.*)',
          builder: (_, state) {
            visited.add(state.uri.toString());
            return const SizedBox();
          },
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        locale: Locale(language),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.light,
        routerConfig: router,
      ),
    );
    await tester.pumpAndSettle();
    return visited;
  }

  testWidgets('without a list from the server, the built-in ones', (t) async {
    await open(t, 'en');
    expect(find.text('Love'), findsOneWidget);
    expect(find.text('Legal'), findsOneWidget);
  });

  testWidgets('shows the Hindi name and searches the English one', (t) async {
    Masters.load({
      'home_concern': [
        {'key': 'love', 'label': 'Love', 'label_hi': 'प्रेम', 'active': false},
        {
          'key': 'child_birth',
          'label': 'Child birth',
          'label_hi': 'संतान',
          'custom': true,
        },
      ],
    });
    final visited = await open(t, 'hi');
    expect(find.text('प्रेम'), findsNothing);
    await t.tap(find.text('संतान'));
    await t.pumpAndSettle();
    expect(Uri.parse(visited.last).queryParameters['q'], 'child birth');
  });

  test('an article category the app was not built with is kept', () {
    Masters.load({
      'article_category': [
        {'key': 'news', 'label': 'News', 'active': false},
        {'key': 'stories', 'label': 'Stories', 'custom': true},
      ],
    });
    expect(ArticleCategory.offered, [const ArticleCategory('stories')]);
    final a = ArticleSummary.fromJson(const {
      'slug': 'a',
      'category': 'stories',
    });
    expect(a.category.name, 'stories');
    expect(ArticleCategory.parse(null), ArticleCategory.guides);
  });
}
