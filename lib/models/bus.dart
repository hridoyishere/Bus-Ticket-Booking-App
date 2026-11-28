import 'seat.dart';

class Bus {
  Bus({
    required this.id,
    required this.name,
    required this.type,
    required this.from,
    required this.to,
    required this.departure,
    required this.arrival,
    required this.price,
    required this.seats,
    this.imageUrl,
  });

  final String id;
  final String name;
  final String type;
  final String from;
  final String to;
  final String departure;
  final String arrival;
  final double price;
  final String? imageUrl;
  final List<Seat> seats;

  int get availableSeats => seats.where((s) => !s.isBooked).length;
  int get bookedSeats => seats.length - availableSeats;
}
