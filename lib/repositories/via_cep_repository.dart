
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

import '../models/via_cep_model.dart';

class ViaCepRepository {

  var _dio = Dio();


  ViaCepRepository(){
    _dio = Dio();
    _dio.options.headers["X-Parse-Application-Id"] = "yuGeRLCoL7y8KDjTmuYi61MKYkuVSzZkG64tnAhA";
    _dio.options.headers["X-Parse-REST-API-Key"] = "Ud1O4ByNi2FGw898OEaIJNJxdUEO2qeHb2u3RHwE";
    _dio.options.headers["Content-Type"] = "application/json";
    _dio.options.baseUrl = "https://viacep.com.br/ws";
  }

  Future<ViaCepModel> consultarCEP(String cep) async{
    var response = await http.get(Uri.parse("https://viacep.com.br/ws/$cep/json/"));
    if(response.statusCode == 200){
      var json = jsonDecode(response.body);
      return ViaCepModel.fromJson(json);
    }

    return ViaCepModel();

  }






}