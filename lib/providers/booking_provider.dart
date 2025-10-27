import 'package:flutter/cupertino.dart';

import '../models/booking_model/booking_model.dart';
import '../repository/booking_repo.dart';

class BookingProvider extends ChangeNotifier {
  final BookingRepository repo;
  List<BookingModel> bookings = [];
  bool loading = false;
  String? error;

  // filters
  String search = '';
  DateTime? selectedDate;

  BookingProvider(this.repo);

  void setSelectedDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  Future<void> loadBookings({DateTime? date}) async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      bookings = await repo.fetchBookings();
    } catch (e) {
      error = e.toString();
    }

    loading = false;
    notifyListeners();
  }
  // Future<void> loadBookings() async {
  //   loading = true; error = null; notifyListeners();
  //   try {
  //     bookings = await repo.fetchBookings();
  //   } catch (e) {
  //     error = e.toString();
  //   }
  //   loading = false; notifyListeners();
  // }

  // Future<bool> patchStatus(int id, String status) async {
  //   try {
  //     final updated = await repo.updateStatus(id, status);
  //     final idx = bookings.indexWhere((b) => b.id == id);
  //     if (idx >= 0) bookings[idx] = updated;
  //     notifyListeners();
  //     return true;
  //   } catch (e) {
  //     error = e.toString(); notifyListeners(); return false;
  //   }
  // }
  Future<bool> patchStatus(int id, String status) async {
    try {
      final updated = await repo.updateStatus(id, status);
      final idx = bookings.indexWhere((b) => b.id == id);
      if (idx >= 0) bookings[idx] = updated;
      notifyListeners();
      return true;
    } catch (e) {
      error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // client-side search+date filtering:
  List<BookingModel> get filtered {
    return bookings.where((b) {
      final matchesSearch = search.isEmpty ||
          b.roomNo.contains(search) ||
          b.guestName.contains(search);

      // Convert b.date (String) to DateTime
      DateTime? bookingDate;
      try {
        bookingDate = DateTime.parse(b.date.toString());
      } catch (_) {
        bookingDate = null;
      }

      final matchesDate = selectedDate == null ||
          (bookingDate != null &&
              bookingDate.year == selectedDate!.year &&
              bookingDate.month == selectedDate!.month &&
              bookingDate.day == selectedDate!.day);

      return matchesSearch && matchesDate;
    }).toList();
  }

  // List<BookingModel> get filtered {
  //   return bookings.where((b) {
  //     final matchesSearch = search.isEmpty ||
  //         b.roomNo.characters.toString().contains(search.characters.toString()) ||
  //         b.guestName.characters.toString().contains(search.characters.toString());
  //
  //     // If bookingDate is already DateTime, use directly
  //     final matchesDate = selectedDate == null ||
  //         (b.date.year == selectedDate!.year &&
  //             b.date.month == selectedDate!.month &&
  //             b.date.day == selectedDate!.day);
  //
  //     return matchesSearch && matchesDate;
  //   }).toList();
  // }

  void setSearch(String s) {
    search = s;
    notifyListeners();
  }

  void setDate(DateTime? d) {
    selectedDate = d;
    notifyListeners();
  }
}
