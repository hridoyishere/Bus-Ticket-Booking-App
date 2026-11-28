import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../models/bus.dart';

class BusCard extends StatelessWidget {
  const BusCard({super.key, required this.bus, required this.onTap});

  final Bus bus;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final low = bus.availableSeats <= 8;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 140,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _cover(),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          bus.type,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          bus.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textDark,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '\$${bus.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                        const Text(
                          ' /seat',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textMuted),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _timeColumn(bus.departure, bus.from, CrossAxisAlignment.start),
                        const Expanded(child: _RouteLine()),
                        _timeColumn(bus.arrival, bus.to, CrossAxisAlignment.end),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Icon(
                          Icons.event_seat_rounded,
                          size: 18,
                          color: low ? AppColors.danger : AppColors.available,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${bus.availableSeats} seats left',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: low ? AppColors.danger : AppColors.available,
                          ),
                        ),
                        const Spacer(),
                        const Text(
                          'Select seat',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded,
                            color: AppColors.primary),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cover() {
    final fallback = Container(
      decoration: const BoxDecoration(gradient: AppColors.headerGradient),
      child: const Icon(Icons.directions_bus_rounded,
          size: 56, color: Colors.white70),
    );
    if (bus.imageUrl == null) return fallback;
    return Image.network(
      bus.imageUrl!,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => fallback,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : fallback,
    );
  }

  Widget _timeColumn(String time, String city, CrossAxisAlignment align) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          time,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),
        Text(
          city,
          style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class _RouteLine extends StatelessWidget {
  const _RouteLine();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: const [
          Icon(Icons.circle, size: 8, color: AppColors.primary),
          Expanded(child: Divider(color: AppColors.booked, thickness: 1.5)),
          Icon(Icons.directions_bus_rounded,
              size: 20, color: AppColors.primary),
          Expanded(child: Divider(color: AppColors.booked, thickness: 1.5)),
          Icon(Icons.location_on, size: 16, color: AppColors.primary),
        ],
      ),
    );
  }
}
