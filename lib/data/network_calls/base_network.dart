import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:medcub/core/const_urls.dart';
import 'package:medcub/core/routes.dart';
import 'package:medcub/core/storageservice/storage_service.dart';
import 'package:medcub/data/network_calls/error_screen.dart';

class DioClient {
  factory DioClient() => _singleton;
  DioClient._internal() {
    _init();
  }

  static final DioClient _singleton = DioClient._internal();

  late Dio dio;
  late Dio tokenDio;

  void _init() {
    dio = Dio(
      BaseOptions(
        baseUrl: URLS.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {"Content-Type": "application/json"},
      ),
    );

    tokenDio = Dio(
      BaseOptions(
        baseUrl: URLS.baseUrl,
        headers: {"Content-Type": "application/x-www-form-urlencoded"},
      ),
    );

    // dio.interceptors.add(
    // InterceptorsWrapper(
    // onRequest: (options, handler) async {
    // final token = await StorageService.getToken();
    // if (token != null) {
    // print("🔐 Adding Access Token: $token");
    // options.headers["Authorization"] = "Bearer $token";
    // }
    // return handler.next(options);
    // },

    // onError: (DioException error, handler) async {
    // if (error.response?.statusCode == 401) {
    // print("⛔ 401 Received → Access token expired");
    // print("🔄 Trying refresh token...");

    // try {
    // final newTokens = await _refresh();

    // print("🎉 Refresh Success → Retrying original request...");

    // error.requestOptions.headers["Authorization"] =
    // "Bearer ${newTokens["access_token"]}";

    // final retryResponse = await dio.request(
    // error.requestOptions.path,
    // data: error.requestOptions.data,
    // options: Options(method: error.requestOptions.method),
    // );

    // return handler.resolve(retryResponse);
    // } catch (e) {
    // print("❌ Refresh failed → Logging out");
    // await StorageService.clear();
    // }
    // }

    // return handler.next(error);
    // },
    // ),
    // );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await StorageService.getToken();
          if (token != null) {
            print("🔐 Adding Access Token: $token");
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },

        onError: (DioException error, handler) async {
          final status = error.response?.statusCode;
          print("❌ API ERROR [$status]");
          print("🔍 Response: ${error.response?.data}");

          final ctx = NavigationService.context;

          void showError(String title, String message) {
            if (ctx == null) return;
            Navigator.push(
              ctx,
              MaterialPageRoute(
                builder: (_) => ErrorScreen(
                  title: title,
                  message: message,
                  onRetry: () {
                    Navigator.pop(ctx);
                    handler.next(error);
                  },
                ),
              ),
            );
          }

          final requestPath = error.requestOptions.uri.path;
          final isLoginRequest = requestPath.endsWith(URLS.login);
          final isRefreshRequest = requestPath.endsWith(URLS.refresh);

          // ---------------- NO INTERNET ----------------
          if (error.type == DioExceptionType.connectionError ||
              error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.unknown) {
            showError(
              "No Internet Connection",
              "Please check your network and try again.",
            );
            return;
          }

          // ---------------- INTERNAL SERVER ERROR ----------------
          if (status == 500) {
            showError(
              "Server Error",
              "Oops! Something went wrong.\nPlease try again later.",
            );
            return;
          }

          // ---------------- TOKEN EXPIRED → REFRESH ----------------
          if (status == 401 && !isLoginRequest && !isRefreshRequest) {
            try {
              print("⏳ Attempting refresh for request: $requestPath");
              final newTokens = await _refresh();

              error.requestOptions.headers["Authorization"] =
                  "Bearer ${newTokens["access_token"]}";

              final retryResponse = await dio.request(
                error.requestOptions.path,
                data: error.requestOptions.data,
                queryParameters: error.requestOptions.queryParameters,
                options: Options(method: error.requestOptions.method),
              );

              print("✅ Retry after refresh succeeded");
              return handler.resolve(retryResponse);
            } catch (e) {
              print("❌ Refresh failed: $e");
              showError("Session Expired", "Please log in again.");
              await StorageService.clear();
              return;
            }
          }

          // ---------------- BAD REQUEST / INVALID LOGIN ----------------
          if (status == 400 || status == 401) {
            showError(
              "Login Failed",
              "The email or password you entered is incorrect.",
            );
            return;
          }

          // ---------------- DEFAULT FALLBACK ----------------
          showError("Something Went Wrong", "Please try again later.");

          return handler.next(error);
        },
      ),
    );
  }

  // ---------------- REFRESH TOKEN ----------------
  Future<Map<String, dynamic>> _refresh() async {
    final refresh = await StorageService.getRefreshToken();

    print("======================================");
    print("🔄 Sending Refresh Request...");
    print("Refresh Token Used: $refresh");
    print("======================================");

    final response = await tokenDio.post(
      URLS.refresh,
      data: {"refresh_token": refresh},
    );

    print("🔁 REFRESH RESPONSE: ${response.data}");

    final newAccess = response.data["access_token"];
    final newRefresh = response.data["refresh_token"];

    if (newAccess != null && newRefresh != null) {
      await StorageService.saveToken(newAccess);
      await StorageService.saveRefreshToken(newRefresh);

      print("🎉 NEW ACCESS TOKEN SAVED");
      print("🎉 NEW REFRESH TOKEN SAVED");
    } else {
      print("❌ Backend did NOT return tokens!");
    }
    return response.data;
  }
}



// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:medcub/core/const_urls.dart';
// import 'package:medcub/core/storage_keys.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class DioClient {
// factory DioClient() {
// return _singleton;
// }

// DioClient._internal(){
// init();
// }

// static final DioClient _singleton = DioClient._internal();

// Dio? _dio;
// Dio? _tokenDio;

// static SharedPreferences? prefs;

// int authFailCount = 0;

// String token = "";

// Future<String> _getAuthorizationToken() async {
// prefs ??= await SharedPreferences.getInstance();
// token = prefs?.getString(StorageKeys.token) ?? "";
// print(token);
// return token;
// }

// String getAuthorizationToken() {
// return token;
// }

// dynamic init() {
// _dio = Dio();
// _dio!.options = BaseOptions(
// validateStatus: (status) => status! < 500,
// baseUrl: URLS.baseUrl,
// );
// // Used to get token
// _tokenDio = Dio();
// _tokenDio!.options = BaseOptions(
// validateStatus: (status) => status! < 500,
// baseUrl: URLS.baseUrl,
// );
// _tokenDio!.interceptors.add(
// InterceptorsWrapper(
// onRequest: (options, handler) async {
// return handler.next(options);
// },
// onResponse: (response, handler) async {
// debugPrint(response.realUri.toString());
// debugPrint(response.statusCode.toString());
// return handler.next(response);
// },
// onError: (error, handler) {
// debugPrint(error.response?.realUri.toString());
// debugPrint(error.response?.statusCode.toString());
// return handler.next(error);
// },
// ),
// );

// _dio!.interceptors.add(
// InterceptorsWrapper(
// onRequest: (options, handler) async {
// final token = await _getAuthorizationToken();
// if (token.isNotEmpty) {
// options.headers['Authorization'] = 'Bearer $token';
// }

// return handler.next(options);
// },
// onResponse: (response, handler) async {
// // Do something with response data
// // TODO: Remove Print Statements
// debugPrint(response.realUri.toString());
// debugPrint(response.statusCode.toString());

// if (response.statusCode == 401) {
// // _dio.interceptors.requestLock.lock();
// // _dio.interceptors.responseLock.lock();
// final options = response.requestOptions;

// // final fetchStatus = await authManager.refreshToken();

// // if (fetchStatus.status != ResponseStatus.SUCCESS) {
// // authManager.logout();
// // return handler.resolve(response);
// // }

// options.headers["Authorization"] =
// "Bearer ${await _getAuthorizationToken()}";

// // _dio.interceptors.requestLock.unlock();
// // _dio.interceptors.responseLock.unlock();

// if (options.data is FormData) {
// final formData = FormData();
// formData.fields.addAll(options.data.fields);
// options.data = formData;
// }

// final Response responses = await _dio!.fetch(options);

// return handler.resolve(responses);
// } else {
// return handler.resolve(response);
// }
// },
// onError: (error, handler) async {
// // TODO: Remove Print Statements
// debugPrint('Error');
// debugPrint(error.response?.realUri.toString());
// debugPrint(error.response?.data.toString());
// debugPrint(error.response?.statusCode?.toString() ?? '');

// if (error.response?.statusCode == 401) {
// final options = error.response!.requestOptions;

// // final fetchStatus = await authManager.refreshToken();

// // if (fetchStatus.status != ResponseStatus.SUCCESS) {
// // authManager.logout();
// // return handler.resolve(error.response!);
// // }

// options.headers["Authorization"] =
// "Bearer ${await _getAuthorizationToken()}";

// if (options.data is FormData) {
// final formData = FormData();
// formData.fields.addAll(options.data.fields);
// options.data = formData;
// }

// final Response responses = await _dio!.fetch(options);

// return handler.resolve(responses);
// } else {
// return handler.reject(error);
// }
// },
// ),
// );
// }

// void _init() {
// _dio!.options.baseUrl = URLS.baseUrl;
// _dio!.options.connectTimeout = const Duration(seconds: 15);
// _dio!.options.receiveTimeout = const Duration(seconds: 15);
// _dio!.options.headers = {
// 'Content-Type': 'application/json',
// 'Accept': 'application/json',
// };
// }

// Dio? get ref => _dio;

// Dio? get tokenRef => _tokenDio;
// }

// final dioClient = DioClient();