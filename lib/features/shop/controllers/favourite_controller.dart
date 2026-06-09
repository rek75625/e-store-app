import 'dart:convert';

import 'package:e_store_app/data/repositories/products_repos/product_repo.dart';
import 'package:e_store_app/features/shop/models/product_model.dart';
import 'package:e_store_app/utils/local_storage/storage_utility.dart';
import 'package:e_store_app/utils/logging/logger.dart';
import 'package:get/get.dart';

class FavouriteController extends GetxController {
  static FavouriteController get instance => Get.find();

  final favourite = <String, bool>{}.obs;

  @override
  void onInit() {
    initFavourite();
    super.onInit();
  }

  Future<void> initFavourite() async {
    final json = ELocalStorage.instance().readData("favorites");
    if (json != null) {
      final storedFavorite = jsonDecode(json) as Map<String, dynamic>;
      favourite.assignAll(
          storedFavorite.map((key, value) => MapEntry(key, value as bool)));
    }
  }

  bool isFavorite(String productId) {
    return favourite[productId] ?? false;
  }

  void toggleFavortieProduct(String productId) {
    if (!favourite.containsKey(productId)) {
      favourite[productId] = true;
      saveFavoriteStorage();
      LoggerHelper.successSnakebar(
          title: "Product has been added to the wishlist");
    } else {
      ELocalStorage.instance().removeData(productId);
      favourite.remove(productId);
      saveFavoriteStorage();
      favourite.refresh();
      LoggerHelper.successSnakebar(
          title: "Product has been remove from the wishlist");
    }
  }

  saveFavoriteStorage() {
    final encodeFavorite = json.encode(favourite);
    ELocalStorage.instance().saveData("favorites", encodeFavorite);
  }

  Future<List<ProductModel>> favoriteProducts() async {
    return await ProductRepo.instance
        .getFavoriteProducts(favourite.keys.toList());
  }
}
