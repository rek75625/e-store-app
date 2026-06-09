import 'package:e_store_app/common/widgets/appbar/custom_appbar.dart';
import 'package:e_store_app/features/persionalization/controllers/address_controller.dart';
import 'package:e_store_app/utils/contants/sizeslw.dart';
import 'package:e_store_app/utils/validators/validations.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AddNewAddress extends StatelessWidget {
  const AddNewAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    return Scaffold(
      appBar: CustomAppbar(showBackArrow: true, title: Text("Add New Address")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(SizesLW.defaultSpaces),
          child: Form(
              key: controller.addressFormKey,
              child: Column(
                children: [
                  TextFormField(
                      controller: controller.name,
                      validator: (value) =>
                          EValidators.validateEmptyText("Name", value),
                      decoration: InputDecoration(
                          labelText: "Name", prefixIcon: Icon(Iconsax.user))),
                  SizedBox(height: SizesLW.spaceBtwInputFields),
                  TextFormField(
                      controller: controller.phoneNumber,
                      validator: (value) => EValidators.validatePhoneNo(value),
                      decoration: InputDecoration(
                          labelText: "Phone No,",
                          prefixIcon: Icon(Iconsax.mobile))),
                  SizedBox(height: SizesLW.spaceBtwInputFields),
                  Row(
                    children: [
                      Expanded(
                          child: TextFormField(
                        controller: controller.street,
                        validator: (value) =>
                            EValidators.validateEmptyText("Street", value),
                        decoration: InputDecoration(
                            labelText: "Street",
                            prefixIcon: Icon(Iconsax.building_31)),
                      )),
                      SizedBox(width: SizesLW.spaceBtwInputFields / 2),
                      Expanded(
                          child: TextFormField(
                        controller: controller.postalCode,
                        validator: (value) =>
                            EValidators.validateEmptyText("Postal Code", value),
                        decoration: InputDecoration(
                            labelText: "Postal Code",
                            prefixIcon: Icon(Iconsax.code)),
                      )),
                    ],
                  ),
                  SizedBox(height: SizesLW.spaceBtwInputFields),
                  Row(
                    children: [
                      Expanded(
                          child: TextFormField(
                        controller: controller.city,
                        validator: (value) =>
                            EValidators.validateEmptyText("City", value),
                        decoration: InputDecoration(
                            labelText: "City",
                            prefixIcon: Icon(Iconsax.building)),
                      )),
                      SizedBox(width: SizesLW.spaceBtwInputFields / 2),
                      Expanded(
                          child: TextFormField(
                        controller: controller.state,
                        validator: (value) =>
                            EValidators.validateEmptyText("State", value),
                        decoration: InputDecoration(
                            labelText: "State",
                            prefixIcon: Icon(Iconsax.activity)),
                      )),
                    ],
                  ),
                  SizedBox(height: SizesLW.spaceBtwInputFields),
                  TextFormField(
                      controller: controller.country,
                      validator: (value) =>
                          EValidators.validateEmptyText("Country", value),
                      decoration: InputDecoration(
                          labelText: "Country,",
                          prefixIcon: Icon(Iconsax.global))),
                  SizedBox(height: SizesLW.defaultSpaces),
                  SizedBox(
                      width: double.infinity,
                      child:
                          ElevatedButton(onPressed: () {}, child: Text("Save")))
                ],
              )),
        ),
      ),
    );
  }
}
