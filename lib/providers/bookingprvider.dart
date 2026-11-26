import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/services/bookingservice.dart';

class Bookingprvider extends ChangeNotifier {
  Future<void> requestCreateBooking({
    required int seatId,
    required int movieId,
    required String customerName,
  }) async {
    await Bookingservice.CreateBooking(
      seatId: seatId,
      movieId: movieId,
      customerName: customerName,
    );
    notifyListeners();
  }

  Future<void> requestUpdateBooking({
    required String customerName,
    required int bookingId,
  }) async {
    await Bookingservice.UpdateBooking(
      id: bookingId,
      customerName: customerName,
    );
    notifyListeners();
  }

  Future<void> requestDeleteBooking({required int bookingId}) async {
    await Bookingservice.DeleteBooking(id: bookingId);
    notifyListeners();
  }
}
