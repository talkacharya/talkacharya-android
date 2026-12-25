/// Maps an inbound URI (`talkacharya://…` custom scheme or an `https://<host>/…`
/// App Link) to an in-app go_router location, or `null` when it points nowhere we
/// handle. Pure and side-effect free — unit-tested exhaustively.
String? locationForUri(Uri uri) {
  final segments = <String>[
    if (uri.scheme != 'http' && uri.scheme != 'https' && uri.host.isNotEmpty)
      uri.host,
    ...uri.pathSegments.where((s) => s.isNotEmpty),
  ];
  // On the web every link to this app lives under /astrologer — the site and
  // the customer app share the domain — so that prefix is not part of the
  // destination: https://talkacharya.com/astrologer/requests/1 is requests/1.
  if (uri.scheme == 'http' || uri.scheme == 'https') {
    if (segments.isEmpty || segments.first != 'astrologer') return null;
    segments.removeAt(0);
    if (segments.isEmpty) return '/home';
  }
  // `talkacharya://astro/…` — some pushes name the app first.
  if (segments.isNotEmpty && segments.first == 'astro') segments.removeAt(0);
  if (segments.isEmpty) return null;

  final id = segments.length > 1 ? segments[1] : null;

  switch (segments.first) {
    case 'home':
      return '/home';
    case 'requests':
      return id == null ? '/requests' : '/requests/$id';
    case 'earnings':
    case 'payouts':
      return '/earnings';
    case 'chats':
      return id == null ? '/chats' : '/chats/$id';
    case 'seller':
      // talkacharya://seller/orders/<id> — an order in their own store.
      final order = segments.length > 2 ? segments[2] : null;
      if (id == 'orders' && order != null) return '/my-store/orders/$order';
      return '/my-store';
    case 'store':
      // talkacharya://store/bookings/<id>/chat — a message about a pooja.
      if (id == 'bookings' && segments.length > 3 && segments[3] == 'chat') {
        return '/my-store/bookings/${segments[2]}/chat';
      }
      // talkacharya://astro/store/consults/<id> — a consult-before-buying
      // call's verdict; it is decided in their store.
      return '/my-store';
    case 'my-store':
      // talkacharya://my-store[/products/<id>|/orders/<id>] — their own store.
      final rest = segments.length > 2 ? segments[2] : null;
      if (id == 'products' && rest != null) return '/my-store/listings/$rest';
      if (id == 'orders' && rest != null) return '/my-store/orders/$rest';
      return '/my-store';
    case 'assistant':
      // The free, text-only chats customers write in.
      return id == null ? '/assistant' : '/assistant/$id';
    case 'notifications':
      return '/notifications';
    case 'feedback':
    case 'support':
      // "Support replied" push: their messages to the team, with the answer.
      return '/feedback';
    case 'onboarding':
      return '/onboarding';
    case 'consultations':
    case 'consultation':
      // A consultation link (usually an incoming-request push) opens the
      // request screen, which accepts or bounces into the room by status.
      return id == null ? '/requests' : '/requests/$id';
    case 'profile':
      // talkacharya://profile/kyc, talkacharya://profile/reviews, …
      return id == null ? '/profile' : '/profile/$id';
    case 'reviews':
      return '/profile/reviews';
    case 'disputes':
    case 'reports':
      // A report on one of their sessions: raised, or decided.
      return id == null ? '/reports' : '/reports/$id';
    case 'livestreams':
    case 'livestream':
    case 'live':
      return '/go-live';
    default:
      return null;
  }
}

/// Same as [locationForUri] but tolerant of a raw string (e.g. an FCM
/// `data.deeplink`). Returns `null` for empty / unparseable input.
String? locationForRaw(String? raw) {
  if (raw == null || raw.trim().isEmpty) return null;
  final uri = Uri.tryParse(raw.trim());
  return uri == null ? null : locationForUri(uri);
}
