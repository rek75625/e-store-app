class CartItemModel {
  String productId;
  String title;
  double price;
  String? image;
  int quantity;
  String variationId;
  String? brandName;
  Map<String, dynamic>? selectedVariation;
  CartItemModel({
    required this.productId,
    this.title = "",
    this.price = 0.0,
    this.image,
    required this.quantity,
    this.variationId = "",
    this.brandName,
    this.selectedVariation,
  });

  /// Empty Cart
  static CartItemModel empty() => CartItemModel(productId: "", quantity: 0);

  /// Convert Cart item to Json map

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'productId': productId,
      'title': title,
      'price': price,
      'image': image,
      'quantity': quantity,
      'variationId': variationId,
      'brandName': brandName,
      'selectedVariation': selectedVariation,
    };
  }

  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
      productId: map['productId'],
      title: map['title'],
      price: map['price'] as double,
      image: map['image'],
      quantity: map['quantity'],
      variationId: map['variationId'],
      brandName: map['brandName'],
      selectedVariation: map['selectedVariation'] != null
          ? Map<String, String>.from((map['selectedVariation']))
          : null,
    );
  }
}
