import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/mixins.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:http_parser/http_parser.dart';
import 'apiConfig.dart';

class ApiService {
  static Future<dynamic> get(String path, int successStatusCode,
      {dynamic onSuccess}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    return await apiCall(() async {
      return await http.get(
        url,
        headers: await buildHeaders(),
      );
    }, successStatusCode, onSuccess);
  }

  static Future<dynamic> post(
      String path, int successStatusCode, dynamic payload,
      {dynamic onSuccess, formData = false, file}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    return await apiCall(() async {
      if (formData) {
        return await multipartRequest('POST', url, payload, file);
      } else {
        return await http.post(
          url,
          headers: await buildHeaders(),
          body: payload == null ? {} : jsonEncode(payload),
        );
      }
    }, successStatusCode, onSuccess);
  }

  static Future<dynamic> put(
      String path, int successStatusCode, dynamic payload,
      {dynamic onSuccess, formData = false, file}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    return await apiCall(() async {
      if (formData) {
        return await multipartRequest('PUT', url, payload, file);
      } else {
        return await http.put(
          url,
          headers: await buildHeaders(),
          body: payload == null ? {} : jsonEncode(payload),
        );
      }
    }, successStatusCode, onSuccess);
  }

  static Future<dynamic> delete(String path, int successStatusCode,
      {dynamic onSuccess}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    return await apiCall(() async {
      return await http.delete(
        url,
        headers: await buildHeaders(),
      );
    }, successStatusCode, onSuccess);
  }

  static Future<dynamic> apiCall(
      Function httpRequest, int successStatusCode, dynamic onSuccess) async {
    try {
      final response = await httpRequest();
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == successStatusCode) {
        if (onSuccess != null) {
          return onSuccess();
        } else {
          return responseJson;
        }
      } else {
        print(response.statusCode);
        return convertAndNotifyError(responseJson);
      }
    } catch (e) {
      print(e);
      return Constants.errorMessages['CURFOX-ERROR-DEFAULT']!;
    }
  }

  static Future<Map<String, String>> buildHeaders({formData = false}) async {
    String? token = await CacheService.getJWTToken();
    Map<String, String> headers = {
      'Content-Type': formData ? 'multipart/form-data' : 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      'X-tenant': ApiConfig.tenant,
    };
    return headers;
  }

  static multipartRequest(requestType, url, payload, file) async {
    final request = http.MultipartRequest(requestType, url);
    request.headers.addAll(await buildHeaders(formData: true));
    request.fields.addAll(Map<String, String>.from(payload));
    if (file != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'file',
        file.path,
        contentType: new MediaType("image", p.extension(file.path)),
      ));
    }
    dynamic streamedResponse = await request.send();
    return await http.Response.fromStream(streamedResponse);
  }
}
