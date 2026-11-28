import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../state/bus_store.dart';
import '../widgets/bus_card.dart';
import 'seat_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<BusStore>();

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(
              20, MediaQuery.of(context).padding.top + 20, 20, 28),
          decoration: const BoxDecoration(
            gradient: AppColors.headerGradient,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Where to next?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Pick a bus and choose your seat',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ),
        Expanded(child: _body(context, store)),
      ],
    );
  }

  Widget _body(BuildContext context, BusStore store) {
    if (store.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (store.error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(store.error!),
            const SizedBox(height: 12),
            FilledButton(onPressed: store.loadAll, child: const Text('Retry')),
          ],
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: store.loadAll,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
        itemCount: store.buses.length,
        itemBuilder: (context, i) {
          final bus = store.buses[i];
          return BusCard(
            bus: bus,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SeatScreen(busId: bus.id)),
            ),
          );
        },
      ),
    );
  }
}
