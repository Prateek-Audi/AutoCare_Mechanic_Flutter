import 'dart:convert';
import 'dart:io';
import 'dart:io';
import 'dart:io';
import 'dart:isolate';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../widgets/utils.dart';

class ApiBaseHelper {
  static String baseUrl = "https://api.lapautocareservices.in/api/v1/";

  // final Utils utils = Utils();
  Map<String, String> headers = {};
  String? sessionCookie;

  var box = GetStorage();

  _authFailure(message) {
    Utils.showToast(message);
    Get.back();
  }


  Future<dynamic> postApi(String url, Map<String, dynamic> reqBody) async {
    var responseJson;
    debugPrint("data==>" + reqBody.toString(), wrapWidth: 1024);
    debugPrint("data==>" + baseUrl + url);

    http.Response response = await http
        .post(Uri.parse(baseUrl + url), body: jsonEncode(reqBody), headers: {
      HttpHeaders.contentTypeHeader: 'application/json',

    });

    // updateCookie(response);
    debugPrint("data==>${response.body}" , wrapWidth: 1024);
    try {
      responseJson = _returnResponse(response);
      return responseJson;
    } catch (e) {
      print("===" + e.toString());
      e.toString();
    }
  }
  Future<dynamic> getBearer(String url, Map<String, String>? data) async {
    if (kDebugMode) {
      print(baseUrl + url);
      print(data);
      print('===================>>>>>>>>>>>>>>>>>>>>>>   ${box.read('token')}');
    }
    var responseJson;
    // try {
      final response = await http.get(
        Uri.parse(baseUrl + url).replace(queryParameters: data),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          'Authorization': 'Bearer ${box.read('token')}',
        },
      );
      debugPrint("data==>" + response.body, wrapWidth: 1024);
      return responseJson = _returnResponse(response);
    // } on SocketException {
    //   utils.snackbar("Opps!", "Please check your internet");
      // throw Exception('Check Your Network Connection');
    // }
  }

  Future<dynamic> getApi(String url, Map<String, String>? data) async {
    if (kDebugMode) {
      print(baseUrl + url);
      print(data);
      print('===================>>>>>>>>>>>>>>>>>>>>>>   ${box.read('token')}');
    }
    var responseJson;
    // try {
    final response = await http.get(
      Uri.parse(baseUrl + url).replace(queryParameters: data),
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
      },
    );
    debugPrint("data==>" + response.body, wrapWidth: 1024);
    return responseJson = _returnResponse(response);
    // } on SocketException {
    //   utils.snackbar("Opps!", "Please check your internet");
    // throw Exception('Check Your Network Connection');
    // }
  }

  Future<dynamic> get(String url, Map<String, String>? data) async {
    if (kDebugMode) {
      print(Uri.parse(baseUrl + url).replace(queryParameters: data));
      print(data);
      print('===================>>>>>>>>>>>>>>>>>>>>>>   ${box.read('token')}');
    }
    var responseJson;
    try {
      final response = await http.get(
        Uri.parse(baseUrl + url).replace(queryParameters: data),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          'Authorization': 'Bearer ${box.read('token')}',
          // 'userId': box.read("userId"),

        },
      );
      debugPrint("data==>" + response.body, wrapWidth: 10024);
      return responseJson = _returnResponse(response);
    } on SocketException {
      // utils.snackbar("Opps!", "Please check your internet");
      throw Exception('Check Your Network Connection');
    }
  }

  Future<dynamic> putBearer(String url, Map<String,dynamic> data) async {
    if (kDebugMode) {
      print(baseUrl + url);
      print(data);
      print('===================>>>>>>>>>>>>>>>>>>>>>>   ${box.read('token')}');
    }
    var responseJson;
    try {
      final response = await http.put(
        Uri.parse(baseUrl + url),
        body: jsonEncode(data),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          'Authorization': 'Bearer ${box.read('token')}',
        },
      );
      debugPrint("data==>" + response.body, wrapWidth: 1024);
      return responseJson = _returnResponse(response);
    } on SocketException {
      // utils.snackbar("Opps!", "Please check your internet");
      throw Exception('Check Your Network Connection');
    }
  }



  Future<dynamic> getAuthCall(String url, Map<String, String>? data) async {
    if (kDebugMode) {
      print(Uri.parse(baseUrl + url).replace(queryParameters: data));
      print(data);
      print('===================>>>>>>>>>>>>>>>>>>>>>>   ${box.read('token')}');
    }
    var responseJson;
    try {
      final response = await http.get(
        Uri.parse(baseUrl + url).replace(queryParameters: data),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          'Authorization': 'Bearer ${box.read('token')}',
        },
      );
      debugPrint("data==>" + response.body, wrapWidth: 10024);
      return responseJson = _returnResponse(response);
    } on SocketException {
      // utils.snackbar("Opps!", "Please check your internet");
      throw Exception('Check Your Network Connection');
    }
  }

  Future<dynamic> postBearer(String url, Map<String,dynamic> data) async {
    if (kDebugMode) {
      print(baseUrl + url);
      print(data);
      print('===================>>>>>>>>>>>>>>>>>>>>>>   ${box.read('token')}');
    }
    var responseJson;
    try {
      http.Response response = await http.post(
        Uri.parse(baseUrl + url),
        body: jsonEncode(data),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.authorizationHeader: 'Bearer ${box.read('token')}',
          'userId': box.read("userId"),
        },
      );
      debugPrint("data==>" + response.body, wrapWidth: 1024);
      return responseJson = _returnResponse(response);
    } on SocketException {
      // utils.snackbar("Opps!", "Please check your internet");
      throw Exception('Check Your Network Connection');
    }
  }

  Future<dynamic> patchBearer(String url, Map<String,dynamic> data) async {
    if (kDebugMode) {
      print(baseUrl + url);
      print(data);
      print('===================>>>>>>>>>>>>>>>>>>>>>>   ${box.read('token')}');
    }
    var responseJson;
    try {
      final response = await http.patch(
        Uri.parse(baseUrl + url),
        body: jsonEncode(data),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          'Authorization': 'Bearer ${box.read('token')}',
        },
      );
      debugPrint("data==>" + response.body, wrapWidth: 1024);
      return responseJson = _returnResponse(response);
    } on SocketException {
      // utils.snackbar("Opps!", "Please check your internet");
      throw Exception('Check Your Network Connection');
    }
  }

  Future<dynamic> postQuery(String url, Map<String,dynamic> data,Map<String,dynamic> query) async {
    if (kDebugMode) {
      print(Uri.parse(baseUrl + url).replace(queryParameters: query));
      print(data);
      print('===================>>>>>>>>>>>>>>>>>>>>>>   ${box.read('token')}');
    }
    var responseJson;
    try {
      http.Response response = await http.post(
        Uri.parse(baseUrl + url).replace(queryParameters: query),
        body: jsonEncode(data),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.authorizationHeader: 'Bearer ${box.read('token')}',
          'userId': box.read("userId"),
        },
      );
      debugPrint("datakk==>" + response.body, wrapWidth: 1024);
      return responseJson = _returnResponse(response);
    } on SocketException {
      // utils.snackbar("Opps!", "Please check your internet");
      throw Exception('Check Your Network Connection');
    }
  }


  dynamic _returnResponse(http.Response response) async {
    switch (response.statusCode) {
      case 201 || 200:
        final data = await Isolate.run(() {
          var responseJson = jsonDecode(response.body);

          return responseJson;
        });
        return data;
      case 401 || 400:
          var responseJson = jsonDecode(response.body);

          _authFailure(responseJson['errors'][0]['msg']);

        return responseJson;
      case 422:
        var responseJson = jsonDecode(response.body);

        return responseJson;
      case 404:
        var responseJson = jsonDecode(response.body);
        _authFailure(responseJson['msg']);
        print("dattatat---$responseJson");
        return responseJson;
      default:
        return null;
    }
  }
  void updateCookie(http.Response response) {
    String? rawCookie = response.headers['set-cookie'];
    if (rawCookie != null) {
      List<String> cookies = rawCookie.split(';');
      headers['cookie'] = cookies.join('; ');
      sessionCookie = rawCookie.split(';').map((cookie) => cookie.trim()).join('; ');

    }print("cookies---$sessionCookie");

    if(sessionCookie!=null){
      box.write("cookie", sessionCookie);
    }
  }



}
