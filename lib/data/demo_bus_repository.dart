import 'dart:math';

import '../models/booking.dart';
import '../models/bus.dart';
import '../models/seat.dart';
import 'bus_repository.dart';

/// In-memory demo data. Replace with a real API later.
class DemoBusRepository implements BusRepository {
  DemoBusRepository() {
    _buses = _generate();
  }

  late final List<Bus> _buses;
  final List<Booking> _bookings = [];

  static const _routes = [
    ('Boston', 'New York'),
    ('New York', 'Washington'),
    ('Chicago', 'Detroit'),
    ('Seattle', 'Portland'),
    ('Austin', 'Dallas'),
  ];

  static const _types = ['AC Sleeper', 'AC Seater', 'Economy', 'Luxury'];

  static const _times = [
    ('06:00', '10:30'),
    ('08:15', '13:00'),
    ('09:30', '14:15'),
    ('11:00', '15:45'),
    ('13:30', '18:00'),
    ('15:00', '19:30'),
    ('17:45', '22:15'),
    ('20:00', '00:30'),
    ('21:30', '02:00'),
    ('23:00', '04:30'),
  ];

  List<Bus> _generate() {
    return List.generate(10, (i) {
      final rnd = Random(i + 7);
      final route = _routes[i % _routes.length];
      final time = _times[i];

      final seats = List.generate(40, (s) {
        final booked = rnd.nextDouble() < 0.35;
        return Seat(
          number: s + 1,
          isBooked: booked,
          passengerName: booked ? 'Demo Passenger' : null,
          from: booked ? route.$1 : null,
          to: booked ? route.$2 : null,
        );
      });

      return Bus(
        id: 'bus_${i + 1}',
        name: 'Bus ${i + 1}',
        type: _types[i % _types.length],
        from: route.$1,
        to: route.$2,
        departure: time.$1,
        arrival: time.$2,
        price: 25.0 + (i % 5) * 5,
        // Demo image. Falls back to a gradient if it fails to load.
        imageUrl: 'https://images.unsplash.com/photo-1570125909232-eb263c188f7e?w=800',
        seats: seats,
      );
    });
  }

  @override
  Future<List<Bus>> fetchBuses() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _buses;
  }

  @override
  Future<List<Booking>> fetchBookings() async => List.of(_bookings);

  @override
  Future<Booking> bookSeat({
    required String busId,
    required int seatNumber,
    required String passengerName,
    required String from,
    required String to,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final bus = _buses.firstWhere((b) => b.id == busId);
    final seat = bus.seats.firstWhere((s) => s.number == seatNumber);
    if (seat.isBooked) throw Exception('Seat $seatNumber is already booked');

    seat
      ..isBooked = true
      ..passengerName = passengerName
      ..from = from
      ..to = to;

    final booking = Booking(
      id: 'BK${1000 + _bookings.length + 1}',
      busName: bus.name,
      seatNumber: seatNumber,
      passengerName: passengerName,
      from: from,
      to: to,
      price: bus.price,
      bookedAt: DateTime.now(),
    );
    _bookings.insert(0, booking);
    return booking;
  }
}
