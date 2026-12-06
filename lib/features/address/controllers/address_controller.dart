import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pickles_and_pies/common/models/response_model.dart';
import 'package:pickles_and_pies/features/splash/controllers/splash_controller.dart';
import 'package:pickles_and_pies/features/address/domain/models/address_model.dart';
import 'package:pickles_and_pies/features/address/domain/services/address_service_interface.dart';
import 'package:pickles_and_pies/features/checkout/controllers/checkout_controller.dart';
import 'package:pickles_and_pies/helper/address_helper.dart';

class AddressController extends GetxController implements GetxService {
  final AddressServiceInterface addressServiceInterface;

  AddressController({required this.addressServiceInterface});

  List<AddressModel>? _addressList;
  List<AddressModel>? get addressList => _addressList;

  late List<AddressModel> _allAddressList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<ResponseModel> addAddress(AddressModel addressModel, bool fromCheckout, int? storeZoneId) async {
    _isLoading = true;
    update();
    ResponseModel responseModel = await addressServiceInterface.addAddress(addressModel);
    responseModel = await _processSuccessResponse(responseModel, fromCheckout, storeZoneId);
    _isLoading = false;
    update();
    return responseModel;
  }

  Future<ResponseModel> updateAddress(AddressModel addressModel, int? addressId) async {
    _isLoading = true;
    update();
    ResponseModel responseModel;
    try {
      responseModel = await addressServiceInterface.updateAddress(addressModel, addressId);
      if (responseModel.isSuccess) {
        // Refresh the saved-address list so the edited details appear on
        // the addresses page immediately, then push the edited details to
        // the stores that hold the address currently in use.
        await getAddressList();
        await _syncEditedAddressWithActiveAddress(addressModel);
      }
    } catch (e) {
      responseModel = ResponseModel(false, 'sorry_something_went_wrong'.tr);
      if (kDebugMode) {
        debugPrint('AddressController.updateAddress failed: $e');
      }
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  /// Completes the edit-save flow: when the address that was just edited is
  /// the one currently in use — the persisted default address and/or the
  /// checkout selection — those stores are refreshed with the updated
  /// details so every future order automatically uses the edited address.
  ///
  /// Only the editable form fields are overwritten; the stored objects keep
  /// their zone metadata (`zoneIds`/`zoneData`/`email`) which the edit form
  /// does not own. A persistence failure is logged and never rolls back the
  /// successful server-side update.
  Future<void> _syncEditedAddressWithActiveAddress(AddressModel editedAddress) async {
    try {
      final AddressModel? activeAddress = AddressHelper.getUserAddressFromSharedPref();
      if (activeAddress != null && activeAddress.id != null && activeAddress.id == editedAddress.id) {
        _applyEditedFields(activeAddress, editedAddress);
        await AddressHelper.saveUserAddressInSharedPref(activeAddress);
      }

      final CheckoutController checkoutController = Get.find<CheckoutController>();
      final AddressModel? checkoutAddress = checkoutController.address;
      if (checkoutAddress != null && checkoutAddress.id != null && checkoutAddress.id == editedAddress.id) {
        _applyEditedFields(checkoutAddress, editedAddress);
        await checkoutController.insertAddresses(checkoutAddress, notify: true);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('AddressController sync of edited address failed: $e');
      }
    }
  }

  /// Overwrites the editable address fields of [target] with the values the
  /// customer just saved, keeping everything else (zone metadata, email)
  /// intact. Shared by the persisted-default and checkout-selection updates
  /// so both stores stay consistent.
  void _applyEditedFields(AddressModel target, AddressModel edited) {
    target.addressType = edited.addressType;
    target.contactPersonName = edited.contactPersonName;
    target.contactPersonNumber = edited.contactPersonNumber;
    target.address = edited.address;
    target.latitude = edited.latitude;
    target.longitude = edited.longitude;
    target.streetNumber = edited.streetNumber;
    target.house = edited.house;
    target.floor = edited.floor;
    if (edited.zoneId != null) {
      target.zoneId = edited.zoneId;
    }
  }

  /// Stores [addressModel] in the customer's server-side address list and
  /// refreshes the local list — WITHOUT touching the checkout selection, index
  /// or zone state. Used to keep the confirmed default delivery address
  /// persisted on the server without disturbing the active checkout flow.
  Future<ResponseModel> saveAddressSilently(AddressModel addressModel) async {
    try {
      final ResponseModel responseModel = await addressServiceInterface.addAddress(addressModel);
      if (responseModel.isSuccess) {
        await getAddressList();
      }
      return responseModel;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('AddressController.saveAddressSilently failed: $e');
      }
      return ResponseModel(false, 'sorry_something_went_wrong'.tr);
    }
  }

  Future<void> getAddressList() async {
    List<AddressModel>? addressList = await addressServiceInterface.getAllAddress();
    if (addressList != null) {
      _addressList = [];
      _allAddressList = [];
      _addressList!.addAll(addressList);
      _allAddressList.addAll(addressList);
    }
    update();
  }

  Future<ResponseModel> deleteUserAddressByID(int? id, int index) async {
    _isLoading = true;
    update();
    ResponseModel responseModel = await addressServiceInterface.removeAddressByID(id);
    if(responseModel.isSuccess) {
      _addressList!.removeAt(index);
    }
    _isLoading = false;
    update();
    return responseModel;
  }

  Future<ResponseModel> _processSuccessResponse(ResponseModel responseModel, bool fromCheckout, int? storeZoneId) async {
    if (responseModel.isSuccess) {
      if(fromCheckout && !responseModel.zoneIds!.contains(storeZoneId)) {
        responseModel = ResponseModel(false, (Get.find<SplashController>().configModel!.moduleConfig!.module!.showRestaurantText! ? 'your_selected_location_is_from_different_zone'.tr : 'your_selected_location_is_from_different_zone_store'.tr));
      }else {
        await getAddressList();
        Get.find<CheckoutController>().setAddressIndex(1);
        responseModel = ResponseModel(true, responseModel.message);
      }
    }
    return responseModel;
  }

}