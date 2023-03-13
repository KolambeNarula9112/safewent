import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

import 'package:softwent/constants/constants.dart';

class APICalls{

  static const String baseURL = 'http://192.168.1.11:8000/';

  final String path;
  final Map<String, dynamic> body;

  late final http.Response? response;
  late final http.StreamedResponse? streamedResponse;

  APICalls({required this.path, required this.body});

  Future<Map<String, dynamic>?> getData({bool withHeader = true}) async {
    try{
      if (withHeader){
        response = await http.get(
          Uri.parse(baseURL + path),
          headers: {
            'Authorization': 'Bearer ${Constants.token}'
          },
        );
      } else {
        response = await http.get(
          Uri.parse(baseURL + path),
        );
      }
      return convert.json.decode((response?.body)!);
    }catch (e){
      print('========\nGET REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String,dynamic>?> postData({bool withHeader = true}) async {
    try {
      // print("request body: $body");
      if (withHeader){
        response = await http.post(
          Uri.parse(baseURL + path),
          body: body,
          headers: {
            'Authorization': 'Bearer ${Constants.token}'
          },
        );
      }
      else {
        print(Uri.parse(baseURL + path));
        response = await http.post(
          Uri.parse(baseURL + path),
          body: body,
        );
      }
      // print('response body: ${response?.body}');
      return convert.jsonDecode((response?.body)!);
    } catch (e){
      // print(e);
      print('========\nPOST REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String, dynamic>?> uploadFile({required bool withFiles,Map<String,String> files = const {'file' : 'filepath'}}) async {

    http.MultipartRequest request = http.MultipartRequest(
        "POST",
        Uri.parse(baseURL + path)
    );

    List<String> bodyKeys = body.keys.toList();
    for(int i = 0; i < bodyKeys.length; i++){
      request.fields[bodyKeys[i]] = body[bodyKeys[i]];
    }

    if (withFiles){
      if (files.containsKey('file')){
        files.remove('file');
      }
      List<String> fileFieldNames = files.keys.toList();
      List<String> filePath = files.values.toList();

      for (int i = 0 ; i < filePath.length ; i++){
        request.files.add(
          await http.MultipartFile.fromPath(fileFieldNames[i], filePath[i]),
        );
      }
    }

    request.headers.addAll({
      'Authorization': 'Bearer ${Constants.token}'
    });

    try{
      await request.send().then((fileUploadResponse) async {
        // streamedResponse = fileUploadResponse;
        response = await http.Response.fromStream(fileUploadResponse);
      });
      // return streamedResponse?.statusCode?? 0;
      return convert.jsonDecode((response?.body)!);
    }
    catch (e){
      print('========\nPOST FILE UPLOAD REQUEST ERROR\nURL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
      // return 0;
      return null;
    }
  }

  Future<Map<String,dynamic>?>? putData({bool withHeader = true})async {
    try{
      if (withHeader){
        print('before request');
        response = await http.put(
          Uri.parse(baseURL + path),
          headers: {
            'Authorization': 'Bearer ${Constants.token}'
          },
          body: body
        );
        print('after request');

      } else {
        response = await http.put(
          Uri.parse(baseURL + path),
          body: body,
        );
      }
      return convert.json.decode((response?.body)!);
    }catch (e){
      print('========\nPUT REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

}