class Booking {
  const Booking({
    required this.id,
    required this.busName,
    required this.seatNumber,
    required this.passengerName,
    required this.from,
    required this.to,
    required this.price,
    required this.bookedAt,
  });

  final String id;
  final String busName;
  final int seatNumber;
  final String passengerName;
  final String from;
  final String to;
  final double price;
  final DateTime bookedAt;
}
