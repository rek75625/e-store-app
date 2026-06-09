import 'package:e_store_app/common/styles/shimmer_effect.dart';
import 'package:e_store_app/common/widgets/appbar/custom_appbar.dart';
import 'package:e_store_app/common/widgets/image/image_round.dart';
import 'package:e_store_app/common/widgets/products/product_and_brands/product_card_hori.dart';
import 'package:e_store_app/common/widgets/texts/section_heading.dart';
import 'package:e_store_app/features/shop/controllers/categories_controller.dart';
import 'package:e_store_app/features/shop/models/category_model.dart';
import 'package:e_store_app/features/shop/screens/all_products/all_products.dart';
import 'package:e_store_app/utils/contants/image_strings.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/helpers/cloud_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubCategoryScreen extends StatelessWidget {
  final CategoryModel category;
  const SubCategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final controller = CategoriesController.instance;
    return Scaffold(
      appBar: CustomAppbar(title: Text(category.name), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(SizesLW.defaultSpaces),
          child: Column(
            children: [
              /// Banners
              ImageRoundHome(
                  imageUrl: ImageStrings.promoBan1,
                  applyImageRadius: true,
                  width: double.infinity),
              SizedBox(height: SizesLW.spacesBtwSections),

              /// Sub-Categories
              FutureBuilder(
                  future: controller.getSubCategories(category.id),
                  builder: (context, snapshot) {
                    const loader = ShimmerEffect();
                    final widget = CloudHelper.checkingMultipleRecordState(
                        snapshot: snapshot, loader: loader);
                    if (widget != null) return widget;
                    final subCats = snapshot.data!;
                    return ListView.builder(
                        itemBuilder: (context, index) {
                          final subcat = subCats[index];
                          return FutureBuilder(
                              future: controller.getCategoryProducts(
                                  categoryId: subcat.id),
                              builder: (context, snapshot) {
                                const loader = ShimmerEffect();
                                final widget =
                                    CloudHelper.checkingMultipleRecordState(
                                        snapshot: snapshot, loader: loader);
                                if (widget != null) return widget;
                                return Column(
                                  children: [
                                    SectionHeading(
                                        title: subcat.name,
                                        onPressed: () =>
                                            Get.to(() => AllProducts(
                                                  title: subcat.name,
                                                  futureMethod: controller
                                                      .getCategoryProducts(
                                                          categoryId: subcat.id,
                                                          limit: -1),
                                                ))),
                                    SizedBox(height: SizesLW.spaceBtwItems / 2),
                                    SizedBox(
                                      height: 120,
                                      child: ListView.separated(
                                          shrinkWrap: true,
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (context, index) =>
                                              ProductCardHori(product:  snapshot.requireData.single),
                                          separatorBuilder: (context, index) =>
                                              SizedBox(
                                                  height:
                                                      SizesLW.spaceBtwItems),
                                          itemCount: 4),
                                    )
                                  ],
                                );
                              });
                        },
                        itemCount: subCats.length);
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
