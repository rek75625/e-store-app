import 'package:e_store_app/data/repositories/address_repo/address_reposit.dart';
import 'package:e_store_app/features/shop/models/address_model.dart';
import 'package:e_store_app/utils/contants/image_strings.dart';
import 'package:e_store_app/utils/helpers/network_manage.dart';
import 'package:e_store_app/utils/logging/logger.dart';
import 'package:e_store_app/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();

  final name = TextEditingController();
  final phoneNumber = TextEditingController();
  final street = TextEditingController();
  final postalCode = TextEditingController();
  final city = TextEditingController();
  final state = TextEditingController();
  final country = TextEditingController();
  GlobalKey<FormState> addressFormKey = GlobalKey<FormState>();
  RxBool refreshData = true.obs;

  final addressRepo = Get.put(AddressRepository());
  final Rx<AddressModel> selectedAddress = AddressModel.empty().obs;

  Future<List<AddressModel>> allUsersAddresses() async {
    try {
      final addresses = await addressRepo.fetchUserAddresses();
      selectedAddress.value = addresses.firstWhere(
          (element) => element.selectedAddress,
          orElse: () => AddressModel.empty());
      return addresses;
    } catch (e) {
      LoggerHelper.errorSnakebar(
          title: "Address not found", message: e.toString());
      return [];
    }
  }

  /// selected Addresses
  Future selectedAddresses(AddressModel addressModel) async {
    try {
      if (selectedAddress.value.id.isNotEmpty) {
        await addressRepo.updateSelctedField(selectedAddress.value.id, false);
      }
      addressModel.selectedAddress = true;
      selectedAddress.value = addressModel;
      await addressRepo.updateSelctedField(selectedAddress.value.id, true);
    } catch (e) {
      LoggerHelper.errorSnakebar(
          title: "Error found while selection", message: e.toString());
    }
  }

  /// Add new address
  Future addNewAddresses() async {
    try {
      /// Start Loading
      FullScreenLoader.openLoadingDialog(
          "Storing Address...", ImageStrings.animalIcon);

      /// Check Internet Coonectivity
      final isConnected = await NetworkManage.instance.isConnected();
      if (!isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }

      /// Form validation
      if (!addressFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading();
        return;
      }

      /// Save address data
      final addressData = AddressModel(
          id: "",
          name: name.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          street: street.text.trim(),
          city: city.text.trim(),
          state: state.text.trim(),
          postalCode: postalCode.text.trim(),
          country: country.text.trim(),
          selectedAddress: true);

      final id = await addressRepo.addNewAddressesToDatabase(addressData);
      addressData.id = id;
      await selectedAddresses(addressData);

      /// Remove loader
      FullScreenLoader.stopLoading();

      /// show success message
      LoggerHelper.successSnakebar(title: "Congratulation");

      /// Refresh address
      refreshData.toggle();

      /// reset form fields
      resetFormfields();

      /// Redirect
      Navigator.of(Get.context!).pop();
    } catch (e) {
      throw "Something went wrong while fetching address";
    }
  }

  void resetFormfields() {
    name.clear();
    phoneNumber.clear();
    street.clear();
    state.clear();
    city.clear();
    country.clear();
    postalCode.clear();
    addressFormKey.currentState?.reset();
  }
}
