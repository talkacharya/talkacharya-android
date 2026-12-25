/// A remedy the astrologer suggested, as its card in the thread says it.
///
/// The message carries it as it was when suggested; `ChatController` replaces
/// it with where it stands now (booked, performed, shipped…).
class RemedyOffer {
  const RemedyOffer({
    required this.id,
    required this.status,
    required this.kind,
    required this.title,
    required this.slug,
    this.image = '',
    this.note = '',
    this.price,
    this.compareAt,
    this.currency = 'INR',
    this.orderId = '',
  });

  factory RemedyOffer.fromMap(Map<String, dynamic> j) {
    String s(String key) => j[key]?.toString() ?? '';
    return RemedyOffer(
      id: s('id'),
      status: s('status'),
      kind: s('kind'),
      title: s('title'),
      slug: s('slug'),
      image: s('image'),
      note: s('note'),
      price: double.tryParse(s('price')),
      compareAt: double.tryParse(s('compare_at')),
      currency: s('currency').isEmpty ? 'INR' : s('currency'),
      orderId: s('order_id'),
    );
  }

  /// The recommendation's id: what credits the astrologer when it is bought.
  final String id;

  /// sent | viewed | expired, then what became of it: booked | performed |
  /// completed | ordered | on_the_way | delivered | cancelled | returned.
  final String status;

  /// physical | service | digital
  final String kind;
  final String title;
  final String slug;
  final String image;
  final String note;
  final double? price;
  final double? compareAt;
  final String currency;

  /// The customer's order, once there is one.
  final String orderId;

  bool get isService => kind == 'service';
  bool get isOrdered => orderId.isNotEmpty;

  /// Still waiting for the customer to take it up.
  bool get isOpen => !isOrdered && (status == 'sent' || status == 'viewed');
}
