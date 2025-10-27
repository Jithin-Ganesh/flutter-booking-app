import 'dart:io';

import 'package:dio/dio.dart';

import 'package:network_info_plus/network_info_plus.dart';



class ApiService {
  final Dio _dio;

  ApiService(String baseUrl)
      : _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 5),
  ));

  Future<Response> get(String path,
      {Map<String, dynamic>? queryParameters}) async {
    return _dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, dynamic data) async {
    return _dio.post(path, data: data);
  }

  Future<Response> patch(String path, dynamic data) async {
    return _dio.patch(path, data: data);
  }


  static const int defaultPort = 3000;

  static Future<String> getSystemIPv4() async {
    try {
      final interfaces = await NetworkInterface.list(
        includeLoopback: false,
        type: InternetAddressType.IPv4,
      );

      for (final interface in interfaces) {
        // Skip virtual/loopback/Bluetooth interfaces
        final name = interface.name.toLowerCase();

        if (name.contains('vmware') ||
            name.contains('virtual') ||
            name.contains('vbox') ||
            name.contains('hyper') ||
            name.contains('bluetooth') ||
            name.contains('local area connection') ||
            name.contains('ethernet')) {
          continue; // Skip these
        }

        for (final addr in interface.addresses) {
          // ✅ Ensure it's a valid 192.168.x.x IP
          if (addr.address.startsWith('192.168.')) {
            print('✅ Using Wi-Fi IP: ${addr.address}');
            return addr.address;
          }
        }
      }

      print('⚠️ No valid Wi-Fi IP found, using fallback.');
      return '127.0.0.1';
    } catch (e) {
      print('⚠️ Error getting IPv4: $e');
      return '127.0.0.1';
    }
  }
  static Future<String> getApiBase() async {
    final ip = await getSystemIPv4();
    final url = 'http://$ip:$defaultPort';
    print('🌐 API Base URL: $url');
    return url;
  }
}