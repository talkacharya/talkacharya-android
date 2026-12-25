import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/network/friendly_error.dart';
import '../../../consultations/data/consultation_api.dart';
import '../../../my_store/data/my_store_api.dart';
import '../../../my_store/data/my_store_models.dart';
import '../../../my_store/presentation/close_booking.dart';
import '../../../my_store/presentation/my_store_page.dart';
import '../../../my_store/presentation/seller_order_page.dart';

typedef _Row = Map<String, dynamic>;

class InstantRemedies extends StatefulWidget {
  const InstantRemedies({
    super.key,
    this.consultationId,
    this.customerName,
    this.api,
  });
  final String? consultationId, customerName;
  final MyStoreApi? api;
  @override
  State<InstantRemedies> createState() => _InstantRemediesState();
}

class _InstantRemediesState extends State<InstantRemedies> {
  late final api = widget.api ?? MyStoreApi(getIt<Dio>(), instant: true);
  _Row? data;
  String? error;
  List<SellerOrder> orders = [];
  List<SellerBooking> bookings = [];
  static const setup = StoreSetup(status: 'active');
  int generation = 0;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final turn = ++generation;
    try {
      final library = await api.instantLibrary();
      final active = library['has_orders'] == true;
      final fetched = active ? await api.orders() : <SellerOrder>[];
      final services = active ? await api.bookings() : <SellerBooking>[];
      if (mounted && generation == turn) {
        setState(() {
          data = library;
          orders = fetched;
          bookings = services;
          error = null;
        });
      }
    } catch (e) {
      if (mounted && generation == turn) {
        setState(() => error = friendlyError(e));
      }
    }
  }

  Future<void> edit([_Row? item]) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => _Editor(
          api: api,
          library: data!,
          item: item ?? {},
          consultation: widget.consultationId,
          customer: widget.customerName,
        ),
      ),
    );
    if (!mounted || result == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result ? 'Remedy sent' : 'Remedy saved')),
    );
    if (result && widget.consultationId != null) {
      Navigator.pop(context, true);
      return;
    }
    await load();
  }

  Widget list(List<_Row> rows, bool saved) => RefreshIndicator(
    onRefresh: load,
    child: ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        if (saved) ...[
          FilledButton.icon(
            onPressed: () => edit(),
            icon: const Icon(Icons.add),
            label: const Text('Create your own remedy'),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Text(
              widget.consultationId != null
                  ? 'Choose a remedy for ${widget.customerName ?? "this client"}.'
                  : 'Private to you until sent. Select a saved remedy to edit or suggest it.',
            ),
          ),
        ],
        if (rows.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 64),
            child: Center(
              child: Text(
                saved ? 'No saved remedies yet' : 'No suggestions yet',
              ),
            ),
          ),
        for (final row in rows)
          Card(
            child: ListTile(
              onTap: saved ? () => edit(row) : null,
              leading: saved
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        row['image'] as String,
                        width: 52,
                        height: 52,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            const Icon(Icons.image_outlined),
                      ),
                    )
                  : null,
              title: Text(row['title'] as String),
              subtitle: Text(
                saved
                    ? '₹${row["offer_price"]} before GST'
                    : [
                        row['customer'],
                        (row['created'] as String).split('T').first,
                        if ((row['feedback'] ?? '') != '')
                          'Private · ${row["feedback"]}',
                      ].join(' · '),
              ),
              trailing: saved
                  ? const Icon(Icons.edit_outlined)
                  : Text(
                      switch (row['status']) {
                        'sent' => 'Suggested',
                        'viewed' => 'Viewed',
                        'booked' => 'Booked',
                        'performed' => 'Performed',
                        'completed' => 'Completed',
                        'ordered' => 'Ordered',
                        'on_the_way' => 'Shipped',
                        'delivered' => 'Delivered',
                        'cancelled' => 'Cancelled',
                        'returned' => 'Returned',
                        'purchased' => 'Purchased',
                        'expired' => 'Expired',
                        _ => 'Pending',
                      },
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 4,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('Instant remedies'),
        bottom: const TabBar(
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            Tab(text: 'Saved'),
            Tab(text: 'Suggested'),
            Tab(text: 'Orders'),
            Tab(text: 'Bookings'),
          ],
        ),
      ),
      body: error != null
          ? Center(
              child: TextButton(onPressed: load, child: Text('$error · Retry')),
            )
          : data == null
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              children: [
                list((data!['items'] as List).cast<_Row>(), true),
                list((data!['suggestions'] as List).cast<_Row>(), false),
                SellerOrdersTab(
                  setup: setup,
                  items: orders,
                  onRefresh: load,
                  onOpen: (o) async {
                    await Navigator.push<void>(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            SellerOrderPage(orderId: o.id, api: api),
                      ),
                    );
                    if (mounted) await load();
                  },
                ),
                SellerBookingsTab(
                  setup: setup,
                  items: bookings,
                  onRefresh: load,
                  api: api,
                ),
              ],
            ),
    ),
  );
}

class _Editor extends StatefulWidget {
  const _Editor({
    required this.api,
    required this.library,
    required this.item,
    this.consultation,
    this.customer,
  });
  final MyStoreApi api;
  final _Row library, item;
  final String? consultation, customer;
  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  final form = GlobalKey<FormState>();
  late final options = CatalogOptions.fromJson(widget.library);
  late final values = _Row.from(widget.item)..remove('image');
  late final attrs = _Row.from(values.remove('attributes') as Map? ?? {});
  late String? kind =
      options.typeOf(values['product_type']?.toString() ?? '')?.isPhysical ==
          true
      ? 'product'
      : values['product_type'] == null
      ? null
      : 'service';
  late String? consultation = widget.consultation;
  late String? customer = widget.customer;
  String? photo, error;
  bool busy = false;
  final message = TextEditingController();
  final key = List.generate(
    16,
    (_) => Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
  @override
  void initState() {
    super.initState();
    message.text = values['instructions']?.toString() ?? '';
  }

  @override
  void dispose() {
    message.dispose();
    super.dispose();
  }

  Future<void> chooseClient() async {
    setState(() => busy = true);
    try {
      final clients = await getIt<ConsultationApi>().list(
        status: 'ended,active,accepted',
      );
      if (!mounted) return;
      final chosen = await showModalBottomSheet<int>(
        context: context,
        showDragHandle: true,
        builder: (ctx) => ListView(
          shrinkWrap: true,
          children: [
            if (clients.isEmpty)
              const ListTile(title: Text('No consultations yet')),
            for (int i = 0; i < clients.length; i++)
              ListTile(
                title: Text(clients[i].customerName),
                subtitle: Text(
                  '${clients[i].channel} · ${clients[i].requestedAt?.toLocal().toString().split('.').first ?? clients[i].id}',
                ),
                onTap: () => Navigator.pop(ctx, i),
              ),
          ],
        ),
      );
      if (chosen != null && mounted) {
        setState(() {
          consultation = clients[chosen].id;
          customer = clients[chosen].customerName;
        });
      }
    } catch (e) {
      if (mounted) setState(() => error = friendlyError(e));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> submit(bool send) async {
    if (busy || !form.currentState!.validate()) return;
    if (photo == null && widget.item['image'] == null) {
      setState(() => error = 'Add a remedy image.');
      return;
    }
    if (send && consultation == null) {
      await chooseClient();
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.api.saveInstant({
        ...values,
        'instructions': message.text.trim(),
        'attributes': jsonEncode(attrs),
        if (kind == 'service') 'weight_grams': 0,
        if (send) ...{'consultation_id': consultation, 'send_key': key},
      }, photo);
      if (mounted) Navigator.pop(context, send);
    } catch (e) {
      if (mounted) {
        setState(() {
          busy = false;
          error = friendlyError(e);
        });
      }
    }
  }

  Widget dropdown(
    String label,
    Map<String, String> choices,
    String? value,
    ValueChanged<String?> change,
  ) => DropdownButtonFormField<String>(
    key: ValueKey('$label:${choices.keys.join(",")}:$value'),
    decoration: InputDecoration(labelText: '$label *'),
    isExpanded: true,
    initialValue: choices.containsKey(value) ? value : null,
    items: [
      for (final entry in choices.entries)
        DropdownMenuItem(value: entry.key, child: Text(entry.value)),
    ],
    onChanged: (v) => setState(() => change(v)),
    validator: (v) => v == null ? 'Select $label' : null,
  );

  Widget field(
    String name,
    String label, {
    bool number = false,
    bool optional = false,
  }) => TextFormField(
    key: ValueKey(name),
    initialValue: values[name]?.toString(),
    decoration: InputDecoration(labelText: optional ? label : '$label *'),
    keyboardType: number
        ? const TextInputType.numberWithOptions(decimal: true)
        : TextInputType.text,
    maxLines: optional ? 3 : 1,
    onChanged: (v) => values[name] = v.trim(),
    validator: (v) {
      if (optional) return null;
      if (!number) {
        return (v ?? '').trim().length < 3
            ? 'Use at least three characters'
            : null;
      }
      final n = double.tryParse(v ?? '') ?? 0;
      if (!n.isFinite || n <= 0) return 'Enter a positive amount';
      if (name == 'weight_grams' && int.tryParse(v!) == null) {
        return 'Use whole grams';
      }
      if (name == 'offer_price' &&
          n > (double.tryParse(values['actual_price'].toString()) ?? 0)) {
        return 'Above actual price';
      }
      return null;
    },
  );

  Widget attribute(ListingAttribute attr) {
    final choices = {
      for (final option in attr.options) option.key: option.label,
    };
    if (attr.inputType == 'boolean') {
      choices.addAll({'true': 'Yes', 'false': 'No'});
    }
    if (choices.isNotEmpty) {
      final v = attrs[attr.key];
      return dropdown(
        attr.name,
        choices,
        (v is List ? v.firstOrNull : v)?.toString(),
        (s) => attrs[attr.key] = attr.inputType == 'boolean' ? s == 'true' : s,
      );
    }
    return TextFormField(
      key: ValueKey(attr.key),
      initialValue: attrs[attr.key]?.toString(),
      decoration: InputDecoration(
        labelText: '${attr.name} *',
        suffixText: attr.unit,
      ),
      onChanged: (v) => attrs[attr.key] = v.trim(),
      validator: (v) => (v ?? '').trim().isEmpty ? 'Required' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = options.kind(kind ?? '')?.categories ?? [];
    final selected = categories
        .where((c) => c.slug == values['category'])
        .firstOrNull;
    final type = options.typeOf(values['product_type']?.toString() ?? '');
    final presets = <String>{
      for (final r in (widget.library['items'] as List).cast<_Row>())
        if ((r['instructions'] ?? '') != '') r['instructions'] as String,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.item.isEmpty ? 'Create your own remedy' : 'Edit remedy',
        ),
      ),
      body: SafeArea(
        child: AbsorbPointer(
          absorbing: busy,
          child: Form(
            key: form,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.consultation == null)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.person_outline),
                      title: Text(customer ?? 'Choose a client to send'),
                      trailing: const Icon(Icons.expand_more),
                      onTap: chooseClient,
                    )
                  else
                    Text(
                      'For ${customer ?? "this client"}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  const SizedBox(height: 16),
                  dropdown(
                    'Category type',
                    {
                      for (final k in options.kinds)
                        k.key: k.isService ? 'Service' : 'Product',
                    },
                    kind,
                    (v) {
                      kind = v;
                      values.remove('category');
                      values.remove('product_type');
                      attrs.clear();
                    },
                  ),
                  if (kind != null)
                    dropdown(
                      'Category',
                      {for (final c in categories) c.slug: c.name},
                      selected?.slug,
                      (v) {
                        values['category'] = v;
                        final types = categories
                            .firstWhere((c) => c.slug == v)
                            .types;
                        values['product_type'] = types.length == 1
                            ? types.first
                            : null;
                        attrs.clear();
                      },
                    ),
                  if (selected != null && selected.types.length > 1)
                    dropdown(
                      'Type',
                      {
                        for (final s in selected.types)
                          s: options.typeOf(s)?.name ?? s,
                      },
                      type?.slug,
                      (s) {
                        values['product_type'] = s;
                        attrs.clear();
                      },
                    ),
                  field(
                    'title',
                    kind == 'service' ? 'Service name' : 'Product name',
                  ),
                  for (final attr in type?.attributes ?? <ListingAttribute>[])
                    if (attr.required) attribute(attr),
                  if (kind == 'product')
                    field('weight_grams', 'Packed weight (g)', number: true),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: field(
                          'actual_price',
                          'Actual price (₹)',
                          number: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: field(
                          'offer_price',
                          'Offer price (₹)',
                          number: true,
                        ),
                      ),
                    ],
                  ),
                  const Text('Enter both prices without GST.'),
                  const SizedBox(height: 20),
                  RemedyImageField(
                    label: 'Remedy image *',
                    path: photo,
                    url: widget.item['image'] as String?,
                    onChange: (v) => setState(() => photo = v),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: message,
                    maxLines: 4,
                    maxLength: 2000,
                    decoration: const InputDecoration(
                      labelText: 'Personal message or instructions',
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  if (presets.isNotEmpty)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        icon: const Icon(Icons.chat_outlined),
                        label: const Text('Select a saved message'),
                        onPressed: () async {
                          final s = await showModalBottomSheet<String>(
                            context: context,
                            builder: (ctx) => ListView(
                              children: [
                                for (final t in presets)
                                  ListTile(
                                    title: Text(t),
                                    onTap: () => Navigator.pop(ctx, t),
                                  ),
                              ],
                            ),
                          );
                          if (mounted && s != null) message.text = s;
                        },
                      ),
                    ),
                  field(
                    'feedback',
                    'Private feedback on client (sent to your history only)',
                    optional: true,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Saving updates your template. Feedback belongs only to this suggestion. Earlier offers stay unchanged.',
                  ),
                  if (error != null)
                    Text(
                      error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: busy ? null : () => submit(false),
                    child: const Text('Save remedy'),
                  ),
                  FilledButton(
                    onPressed: busy ? null : () => submit(true),
                    child: Text(
                      busy
                          ? 'Please wait…'
                          : consultation == null
                          ? 'Choose client'
                          : 'Save & send remedy',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
