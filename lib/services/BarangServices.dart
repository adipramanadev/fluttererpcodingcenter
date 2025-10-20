import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';
import 'package:fluttererp/model/BarangModel.dart';



class Barangservices extends GetxService {
  // Define your service methods and properties here
  final url = 'http://31.57.178.179:3535/api_flutter/barang';

  // Method to fetch all Barang
  Future<List<BarangModel>> getAllBarang() async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      List<BarangModel> barang = body
          .map(
            (dynamic item) => BarangModel.fromJson(item),
          )
          .toList();
      return barang;
    } else {
      throw "Failed to load Barang List";
    }
  }

}