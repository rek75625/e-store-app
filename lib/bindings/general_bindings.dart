import 'package:e_store_app/features/persionalization/controllers/address_controller.dart';
import 'package:e_store_app/features/shop/controllers/checkout_controller.dart';
import 'package:e_store_app/features/shop/controllers/variation_controller.dart';
import 'package:e_store_app/utils/helpers/network_manage.dart';
import 'package:get/get.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManage());
    Get.put(VariationController());
    Get.put(AddressController());
    Get.put(CheckOutController());
  }
}
