import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pickles_and_pies/features/profile/controllers/profile_controller.dart';
import 'package:pickles_and_pies/helper/auth_helper.dart';
import 'package:pickles_and_pies/util/app_constants.dart';

/// Persistent one-time flag for the Delivery Address Confirmation popup.
///
/// The flag is written ONLY after the customer explicitly confirms the
/// address (or explicitly saves an address through the editor) — never
/// merely because the popup was opened.
///
/// Storage is local and persistent (`SharedPreferences`), scoped per
/// identity so the popup is acknowledged once per account on this device
/// and never leaks across accounts on a shared device. The key follows the
/// same identity-suffixed convention as the saved payment-method preference.
class DeliveryAddressConfirmationHelper {
  DeliveryAddressConfirmationHelper._();

  /// Returns `true` when the customer has already explicitly confirmed
  /// their delivery address for this identity. Never throws; a storage
  /// failure degrades to `false` (popup shown again) so the confirmation
  /// requirement is never silently skipped.
  static bool isConfirmed() {
    try {
      final SharedPreferences prefs = Get.find<SharedPreferences>();
      return prefs.getBool(_storageKey()) ?? false;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('DeliveryAddressConfirmationHelper isConfirmed failed: $e');
      }
      return false;
    }
  }

  /// Records the acknowledgment persistently. Called only from the popup's
  /// explicit confirm action (or after a successful address edit+save that
  /// immediately resumes the pending order).
  static Future<void> setConfirmed() async {
    try {
      final SharedPreferences prefs = Get.find<SharedPreferences>();
      await prefs.setBool(_storageKey(), true);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('DeliveryAddressConfirmationHelper setConfirmed failed: $e');
      }
    }
  }

  static String _storageKey() =>
      '${AppConstants.deliveryAddressConfirmedBaseKey}_${_identity()}';

  /// Mirrors CheckoutController._paymentPrefIdentity(): logged-in users are
  /// scoped by user id, guests by guest id, otherwise an anonymous bucket.
  static String _identity() {
    try {
      if (AuthHelper.isLoggedIn()) {
        final userInfo = Get.find<ProfileController>().userInfoModel;
        if (userInfo != null && userInfo.id != null) {
          return 'user_${userInfo.id}';
        }
      }
      final String guestId = AuthHelper.getGuestId();
      if (guestId.isNotEmpty) {
        return 'guest_$guestId';
      }
    } catch (_) {
      // Get.find can throw very early in startup; fall through.
    }
    return 'anonymous';
  }
}
