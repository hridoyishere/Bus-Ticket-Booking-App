import '../models/booking.dart';
import '../models/bus.dart';

/// The app only talks to this interface.
/// To use real data, create ApiBusRepository implements BusRepository
/// and pass it in main.dart. No UI code needs to change.
abstract class BusRepository {
  Future<List<Bus>> fetchBuses();
  Future<List<Booking>> fetchBookings();
  Future<Booking> bookSeat({
    required String busId,
    required int seatNumber,
    required String passengerName,
    required String from,
    required String to,
  });
}
