import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/network/friendly_error.dart';
import '../data/my_store_api.dart';
import '../data/my_store_models.dart';

class CloseBooking extends StatefulWidget {
  const CloseBooking({super.key, required this.api, required this.booking});
  final MyStoreApi api;
  final SellerBooking booking;
  @override
  State<CloseBooking> createState() => _CloseBookingState();
}

class _CloseBookingState extends State<CloseBooking> {
  final form = GlobalKey<FormState>();
  int experience = 0, customer = 0;
  String? available, photo, error;
  String minutes = '', description = '';
  bool busy = false;

  Widget stars(String label, int score, ValueChanged<int> update) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: Theme.of(context).textTheme.titleMedium),
      Row(
        children: [
          for (int n = 1; n <= 5; n++)
            IconButton(
              tooltip: '$label · $n/5',
              onPressed: () => setState(() => update(n)),
              icon: Icon(
                n <= score ? Icons.star_rounded : Icons.star_outline_rounded,
                color: n <= score
                    ? Colors.amber.shade700
                    : Theme.of(context).colorScheme.outline,
                size: 34,
              ),
            ),
        ],
      ),
      const SizedBox(height: 16),
    ],
  );

  Future<void> submit() async {
    if (busy || !form.currentState!.validate()) return;
    if (experience == 0 || customer == 0 || available == null) {
      setState(() => error = 'Select both ratings and customer availability.');
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.api.closeBooking(widget.booking.id, {
        'experience': experience,
        'customer_experience': customer,
        'minutes': minutes.trim(),
        'available': available,
        'description': description.trim(),
      }, photo);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        setState(() {
          error = friendlyError(e);
          busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Close order')),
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
                Text(
                  widget.booking.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                stars(
                  'Rate your experience *',
                  experience,
                  (v) => experience = v,
                ),
                stars(
                  'Rate customer experience *',
                  customer,
                  (v) => customer = v,
                ),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Session duration in minutes *',
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => minutes = v,
                  validator: (v) {
                    final n = int.tryParse(v ?? '') ?? 0;
                    return n < 1 || n > 1440 ? 'Enter 1 to 1440 minutes' : null;
                  },
                ),
                const SizedBox(height: 24),
                const Text('Was the customer available during the session? *'),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'yes', label: Text('Yes')),
                    ButtonSegment(value: 'no', label: Text('No')),
                  ],
                  emptySelectionAllowed: true,
                  selected: {?available},
                  onSelectionChanged: (s) =>
                      setState(() => available = s.firstOrNull),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  maxLines: 4,
                  maxLength: 2000,
                  decoration: const InputDecoration(
                    labelText: 'How did you perform the service? *',
                    alignLabelWithHint: true,
                    helperText:
                        'The customer will see this summary. Ratings stay private.',
                    helperMaxLines: 2,
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v ?? '').trim().isEmpty
                      ? 'Describe the completed session'
                      : null,
                  onChanged: (v) => description = v,
                ),
                RemedyImageField(
                  path: photo,
                  label: 'Session photo (optional)',
                  onChange: (v) => setState(() => photo = v),
                ),
                if (error != null)
                  Text(
                    error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: busy ? null : submit,
                  child: Text(busy ? 'Closing…' : 'Submit & close order'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class RemedyImageField extends StatelessWidget {
  const RemedyImageField({
    super.key,
    required this.label,
    required this.onChange,
    this.path,
    this.url,
  });
  final String label;
  final String? path, url;
  final ValueChanged<String?> onChange;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 8),
      Row(
        children: [
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () async {
              try {
                final file = await ImagePicker().pickImage(
                  source: ImageSource.gallery,
                  maxWidth: 1800,
                  imageQuality: 85,
                );
                if (context.mounted && file != null) onChange(file.path);
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
                }
              }
            },
            child: SizedBox.square(
              dimension: 92,
              child: path != null
                  ? Image.file(File(path!), fit: BoxFit.cover)
                  : url != null
                  ? Image.network(
                      url!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const Icon(Icons.add_a_photo_outlined),
                    )
                  : const Icon(Icons.add_rounded, size: 36),
            ),
          ),
          if (path != null)
            IconButton(
              tooltip: 'Remove selection',
              onPressed: () => onChange(null),
              icon: const Icon(Icons.close),
            ),
        ],
      ),
    ],
  );
}
