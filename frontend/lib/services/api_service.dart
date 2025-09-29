import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/user_model.dart';
import '../models/herb_model.dart';
import '../models/doctor_model.dart';
import '../models/product_model.dart';
import '../models/appointment_model.dart';

class ApiService {
  static const String baseUrl = ApiConfig.baseUrl;

  static String? _token;

  static void setToken(String token) {
    _token = token;
  }

  static void clearToken() {
    _token = null;
  }

  static Map<String, String> get _headers {
    final headers = {
      'Content-Type': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // Authentication APIs
  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.login),
        headers: ApiConfig.defaultHeaders,
        body: json.encode({
          'email': email,
          'password': password,
        }),
      );

      final data = json.decode(response.body);

      if (response.statusCode == 200) {
        if (data['data']['tokens'] != null) {
          setToken(data['data']['tokens']['accessToken']);
        }
        return {'success': true, 'data': data['data']};
      } else {
        return {'success': false, 'message': data['message'] ?? 'Login failed'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: $e'};
    }
  }

  static Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    String role = 'client',
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.register),
        headers: ApiConfig.defaultHeaders,
        body: json.encode({
          'fullName': fullName,
          'email': email,
          'phone': phone,
          'password': password,
          'role': role,
        }),
      );

      final data = json.decode(response.body);

      if (response.statusCode == 201) {
        return {'success': true, 'data': data['data']};
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Registration failed'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: $e'};
    }
  }

  // User APIs
  static Future<UserModel?> getProfile() async {
    try {
      final response = await http.get(
        Uri.parse(ApiConfig.profile),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return UserModel.fromJson(data['data']['user']);
      }
      return null;
    } catch (e) {
      print('Error getting profile: $e');
      return null;
    }
  }

  // Herbs APIs
  static Future<List<HerbModel>> getHerbs({
    int page = 1,
    int limit = 20,
    String? search,
    String? category,
  }) async {
    try {
      var uri = Uri.parse('${ApiConfig.allHerbs}?page=$page&limit=$limit');
      if (search != null && search.isNotEmpty) {
        uri = uri.replace(
            queryParameters: {...uri.queryParameters, 'search': search});
      }
      if (category != null && category.isNotEmpty) {
        uri = uri.replace(
            queryParameters: {...uri.queryParameters, 'category': category});
      }

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> herbsData = data['data']['herbs'] ?? [];
        return herbsData.map((herb) => HerbModel.fromJson(herb)).toList();
      }
      return [];
    } catch (e) {
      print('Error getting herbs: $e');
      return [];
    }
  }

  static Future<HerbModel?> getHerbById(String id) async {
    try {
      final response = await http.get(
        Uri.parse(ApiConfig.herbById(id)),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return HerbModel.fromJson(data['data']['herb']);
      }
      return null;
    } catch (e) {
      print('Error getting herb: $e');
      return null;
    }
  }

  // Doctors APIs
  static Future<List<DoctorModel>> getDoctors({
    int page = 1,
    int limit = 20,
    String? specialty,
    String? search,
  }) async {
    try {
      var uri = Uri.parse('${ApiConfig.doctors}?page=$page&limit=$limit');
      if (specialty != null && specialty.isNotEmpty) {
        uri = uri.replace(
            queryParameters: {...uri.queryParameters, 'specialty': specialty});
      }
      if (search != null && search.isNotEmpty) {
        uri = uri.replace(
            queryParameters: {...uri.queryParameters, 'search': search});
      }

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> doctorsData = data['data']['doctors'] ?? [];
        return doctorsData
            .map((doctor) => DoctorModel.fromJson(doctor))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error getting doctors: $e');
      return [];
    }
  }

  static Future<DoctorModel?> getDoctorById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.doctors}/$id'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return DoctorModel.fromJson(data['data']['doctor']);
      }
      return null;
    } catch (e) {
      print('Error getting doctor: $e');
      return null;
    }
  }

  // Products APIs
  static Future<List<ProductModel>> getProducts({
    int page = 1,
    int limit = 20,
    String? search,
    String? category,
  }) async {
    try {
      var uri = Uri.parse('${ApiConfig.allProducts}?page=$page&limit=$limit');
      if (search != null && search.isNotEmpty) {
        uri = uri.replace(
            queryParameters: {...uri.queryParameters, 'search': search});
      }
      if (category != null && category.isNotEmpty) {
        uri = uri.replace(
            queryParameters: {...uri.queryParameters, 'category': category});
      }

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> productsData = data['data']['products'] ?? [];
        return productsData
            .map((product) => ProductModel.fromJson(product))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error getting products: $e');
      return [];
    }
  }

  // Appointments APIs
  static Future<Map<String, dynamic>> bookAppointment({
    required String doctorId,
    required DateTime date,
    required String startTime,
    required String endTime,
    required String type,
    required String reason,
    List<String>? symptoms,
    String? notes,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.bookAppointment),
        headers: _headers,
        body: json.encode({
          'doctor': doctorId,
          'date': date.toIso8601String(),
          'timeSlot': {
            'start': startTime,
            'end': endTime,
          },
          'type': type,
          'reason': reason,
          'symptoms': symptoms ?? [],
          'patientNotes': notes ?? '',
        }),
      );

      final data = json.decode(response.body);

      if (response.statusCode == 201) {
        return {'success': true, 'data': data['data']};
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Booking failed'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: $e'};
    }
  }

  static Future<List<AppointmentModel>> getMyAppointments() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.allAppointments}/patient'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> appointmentsData =
            data['data']['appointments'] ?? [];
        return appointmentsData
            .map((appointment) => AppointmentModel.fromJson(appointment))
            .toList();
      }
      return [];
    } catch (e) {
      print('Error getting appointments: $e');
      return [];
    }
  }
}
