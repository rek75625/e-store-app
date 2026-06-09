import 'package:e_store_app/features/shop/controllers/variation_controller.dart';
import 'package:e_store_app/features/shop/models/cart_item_model.dart';
import 'package:e_store_app/features/shop/models/product_model.dart';
import 'package:e_store_app/utils/contants/enums.dart';
import 'package:e_store_app/utils/helpers/e_helper_func.dart';
import 'package:e_store_app/utils/local_storage/storage_utility.dart';
import 'package:e_store_app/utils/logging/logger.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  /// Variables
  RxInt noOfCartItems = 0.obs;
  RxDouble totalCartPrice = 0.0.obs;
  RxInt productQuantityInCart = 0.obs;
  RxList<CartItemModel> cartItemModelList = <CartItemModel>[].obs;
  final variationController = VariationController.instnace;

  CartController() {
    loadCartItem();
  }

  /// Add item in the cart
  void addToCart(ProductModel product) {
    /// Check Quantity
    if (productQuantityInCart.value < 1) {
      EHelperFunc.showSnackBar("Select Quantity");
      return;
    }

    /// Selection of Variation
    if (product.productType == ProductType.variable.toString() &&
        variationController.selectedVariation.value.id.isEmpty) {
      EHelperFunc.showSnackBar("Select Variation");
      return;
    }

    /// Stock Status Verification
    if (product.productType == ProductType.variable.toString()) {
      if (variationController.selectedVariation.value.stock < 1) {
        LoggerHelper.warningSnakebar(
            title: "Selected Variation is out of Stock");
        return;
      }
    } else {
      /// Check Quantity
      if (product.stock < 1) {
        LoggerHelper.warningSnakebar(
            title: "Selected Variation is out of Stock");
        return;
      }
    }

    /// Pass product and quantity values to cart
    final selectedCartItem =
        convertToCartItem(product, productQuantityInCart.value);

    /// check for already added
    int index = cartItemModelList.indexWhere((cartItem) =>
        cartItem.productId == selectedCartItem.productId &&
        cartItem.variationId == selectedCartItem.variationId);

    if (index >= 0) {
      cartItemModelList[index].quantity = selectedCartItem.quantity;
    } else {
      cartItemModelList.add(selectedCartItem);
    }
    updateCart();
    EHelperFunc.showSnackBar("Your Product has been added to the Cart");
  }

  /// Add One Item To Cart
  void addOneItemToCart(CartItemModel item) {
    int index = cartItemModelList.indexWhere((cartItem) =>
        cartItem.productId == item.productId &&
        cartItem.variationId == item.variationId);
    if (index >= 0) {
      cartItemModelList[index].quantity += 1;
    } else {
      cartItemModelList.add(item);
    }
    updateCart();
  }

  /// Remove One Item To Cart
  void removeOneItemToCart(CartItemModel item) {
    int index = cartItemModelList.indexWhere((cartItem) =>
        cartItem.productId == item.productId &&
        cartItem.variationId == item.variationId);
    if (index >= 0) {
      if (cartItemModelList[index].quantity > 1) {
        cartItemModelList[index].quantity -= 1;
      } else {
        cartItemModelList[index].quantity == 1
            ? removeFromCartDialog(index)
            : cartItemModelList.removeAt(index);
      }
      updateCart();
    }
  }

  void removeFromCartDialog(int index) {
    Get.defaultDialog(
      title: "Remove Product",
      middleText: "Are you sure you want to remove this product?",
      onConfirm: () {
        cartItemModelList.removeAt(index);
        updateCart();
        EHelperFunc.showSnackBar("Product successfully removed");
        Get.back();
      },
      onCancel: () => Get.back(),
    );
  }

  /// Converter of ProductModel to CartItemModel
  CartItemModel convertToCartItem(ProductModel productModel, int quantity) {
    if (productModel.productType == ProductType.single.toString()) {
      variationController.resetSelectedAttribute();
    }
    final variation = variationController.selectedVariation.value;
    final isvariation = variation.id.isNotEmpty;
    final price = isvariation
        ? variation.salePrice > 0.0
            ? variation.salePrice
            : variation.price
        : productModel.salePrice > 0.0
            ? productModel.salePrice
            : productModel.price;
    return CartItemModel(
        productId: productModel.id,
        quantity: quantity,
        price: price,
        title: productModel.title,
        variationId: variation.id,
        image: isvariation ? variation.image : productModel.thumbnail,
        brandName: productModel.brand != null ? productModel.brand!.name : "",
        selectedVariation: isvariation ? variation.attributeValues : null);
  }

  /// -- Initialize already added Item's count in the cart
  void updateAlreadyAddedProductCount(ProductModel product) {
    if (product.productType == ProductType.single.toString()) {
      productQuantityInCart.value = getProductQuantityInCart(product.id);
    } else {
      final variationId = variationController.selectedVariation.value.id;
      if (variationId.isNotEmpty) {
        productQuantityInCart.value =
            getVariationQuantityInCart(product.id, variationId);
      } else {
        productQuantityInCart.value = 0;
      }
    }
  }

  void updateCart() {
    updateCartTotals();
    saveCartItems();
    cartItemModelList.refresh();
  }

  void updateCartTotals() {
    double calculatedTotalPrice = 0.0;
    int calculateNoOfItems = 0;
    for (var item in cartItemModelList) {
      calculatedTotalPrice += (item.price) * item.quantity.toDouble();
      calculateNoOfItems += item.quantity;
    }
    totalCartPrice.value = calculatedTotalPrice;
    noOfCartItems.value = calculateNoOfItems;
  }

  void saveCartItems() {
    final cartItemStringSave =
        cartItemModelList.map((item) => item.toMap()).toList();
    ELocalStorage.instance().saveData("cartItem", cartItemStringSave);
  }

  void loadCartItem() {
    final cartItemStringLoad =
        ELocalStorage.instance().readData<List<dynamic>>("cartItem");
    if (cartItemStringLoad != null) {
      cartItemModelList.assignAll(cartItemStringLoad
          .map((e) => CartItemModel.fromMap(e as Map<String, dynamic>)));
      updateCartTotals();
    }
  }

  int getProductQuantityInCart(String productId) {
    final foundItem = cartItemModelList
        .where((item) => item.productId == productId)
        .fold(0, (previousValue, element) => previousValue + element.quantity);
    return foundItem;
  }

  int getVariationQuantityInCart(String productId, String variationId) {
    final foundItem = cartItemModelList.firstWhere(
        (item) =>
            item.productId == productId && item.variationId == variationId,
        orElse: () => CartItemModel.empty());
    return foundItem.quantity;
  }

  void clearCart() {
    productQuantityInCart.value = 0;
    cartItemModelList.clear();
    updateCart();
  }
}
