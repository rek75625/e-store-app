import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_store_app/data/repositories/authentic_repository.dart';
import 'package:e_store_app/features/shop/models/address_model.dart';
import 'package:get/get.dart';

class AddressRepository extends GetxController {
  static AddressRepository get instance => Get.find();

  /// instance of database
  final _db = FirebaseFirestore.instance;
  Future<List<AddressModel>> fetchUserAddresses() async {
    try {
      final userId = AuthenticRepository.instance.authUser!.uid;
      if (userId.isEmpty) throw "Unable to find address";
      final result =
          await _db.collection("users").doc(userId).collection("address").get();
      return result.docs
          .map((snapshot) => AddressModel.fromDocumentSnapshot(snapshot))
          .toList();
    } catch (e) {
      throw "Something went wrong while fetching address";
    }
  }

  /// update selected field
  Future<void> updateSelctedField(String addressId, bool isSelected) async {
    try {
      final userId = AuthenticRepository.instance.authUser!.uid;
      if (userId.isEmpty) throw "Unable to find address";
      await _db
          .collection("users")
          .doc(userId)
          .collection("address")
          .doc(addressId)
          .update({'selectedAddress': isSelected});
    } catch (e) {
      throw "Something went wrong while fetching address";
    }
  }

  /// Store address
  Future<String> addNewAddressesToDatabase(AddressModel addressData) async {
    try {
      final userId = AuthenticRepository.instance.authUser!.uid;
      final currentAddress = await _db
          .collection("users")
          .doc(userId)
          .collection("addresses")
          .add(addressData.toMap());
      return currentAddress.id;
    } catch (e) {
      throw "Something went wrong while fetching address";
    }
  }
}
