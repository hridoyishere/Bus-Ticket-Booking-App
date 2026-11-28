class Seat {
  Seat({
    required this.number,
    this.isBooked = false,
    this.passengerName,
    this.from,
    this.to,
  });

  final int number;
  bool isBooked;
  String? passengerName;
  String? from;
  String? to;
}
