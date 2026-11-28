import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../models/bus.dart';
import '../models/seat.dart';
import '../state/bus_store.dart';
import '../widgets/booking_dialog.dart';
import '../widgets/seat_tile.dart';

class SeatScreen extends StatelessWidget {
  const SeatScreen({super.key, required this.busId});

  final String busId;

  Future<void> _onSeatTap(BuildContext context, Bus bus, Seat seat) async {
    final messenger = ScaffoldMessenger.of(context);
    final store = context.read<BusStore>();

    if (seat.isBooked) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text('Seat ${seat.number} is already booked'),
          ),
        );
      return;
    }

    final request = await showBookingDialog(context, bus: bus, seat: seat);
    if (request == null) return;

    try {
      await store.bookSeat(
        busId: bus.id,
        seatNumber: seat.number,
        passengerName: request.name,
        from: request.from,
        to: request.to,
      );
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.available,
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Seat ${seat.number} booked successfully for ${request.name}!',
                  ),
                ),
              ],
            ),
          ),
        );
    } catch (e) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.danger,
            content: Text('Booking failed: $e'),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bus = context.watch<BusStore>().busById(busId);

    return Scaffold(
      appBar: AppBar(title: Text('${bus.name} - Select Seat')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _summary(bus),
          const SizedBox(height: 16),
          const _Legend(),
          const SizedBox(height: 16),
          _seatLayout(context, bus),
        ],
      ),
    );
  }

  Widget _summary(Bus bus) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.headerGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${bus.from}  →  ${bus.to}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${bus.departure} - ${bus.arrival}  •  ${bus.type}',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${bus.availableSeats}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text('available',
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _seatLayout(BuildContext context, Bus bus) {
    final rows = <Widget>[];
    for (var i = 0; i < bus.seats.length; i += 4) {
      final r = bus.seats.sublist(i, i + 4);
      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SeatTile(seat: r[0], onTap: () => _onSeatTap(context, bus, r[0])),
              const SizedBox(width: 10),
              SeatTile(seat: r[1], onTap: () => _onSeatTap(context, bus, r[1])),
              const SizedBox(width: 50), // aisle
              SeatTile(seat: r[2], onTap: () => _onSeatTap(context, bus, r[2])),
              const SizedBox(width: 10),
              SeatTile(seat: r[3], onTap: () => _onSeatTap(context, bus, r[3])),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
              color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('FRONT',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textMuted)),
              Icon(Icons.radio_button_checked, color: AppColors.textMuted),
            ],
          ),
          const Divider(height: 24),
          ...rows,
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LegendItem(color: AppColors.available, label: 'Available'),
        SizedBox(width: 24),
        _LegendItem(color: AppColors.booked, label: 'Booked'),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 8),
        Text(label,
            style: const TextStyle(
                fontWeight: FontWeight.w600, color: AppColors.textDark)),
      ],
    );
  }
}
