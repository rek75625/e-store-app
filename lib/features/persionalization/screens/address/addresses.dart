import 'package:e_store_app/common/styles/shimmer_effect.dart';
import 'package:e_store_app/common/widgets/appbar/custom_appbar.dart';
import 'package:e_store_app/features/persionalization/controllers/address_controller.dart';
import 'package:e_store_app/features/persionalization/screens/address/add_new_address.dart';
import 'package:e_store_app/features/persionalization/screens/address/widgets/single_address.dart';
import 'package:e_store_app/utils/contants/colors.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/helpers/cloud_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class Addresses extends StatelessWidget {
  const Addresses({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddressController());
    return Scaffold(
      appBar: CustomAppbar(
          showBackArrow: true,
          title: Text("Addresses",
              style: Theme.of(context).textTheme.headlineSmall)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(SizesLW.defaultSpaces),
          child: Obx(
            () => FutureBuilder(
                key: Key(controller.refreshData.value.toString()),
                future: controller.allUsersAddresses(),
                builder: (context, snapshot) {
                  const loader = ShimmerEffect();
                  final widget = CloudHelper.checkingMultipleRecordState(
                      snapshot: snapshot, loader: loader);
                  if (widget != null) return widget;
                  final addresses = snapshot.data!;

                  return ListView.builder(
                      shrinkWrap: true,
                      itemCount: addresses.length,
                      itemBuilder: (context, index) => SingleAddress(
                          addressModel: addresses[index], onTap: () {}));
                }),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: EStoreColors.primary,
        onPressed: () => Get.to(() => AddNewAddress()),
        child: Icon(Iconsax.add, color: EStoreColors.white),
      ),
    );
  }
}
