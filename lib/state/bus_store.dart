import 'package:flutter/foundation.dart';

import '../data/bus_repository.dart';
import '../models/booking.dart';
import '../models/bus.dart';

class BusStore extends ChangeNotifier {
  BusStore(this._repo);

  final BusRepository _repo;

  List<Bus> _buses = [];
  List<Booking> _bookings = [];
  bool _loading = false;
  String? _error;

  List<Bus> get buses => _buses;
  List<Booking> get bookings => _bookings;
  bool get isLoading => _loading;
  String? get error => _error;

  double get totalSpent => _bookings.fold(0, (sum, b) => sum + b.price);

  Bus busById(String id) => _buses.firstWhere((b) => b.id == id);

  Future<void> loadAll() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _buses = await _repo.fetchBuses();
      _bookings = await _repo.fetchBookings();
    } catch (e) {
      _error = 'Could not load buses. Please try again.';
    }
    _loading = false;
    notifyListeners();
  }

  /// Throws if booking fails; the UI shows the error.
  Future<Booking> bookSeat({
    required String busId,
    required int seatNumber,
    required String passengerName,
    required String from,
    required String to,
  }) async {
    final booking = await _repo.bookSeat(
      busId: busId,
      seatNumber: seatNumber,
      passengerName: passengerName,
      from: from,
      to: to,
    );
    _bookings = await _repo.fetchBookings();
    notifyListeners();
    return booking;
  }
}
