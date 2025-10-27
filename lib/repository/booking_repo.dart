import '../core/api_services.dart';
import '../models/booking_model/booking_model.dart';

class BookingRepository {
  final ApiService api;
  BookingRepository(this.api);

  Future<List<BookingModel>> fetchBookings() async {
    final resp = await api.get('/bookings');
    print('response of fetch bookings $resp');
    if (resp.statusCode == 200) {
      final List data = resp.data as List;
      return data.map((e) => BookingModel.fromJson(e)).toList();
    }
    throw Exception('Failed to fetch bookings');
  }

  Future<BookingModel> updateStatus(int id, String status) async {
    final resp = await api.patch('/bookings/$id', {'status': status});

    if (resp.statusCode == 200) {
      return BookingModel.fromJson(resp.data);
    }
    throw Exception('Failed to update booking');
  }
}