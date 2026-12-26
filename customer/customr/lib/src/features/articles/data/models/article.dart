import 'package:equatable/equatable.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart' show Masters;

/// A key of the `article_category` master. The team can add more, so one the
/// app has never heard of is kept as it came.
class ArticleCategory extends Equatable {
  const ArticleCategory(this.name);

  static const astrology = ArticleCategory('astrology');
  static const horoscope = ArticleCategory('horoscope');
  static const festivals = ArticleCategory('festivals');
  static const remedies = ArticleCategory('remedies');
  static const guides = ArticleCategory('guides');
  static const news = ArticleCategory('news');

  static const builtin = [
    astrology,
    horoscope,
    festivals,
    remedies,
    guides,
    news,
  ];

  /// What to filter by, in the team's order.
  static List<ArticleCategory> get offered => [
    for (final key in Masters.keys('article_category', [
      for (final c in builtin) c.name,
    ]))
      ArticleCategory(key),
  ];

  static ArticleCategory parse(String? s) =>
      s == null || s.isEmpty ? guides : ArticleCategory(s);

  final String name;

  @override
  List<Object?> get props => [name];
}

/// A published article as listed (`GET /content/articles`).
class ArticleSummary extends Equatable {
  const ArticleSummary({
    required this.slug,
    required this.title,
    this.id = '',
    this.excerpt = '',
    this.category = ArticleCategory.guides,
    this.heroImage,
    this.publishedAt,
    this.readingMinutes = 1,
    this.authorName = '',
  });

  final String id;
  final String slug;
  final String title;
  final String excerpt;
  final ArticleCategory category;
  final String? heroImage;
  final DateTime? publishedAt;
  final int readingMinutes;
  final String authorName;

  bool get hasImage => heroImage != null && heroImage!.isNotEmpty;

  factory ArticleSummary.fromJson(Map<String, dynamic> j) => ArticleSummary(
    id: '${j['id'] ?? ''}',
    slug: '${j['slug'] ?? ''}',
    title: '${j['title'] ?? ''}',
    excerpt: '${j['excerpt'] ?? ''}',
    category: ArticleCategory.parse(j['category'] as String?),
    heroImage: (j['hero_image'] as String?)?.trim(),
    publishedAt: DateTime.tryParse('${j['published_at']}'),
    readingMinutes: (j['reading_minutes'] as num?)?.toInt() ?? 1,
    authorName: '${j['author_name'] ?? ''}',
  );

  Map<String, dynamic> toJson() => {
        'id': id,
        'slug': slug,
        'title': title,
        'excerpt': excerpt,
        'category': category.name,
        'hero_image': heroImage,
        if (publishedAt != null) 'published_at': publishedAt!.toIso8601String(),
        'reading_minutes': readingMinutes,
        'author_name': authorName,
      };

  @override
  List<Object?> get props => [slug, title, category, heroImage, publishedAt];
}

/// One article to read (`GET /content/articles/{slug}`) — markdown body plus
/// a few related reads.
class Article extends Equatable {
  const Article({
    required this.summary,
    this.body = '',
    this.related = const [],
  });

  final ArticleSummary summary;

  /// Markdown.
  final String body;
  final List<ArticleSummary> related;

  factory Article.fromJson(Map<String, dynamic> j) => Article(
    summary: ArticleSummary.fromJson(j),
    body: '${j['body'] ?? ''}',
    related: [
      for (final r in (j['related'] as List<dynamic>? ?? const []))
        if (r is Map) ArticleSummary.fromJson(r.cast<String, dynamic>()),
    ],
  );

  @override
  List<Object?> get props => [summary, body, related];
}
