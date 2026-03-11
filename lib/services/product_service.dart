import 'package:dio/dio.dart';
import 'package:workshop_4/models/product_model.dart';

class ProductService {
  String baseUrl = "https://dummyjson.com/products?limit=10&skip=0";

  Future<ProductModel?> getAll() async {
    try {
      Response response = await Dio().get(baseUrl);

      if (response.statusCode == 200) {
        return ProductModel.fromMap(response.data);
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<ProductModel?> searchProducts(String query) async {
    try {
      Response response = await Dio().get(
        "$baseUrl/search",
        queryParameters: {"q": query},
      );

      if (response.statusCode == 200) {
        return ProductModel.fromMap(response.data);
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }
}
