import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../models/bus.dart';
import '../models/seat.dart';

class BookingRequest {
  const BookingRequest({
    required this.name,
    required this.from,
    required this.to,
  });

  final String name;
  final String from;
  final String to;
}

Future<BookingRequest?> showBookingDialog(
  BuildContext context, {
  required Bus bus,
  required Seat seat,
}) {
  return showDialog<BookingRequest>(
    context: context,
    builder: (_) => _BookingDialog(bus: bus, seat: seat),
  );
}

class _BookingDialog extends StatefulWidget {
  const _BookingDialog({required this.bus, required this.seat});

  final Bus bus;
  final Seat seat;

  @override
  State<_BookingDialog> createState() => _BookingDialogState();
}

class _BookingDialogState extends State<_BookingDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name = TextEditingController();
  late final TextEditingController _from =
      TextEditingController(text: widget.bus.from);
  late final TextEditingController _to =
      TextEditingController(text: widget.bus.to);

  @override
  void dispose() {
    _name.dispose();
    _from.dispose();
    _to.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      BookingRequest(
        name: _name.text.trim(),
        from: _from.text.trim(),
        to: _to.text.trim(),
      ),
    );
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.event_seat_rounded,
                color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Book Seat ${widget.seat.number}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w800)),
                Text(
                  widget.bus.name,
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Passenger name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: _required,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _from,
                decoration: const InputDecoration(
                  labelText: 'From',
                  prefixIcon: Icon(Icons.trip_origin),
                ),
                validator: _required,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _to,
                decoration: const InputDecoration(
                  labelText: 'To',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                validator: _required,
              ),
            ],
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Confirm booking')),
      ],
    );
  }
}
