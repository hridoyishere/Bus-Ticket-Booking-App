import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../models/seat.dart';

class SeatTile extends StatelessWidget {
  const SeatTile({super.key, required this.seat, required this.onTap});

  final Seat seat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final booked = seat.isBooked;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 46,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: booked ? AppColors.booked : AppColors.availableSoft,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(14),
            topRight: Radius.circular(14),
            bottomLeft: Radius.circular(8),
            bottomRight: Radius.circular(8),
          ),
          border: Border.all(
            color: booked ? AppColors.booked : AppColors.available,
            width: 1.5,
          ),
        ),
        child: booked
            ? const Icon(Icons.close_rounded, color: Colors.white, size: 22)
            : Text(
                '${seat.number}',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.available,
                ),
              ),
      ),
    );
  }
}
