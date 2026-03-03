import 'package:dio/dio.dart';

class ApiService {
  ApiService._();

  static final ApiService instance = ApiService._();

  final Dio dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'));

  String? _token;

  set token(String? value) {
    _token = value;
    dio.options.headers['Authorization'] = value == null ? null : 'Bearer $value';
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await dio.post('/auth/login', data: {'email': email, 'password': password});
    return Map<String, dynamic>.from(res.data);
  }

  Future<List<dynamic>> getEvents() async => (await dio.get('/events')).data as List<dynamic>;

  Future<Map<String, dynamic>> getEvent(int id) async => Map<String, dynamic>.from((await dio.get('/events/$id')).data);

  Future<void> register(int id) async => dio.post('/events/$id/register');

  Future<Map<String, dynamic>> dashboard() async => Map<String, dynamic>.from((await dio.get('/dashboard/stats')).data);

  Future<Map<String, dynamic>> askAi(String question) async => Map<String, dynamic>.from((await dio.post('/ai/ask', data: {'question': question})).data);
}
