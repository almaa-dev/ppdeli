import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pickles_and_pies/common/widgets/custom_button.dart';
import 'package:pickles_and_pies/util/dimensions.dart';
import 'package:pickles_and_pies/util/styles.dart';

/// One-time Delivery Address Confirmation popup shown when the customer
/// presses PLACE ORDER for the first time with DELIVERY selected.
///
/// Structure mirrors [ConfirmPaymentMethodDialog]: the secondary action
/// closes the dialog and invokes [onEdit] (open the existing address
/// editor), the primary action closes the dialog and invokes [onConfirm]
/// (record the acknowledgment and continue the submission pipeline).
/// Dismissing the dialog (back / outside tap) does nothing — the order is
/// NEVER submitted implicitly.
///
/// The Arabic literals below are fixed by the product specification. The
/// project ships only `assets/language/en.json`, so they are used directly
/// instead of `.tr` keys.
class ConfirmDeliveryAddressDialog extends StatelessWidget {
  final String addressText;
  final VoidCallback onConfirm;
  final VoidCallback onEdit;
  const ConfirmDeliveryAddressDialog({
    super.key,
    required this.addressText,
    required this.onConfirm,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
      ),
      insetPadding: const EdgeInsets.all(30),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: SizedBox(
        width: 450,
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            _header(context),
            const SizedBox(height: Dimensions.paddingSizeDefault),
            Text(
              'Confirm delivery location',
              style: robotoBold.copyWith(
                fontSize: Dimensions.fontSizeExtraLarge,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Dimensions.paddingSizeSmall),
            Text(
              'delivery_address'.tr,
              style: robotoRegular.copyWith(
                fontSize: Dimensions.fontSizeSmall,
                color: Theme.of(context).disabledColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Dimensions.paddingSizeDefault),
            _addressCard(context),
            const SizedBox(height: Dimensions.paddingSizeLarge),
            _actions(context),
          ]),
        ),
      ),
    );
  }

  /// Location indicator shown instead of a full map preview (the dialog is
  /// intentionally lightweight; the real map lives in the address editor).
  Widget _header(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.location_on_outlined,
        size: 36,
        color: Theme.of(context).primaryColor,
      ),
    );
  }

  /// Card displaying the current saved delivery address.
  Widget _addressCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.4),
        ),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(
          Icons.location_on,
          color: Theme.of(context).primaryColor,
          size: 22,
        ),
        const SizedBox(width: Dimensions.paddingSizeSmall),
        Expanded(
          child: Text(
            addressText.isNotEmpty ? addressText : 'please_setup_your_delivery_address'.tr,
            style: robotoRegular.copyWith(
              fontSize: Dimensions.fontSizeDefault,
            ),
          ),
        ),
      ]),
    );
  }

  Widget _actions(BuildContext context) {
    return Row(children: [
      Expanded(
        child: TextButton(
          onPressed: () {
            Get.back();
            onEdit();
          },
          style: TextButton.styleFrom(
            backgroundColor:
                Theme.of(context).disabledColor.withValues(alpha: 0.2),
            minimumSize: const Size(0, 50),
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
            ),
          ),
          child: Text(
            'Edit delivery location',
            textAlign: TextAlign.center,
            style: robotoBold.copyWith(
              color: Theme.of(context).textTheme.bodyLarge!.color,
            ),
          ),
        ),
      ),
      const SizedBox(width: Dimensions.paddingSizeSmall),
      Expanded(
        child: CustomButton(
          buttonText: 'Yes, this is my correct location',
          height: 50,
          radius: Dimensions.radiusSmall,
          fontSize: Dimensions.fontSizeSmall,
          onPressed: () {
            Get.back();
            onConfirm();
          },
        ),
      ),
    ]);
  }
}
