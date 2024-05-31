import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import 'package:softwent/constants/constants.dart';

class APICalls {
  static const String baseURL = 'http://safewent.com:8000/';
  // static const String baseURL = 'http://192.168.1.16:8000/';
  static const String baseMediaURL =
      'http://safewent.com:8000/api/assets/fetchmedia/';

  final String path;
  final Map<String, dynamic> body;

  late final http.Response? response;
  late final http.StreamedResponse? streamedResponse;

  APICalls({required this.path, required this.body});

 Future<Map<String, dynamic>?> getData({bool withHeader = true}) async {
    try {
      http.Response response;
      if (withHeader) {
        response = await http.get(
          Uri.parse(baseURL + path),
          headers: {
            'Authorization': 'Bearer ${Constants.tokenVal}',
            'Content-Type': 'application/json',
          },
        );
      } else {
        response = await http.get(
          Uri.parse(baseURL + path),
          headers: {'Content-Type': 'application/json'},
        );
      }
      
      return {
        'statusCode': response.statusCode,
        'body': jsonDecode(response.body),
      };
    } catch (e) {
      print(
          '========\nGET REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }


  Future<Map<String, dynamic>?> postData({bool withHeader = true}) async {
    try {
      print(Uri.parse(baseURL + path));
      // print("request body: $body");
      if (withHeader) {
        response = await http.post(
          Uri.parse(baseURL + path),
          body: jsonEncode(body),
          headers: {
            'Authorization': 'Bearer ${Constants.tokenVal}',
            'Content-Type': 'application/json'
          },
        );
      } else {
        print(Uri.parse(baseURL + path));
        response = await http.post(
          Uri.parse(baseURL + path),
          body: body,
          // headers: {
          //   'Content-Type': 'application/json'
          // }
        );
      }
      // print('response body: ${response?.body}');
      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      // print(e);
      print(
          '========\nPOST REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String, dynamic>?> deleteData({bool withHeader = true}) async {
    try {
      print(Uri.parse(baseURL + path));
      print("request body: ${jsonEncode(body)}");
      print("Bearer ${Constants.tokenVal}");
      if (withHeader) {
        response = await http.delete(
          Uri.parse(baseURL + path),
          body: jsonEncode(body),
          headers: {
            'Authorization': 'Bearer ${Constants.tokenVal}',
            'Content-Type': 'application/json'
          },
        );
      } else {
        response = await http.delete(Uri.parse(baseURL + path),
            body: jsonEncode(body),
            headers: {'Content-Type': 'application/json'});
      }

      print('response body: ${response?.statusCode}');
      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      // print(e);
      print(
          '========\nDELETE REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String, dynamic>?> postReqFormData(
      {bool withFiles = true,
      Map<String, String> files = const {'file': 'filepath'}}) async {
    http.MultipartRequest request =
        http.MultipartRequest("POST", Uri.parse(baseURL + path));

    List<String> bodyKeys = body.keys.toList();
    for (int i = 0; i < bodyKeys.length; i++) {
      request.fields[bodyKeys[i]] = body[bodyKeys[i]];
    }

    if (withFiles) {
      if (files.containsKey('file')) {
        files.remove('file');
      }
      List<String> fileFieldNames = files.keys.toList();
      List<String> filePath = files.values.toList();

      for (int i = 0; i < filePath.length; i++) {
        request.files.add(
          await http.MultipartFile.fromPath(fileFieldNames[i], filePath[i]),
        );
      }
    }

    request.headers.addAll({'Authorization': 'Bearer ${Constants.tokenVal}'});

    try {
      await request.send().then((fileUploadResponse) async {
        // streamedResponse = fileUploadResponse;
        response = await http.Response.fromStream(fileUploadResponse);
      });
      // return streamedResponse?.statusCode?? 0;
      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      print(
          '========\nPOST FILE UPLOAD REQUEST ERROR\nURL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
      // return 0;
      return null;
    }
  }

  Future<Map<String, dynamic>?>? putData({bool withHeader = true}) async {
    try {
      if (withHeader) {
        print('before request');
        response = await http.put(Uri.parse(baseURL + path),
            headers: {
              'Authorization': 'Bearer ${Constants.tokenVal}',
              'Content-Type': 'application/json'
            },
            body: jsonEncode(body));
        print('after request');
      } else {
        response = await http.put(Uri.parse(baseURL + path),
            body: jsonEncode(body),
            headers: {'Content-Type': 'application/json'});
      }
      print(response!.body);
      return convert.json.decode((response?.body)!);
    } catch (e) {
      print(
          '========\nPUT REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }
}
