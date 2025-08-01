import 'dart:convert';
import 'package:code/core/utils/services/urls.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import '../helpers/logger_helper.dart';

class ApiService {
  http.Client? httClient;

  ApiService({this.httClient}) {
    httClient ??= http.Client();
  }

  Future<http.Response> getRequest(String url) async {
    final completeUrl = "${Urls.baseUrl}${Urls.apiVersion}$url";
    logger.i('Checking for Get API start & end point $completeUrl');
    final headers = {'Content-Type': 'application/json'};

    return httClient!.get(Uri.parse(completeUrl), headers: headers);
  }

  Future<http.Response> postRequest(String url, Map<String, dynamic> body,
      {bool checkAccessValidity = true}) async {
    var completeUrl = "${Urls.baseUrl}${Urls.apiVersion}$url";
    logger.i("Checking for Post API start & end point $completeUrl");
    var headers = await _getHeaders();
    var encodedBody = json.encode(body);
    return httClient!
        .post(Uri.parse(completeUrl), headers: headers, body: encodedBody);
  }

  Future<http.Response> putRequest(String url, Map<String, dynamic> body,
      {bool checkAccessValidity = true}) async {
    final completeUrl = "${Urls.baseUrl}${Urls.apiVersion}$url";
    logger.i("Checking for PUT API start & end point $completeUrl");
    final headers = await _getHeaders();
    final encodedBody = json.encode(body);

    return httClient!.put(
      Uri.parse(completeUrl),
      headers: headers,
      body: encodedBody,
    );
  }

  Future<Map<String, String>> _getHeaders() async {
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    return headers;
  }

  Future<bool> checkInternet() async {
    final connectivityResult = await (Connectivity().checkConnectivity());

    if (connectivityResult == ConnectivityResult.none) {
      return false;
    } else {
      return true;
    }
  }
}
