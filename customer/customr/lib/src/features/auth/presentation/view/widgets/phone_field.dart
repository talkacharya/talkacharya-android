import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:talkacharya_ui/talkacharya_ui.dart';

import '../../../../../core/l10n/l10n.dart';
import '../../../../../core/utils/countries.dart';

/// Phone-number field for the sign-in screen: the [country]'s flag and dialling
/// code, which open the country list, and the number itself. The [controller]
/// holds the raw digits without the dialling code.
class PhoneNumberField extends StatefulWidget {
  const PhoneNumberField({
    required this.controller,
    required this.country,
    required this.onCountryTap,
    required this.onSubmit,
    this.enabled = true,
    super.key,
  });

  final TextEditingController controller;
  final Country country;
  final VoidCallback onCountryTap;
  final VoidCallback? onSubmit;
  final bool enabled;

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  final _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (mounted) setState(() => _focused = _focusNode.hasFocus);
    });
    widget.controller.addListener(_onChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final brand = context.brand;
    final complete = widget.country.accepts(widget.controller.text);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: const EdgeInsets.only(left: 8, right: 12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _focused ? scheme.primary : brand.hairline,
          width: _focused ? 1.5 : 1,
        ),
        boxShadow: _focused
            ? [
                BoxShadow(
                  color: scheme.primary.withValues(alpha: 0.14),
                  blurRadius: 14,
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: context.l10n.authCountryTitle,
            child: InkWell(
              onTap: widget.enabled ? widget.onCountryTap : null,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 2, 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.country.flag,
                      style: const TextStyle(fontSize: 22),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '+${widget.country.dial}',
                      style: TextStyle(
                        color: brand.ink,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down_rounded,
                      color: brand.inkMuted,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: 1,
            height: 24,
            margin: const EdgeInsets.only(left: 4, right: 14),
            color: brand.hairline,
          ),
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              enabled: widget.enabled,
              autofocus: true,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              maxLength: widget.country.maxDigits,
              cursorColor: scheme.primary,
              style: TextStyle(
                color: brand.ink,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 2,
              ),
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                counterText: '',
                filled: false,
                isCollapsed: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                hintText: widget.country.isIndia
                    ? '00000 00000'
                    : '000 000 000',
                hintStyle: TextStyle(
                  color: brand.inkMuted.withValues(alpha: 0.5),
                  letterSpacing: 2,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onSubmitted: (_) => widget.onSubmit?.call(),
            ),
          ),
          AnimatedScale(
            scale: complete ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutBack,
            child: Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Icon(
                Icons.check_circle_rounded,
                color: scheme.primary,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
