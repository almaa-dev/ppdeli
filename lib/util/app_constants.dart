import 'package:get/get.dart';
import 'package:pickles_and_pies/common/models/choose_us_model.dart';
import 'package:pickles_and_pies/features/language/domain/models/language_model.dart';
import 'package:pickles_and_pies/util/images.dart';

class AppConstants {
  static const String appName = 'Pickles and Pies';
  static const double appVersion = 3.9; ///Flutter sdk 3.41.8

  static const String fontFamily = 'Roboto';

  /// Controls whether food type labels, badges, icons, and filters are shown in the UI.
  /// The underlying `veg` value and all filtering/API logic remain unaffected.
  static const bool showFoodType = false;

  static const bool payInWevView = false;
  static const int balanceInputLen = 10;
  static const String webHostedUrl = 'https://admin.ppdeli.com';
  static const bool useReactWebsite = false;
  static const bool stopPolylineAnimation = false;
  static const String googleServerClientId = '422412778152-912skipe7jprjcr5tthlquocfh8qddd2.apps.googleusercontent.com';
  static const String pusherBroadcustUrl = '/api/v1/broadcasting/user-auth';

  static const String baseUrl = 'https://admin.ppdeli.com';
  static const String categoryUri = '/api/v1/categories';
  static const String bannerUri = '/api/v1/banners';
  static const String storeItemUri = '/api/v1/items/latest';
  static const String popularItemUri = '/api/v1/items/popular';
  static const String reviewedItemUri = '/api/v1/items/most-reviewed';
  static const String searchItemUri = '/api/v1/items/details/';
  static const String subCategoryUri = '/api/v1/categories/childes/';
  static const String categoryItemUri = '/api/v1/categories/items/';
  static const String categoryStoreUri = '/api/v1/categories/stores/';
  static const String configUri = '/api/v1/config';
  static const String trackUri = '/api/v1/customer/order/track?order_id=';
  static const String messageUri = '/api/v1/customer/message/get';
  static const String forgetPasswordUri = '/api/v1/auth/forgot-password';
  static const String verifyTokenUri = '/api/v1/auth/verify-token';
  static const String resetPasswordUri = '/api/v1/auth/reset-password';
  static const String verifyPhoneUri = '/api/v1/auth/verify-phone';
  static const String checkEmailUri = '/api/v1/auth/check-email';
  static const String verifyEmailUri = '/api/v1/auth/verify-email';
  static const String registerUri = '/api/v1/auth/sign-up';
  static const String loginUri = '/api/v1/auth/login';
  static const String tokenUri = '/api/v1/customer/cm-firebase-token';
  static const String placeOrderUri = '/api/v1/customer/order/place';
  static const String placePrescriptionOrderUri = '/api/v1/customer/order/prescription/place';
  static const String addressListUri = '/api/v1/customer/address/list';
  static const String zoneUri = '/api/v1/config/get-zone-id';
  static const String checkZoneUri = '/api/v1/zone/check';
  static const String removeAddressUri = '/api/v1/customer/address/delete?address_id=';
  static const String addAddressUri = '/api/v1/customer/address/add';
  static const String updateAddressUri = '/api/v1/customer/address/update/';
  static const String setMenuUri = '/api/v1/items/set-menu';
  static const String customerInfoUri = '/api/v1/customer/info';
  static const String couponUri = '/api/v1/coupon/list';
  static const String couponApplyUri = '/api/v1/coupon/apply?code=';
  static const String runningOrderListUri = '/api/v1/customer/order/running-orders';
  static const String historyOrderListUri = '/api/v1/customer/order/list';
  static const String orderCancelUri = '/api/v1/customer/order/cancel';
  static const String codSwitchUri = '/api/v1/customer/order/payment-method';
  static const String walletSwitchUri = '/api/v1/customer/order/wallet-payment';
  static const String orderDetailsUri = '/api/v1/customer/order/details?order_id=';
  static const String wishListGetUri = '/api/v1/customer/wish-list';
  static const String addWishListUri = '/api/v1/customer/wish-list/add?';
  static const String removeWishListUri = '/api/v1/customer/wish-list/remove?';
  static const String notificationUri = '/api/v1/customer/notifications';
  static const String updateProfileUri = '/api/v1/customer/update-profile';
  static const String searchUri = '/api/v1/';
  static const String reviewUri = '/api/v1/items/reviews/submit';
  static const String itemDetailsUri = '/api/v1/items/details/';
  static const String lastLocationUri = '/api/v1/delivery-man/last-location?order_id=';
  static const String deliveryManReviewUri = '/api/v1/delivery-man/reviews/submit';
  static const String storeUri = '/api/v1/stores/get-stores';
  static const String popularStoreUri = '/api/v1/stores/popular';
  static const String latestStoreUri = '/api/v1/stores/latest';
  static const String topOfferStoreUri = '/api/v1/stores/top-offer-near-me';
  static const String storeDetailsUri = '/api/v1/stores/details/';
  static const String basicCampaignUri = '/api/v1/campaigns/basic';
  static const String itemCampaignUri = '/api/v1/campaigns/item';
  static const String basicCampaignDetailsUri = '/api/v1/campaigns/basic-campaign-details?basic_campaign_id=';
  static const String interestUri = '/api/v1/customer/update-interest';
  static const String suggestedItemUri = '/api/v1/customer/suggested-items';
  static const String storeReviewUri = '/api/v1/stores/reviews';
  static const String distanceMatrixUri = '/api/v1/config/distance-api';
  static const String searchLocationUri = '/api/v1/config/place-api-autocomplete';
  static const String placeDetailsUri = '/api/v1/config/place-api-details';
  static const String geocodeUri = '/api/v1/config/geocode-api';
  static const String socialLoginUri = '/api/v1/auth/social-login';
  static const String socialRegisterUri = '/api/v1/auth/social-register';
  static const String updateZoneUri = '/api/v1/customer/update-zone';
  static const String moduleUri = '/api/v1/module';
  static const String parcelCategoryUri = '/api/v1/parcel-category';
  static const String aboutUsUri = '/api/v1/about-us';
  static const String privacyPolicyUri = '/api/v1/privacy-policy';
  static const String termsAndConditionUri = '/api/v1/terms-and-conditions';
  static const String cancellationUri = '/api/v1/cancelation';
  static const String refundUri = '/api/v1/refund-policy';
  static const String shippingPolicyUri = '/api/v1/shipping-policy';
  static const String subscriptionUri = '/api/v1/newsletter/subscribe';
  static const String customerRemoveUri = '/api/v1/customer/remove-account';
    /// New phone-based account deletion endpoint (anonymization, not hard delete).
  /// Registered OUTSIDE the `auth:api` middleware group on the Laravel side,
  /// so the phone itself is the proof of identity.
  /// Body: { "phone": "+962791234567" }
  /// Responses:
  ///   200 → { response_code: "account_deleted_200" / "account_already_deleted_200", message: "..." }
  ///   422 → { response_code: "invalid_phone", ... }
  ///   404 → { response_code: "phone_not_found", ... }
  ///   500 → { response_code: "deletion_failed", ... }
  static const String customerDeleteAccountUri = '/api/v1/customer/delete-account';
  static const String walletTransactionUri = '/api/v1/customer/wallet/transactions';
  static const String loyaltyTransactionUri = '/api/v1/customer/loyalty-point/transactions';
  static const String loyaltyPointTransferUri = '/api/v1/customer/loyalty-point/point-transfer';
  static const String zoneListUri = '/api/v1/zone/list';
  static const String storeRegisterUri = '/api/v1/auth/vendor/register';
  static const String dmRegisterUri = '/api/v1/auth/delivery-man/store';
  static const String refundReasonUri = '/api/v1/customer/order/refund-reasons';
  static const String supportReasonUri = '/api/v1/customer/automated-message';
  static const String refundRequestUri = '/api/v1/customer/order/refund-request';
  static const String directionUri = '/api/v1/config/direction-api';
  static const String vehicleListUri = '/api/v1/vehicles/list';
  static const String taxiCouponUri = '/api/v1/coupon/list/taxi';
  static const String taxiBannerUri = '/api/v1/banners/taxi';
  static const String topRatedVehiclesListUri = '/api/v1/vehicles/top-rated/list';
  static const String bandListUri = '/api/v1/vehicles/brand/list';
  static const String tripPlaceUri = '/api/v1/trip/place';
  static const String runningTripUri = '/api/v1/trip/list';
  static const String vehicleChargeUri = '/api/v1/vehicle/extra_charge';
  static const String vehiclesUri = '/api/v1/get-vehicles';
  static const String storeRecommendedItemUri = '/api/v1/items/recommended';
  static const String orderCancellationUri = '/api/v1/customer/order/cancellation-reasons';
  static const String cartStoreSuggestedItemsUri = '/api/v1/items/suggested';
  static const String landingPageUri = '/api/v1/flutter-landing-page';
  static const String mostTipsUri = '/api/v1/most-tips';
  static const String addFundUri = '/api/v1/customer/wallet/add-fund';
  static const String walletBonusUri = '/api/v1/customer/wallet/bonuses';
  static const String guestLoginUri = '/api/v1/auth/guest/request';
  static const String offlineMethodListUri = '/api/v1/offline_payment_method_list';
  static const String offlinePaymentSaveInfoUri = '/api/v1/customer/order/offline-payment';
  static const String offlinePaymentUpdateInfoUri = '/api/v1/customer/order/offline-payment-update';
  static const String storeBannersUri = '/api/v1/banners/';
  static const String recommendedItemsUri = '/api/v1/items/recommended?filter=';
  static const String visitAgainStoreUri = '/api/v1/customer/visit-again';
  static const String discountedItemsUri = '/api/v1/items/discounted';
  static const String parcelOtherBannerUri = '/api/v1/other-banners';
  static const String whyChooseUri = '/api/v1/other-banners/why-choose';
  static const String videoContentUri = '/api/v1/other-banners/video-content';
  static const String promotionalBannerUri = '/api/v1/other-banners';
  static const String basicMedicineUri = '/api/v1/items/basic';
  static const String commonConditionUri = '/api/v1/common-condition';
  static const String conditionWiseItemUri = '/api/v1/common-condition/items/';
  static const String flashSaleUri = '/api/v1/flash-sales';
  static const String flashSaleProductsUri = '/api/v1/flash-sales/items';
  static const String featuredCategoriesItemsUri = '/api/v1/categories/featured/items';
  static const String recommendedStoreUri = '/api/v1/stores/recommended';
  static const String parcelInstructionUri = '/api/v1/customer/order/parcel-instructions';
  static const String cashBackOfferListUri = '/api/v1/cashback/list';
  static const String getCashBackAmountUri = '/api/v1/cashback/getCashback';
  static const String brandListUri = '/api/v1/brand';
  static const String brandItemUri = '/api/v1/brand/items';
  static const String advertisementListUri = '/api/v1/advertisement/list';
  static const String searchSuggestionsUri = '/api/v1/items/item-or-store-search';
  static const String searchPopularCategoriesUri = '/api/v1/categories/popular';
  static const String firebaseAuthVerify = '/api/v1/auth/firebase-verify-token';
  static const String personalInformationUri = '/api/v1/auth/update-info';
  static const String firebaseResetPassword = '/api/v1/auth/firebase-reset-password';
  static const String getOrderTaxUri = '/api/v1/customer/order/get-Tax';
  static const String getSurgePriceUri = '/api/v1/customer/order/get-surge-price';
  static const String customerParcelReturn = '/api/v1/customer/order/parcel-return';
  static const String getMetaData = '/api/v1/get-metadata';
  static const String paymentFailedDetailsUri = '/api/v1/customer/order/payment-failed';
  static const String appDownloadSectionUri = '/api/v1/app-download-section';

  ///Subscription
  static const String businessPlanUri = '/api/v1/vendor/business_plan';
  static const String businessPlanPaymentUri = '/api/v1/vendor/subscription/payment/api';
  static const String storePackagesUri = '/api/v1/vendor/package-view';

  /// MESSAGING
  static const String conversationListUri = '/api/v1/customer/message/list';
  static const String searchConversationListUri = '/api/v1/customer/message/search-list';
  static const String messageListUri = '/api/v1/customer/message/details';
  static const String sendMessageUri = '/api/v1/customer/message/send';

  /// Cart
  static const String getCartListUri = '/api/v1/customer/cart/list';
  static const String addCartUri = '/api/v1/customer/cart/add';
  static const String updateCartUri = '/api/v1/customer/cart/update';
  static const String removeAllCartUri = '/api/v1/customer/cart/remove';
  static const String removeItemCartUri = '/api/v1/customer/cart/remove-item';

  ///taxi
  static const String getTopRatedCarsUri = '/api/v1/rental/vehicle/top-rated';
  static const String getTaxiBannerUri = '/api/v1/rental/banners';
  static const String getTaxiCouponUri = '/api/v1/rental/coupon/list';
  static const String taxiCouponApplyUri = '/api/v1/rental/coupon/apply';
  static const String getVehicleDetailsUri = '/api/v1/rental/vehicle/get-vehicle-details';
  static const String getVehicleCategoriesUri = '/api/v1/rental/vehicle/category-list';
  static const String getSelectVehiclesUri = '/api/v1/rental/vehicle/search/';
  static const String getSearchVehicleSuggestionUri = '/api/v1/rental/vehicle/search/suggestion';
  static const String addToCarCartUri = '/api/v1/rental/user/cart/add-to-cart';
  static const String updateCarCartUri = '/api/v1/rental/user/cart/update-cart';
  static const String removeCarCartUri = '/api/v1/rental/user/cart/remove-vehicle';
  static const String getCarCartListUri = '/api/v1/rental/user/cart/get-cart';
  static const String tripBookingUri = '/api/v1/rental/user/trip/trip-booking';
  static const String tripUpdateUserDataUri = '/api/v1/rental/user/cart/update-user-data';
  static const String removeAllCarCartUri = '/api/v1/rental/user/cart/remove-cart';
  static const String removeMultipleCarCartUri = '/api/v1/rental/user/cart/remove-multiple-cart';
  static const String tripListUri = '/api/v1/rental/user/trip/get-trip-list';
  static const String tripDetailsUri = '/api/v1/rental/user/trip/get-trip-details';
  static const String tripCancelUri = '/api/v1/rental/user/trip/cancel-trip';
  static const String getProviderDetailsUri = '/api/v1/rental/provider/get-provider-details';
  static const String getProviderVehicleListUri = '/api/v1/rental/vehicle/get-provider-vehicles';
  static const String getProviderVehicleCategoryListUri = '/api/v1/rental/vehicle/category-list';
  static const String tripPaymentUri = '/api/v1/rental/user/trip/payment';
  static const String addTaxiWishListUri = '/api/v1/rental/user/wish-list/add';
  static const String removeTaxiWishListUri = '/api/v1/rental/user/wish-list/remove';
  static const String getTaxiWishListUri = '/api/v1/rental/user/wish-list';
  static const String getTaxiBrandListUri = '/api/v1/rental/vehicle/brand-list';
  static const String getTaxiProviderReviewUri = '/api/v1/rental/provider/get-provider-reviews';
  static const String addTaxiReviewUri = '/api/v1/rental/user/review/add';
  static const String getPopularTaxiSuggestionUri = '/api/v1/rental/vehicle/popular-suggestion/';
  static const String getProviderBannerUri = '/api/v1/rental/banners';
  static const String getTripTaxUri = '/api/v1/rental/user/trip/get-tax';
  static const String getParcelCancellationReasons = '/api/v1/get-parcel-cancellation-reasons';



  /// Ride Share
  static const String getRideShareBannerUri = '/api/v1/rideshare/customer/banner/list';
  static const String getRideShareCategoryUri = '/api/v1/rideshare/customer/vehicle/category';
  static const String getRideShareCouponUri = '/api/v1/rideshare/customer/coupon/list';
  static const String getRideShareCouponApplyUri = '/api/v1/rideshare/customer/coupon/apply';
  static const String estimatedFare = '/api/v1/rideshare/customer/ride/get-estimated-fare';
  static const String tripDetails = '/api/v1/rideshare/customer/ride/details/';
  static const String updateTripStatus = '/api/v1/rideshare/customer/ride/update-status/';
  static const String remainDistance = '/api/v1/rideshare/customer/config/get-routes';
  static const String biddingList = '/api/v1/rideshare/customer/ride/bidding-list/';
  static const String nearestDriverList = '/api/v1/rideshare/customer/drivers-near-me';
  static const String ignoreBidding = '/api/v1/rideshare/customer/ride/ignore-bidding';
  static const String tripAcceptOrReject = '/api/v1/rideshare/customer/ride/trip-action';
  static const String currentRideStatus = '/api/v1/rideshare/customer/ride/ride-resume-status';
  static const String finalFare = '/api/v1/rideshare/customer/ride/final-fare';
  static const String arrivalPickupPoint = '/api/v1/rideshare/customer/ride/arrival-time';
  static const String getRunningRideList = '/api/v1/rideshare/customer/ride/pending-ride-list';
  static const String parcelReceived = '/api/v1/rideshare/customer/ride/received-returning-parcel/';
  static const String rideRequest = '/api/v1/rideshare/customer/ride/create';
  static const String bestOfferList = '/api/v1/rideshare/customer/discount/list?limit=10&offset=';
  static const String tripList = '/api/v1/rideshare/customer/ride/list';
  static const String rideCancellationReasonList = '/api/v1/rideshare/customer/config/cancellation-reason-list';
  static const String getOtherEmergencyNumberList = '/api/v1/rideshare/customer/config/other-emergency-contact-list';
  static const String getSafetyAlertReasonList = '/api/v1/rideshare/customer/config/safety-alert-reason-list';
  static const String getPrecautionList = '/api/v1/rideshare/customer/config/safety-precaution-list';
  static const String storeSafetyAlert = '/api/v1/rideshare/customer/safety-alert/store';
  static const String markAsSolvedSafetyAlert = '/api/v1/rideshare/customer/safety-alert/mark-as-solved/';
  static const String resendSafetyAlert = '/api/v1/rideshare/customer/safety-alert/resend/';
  static const String undoSafetyAlert = '/api/v1/rideshare/customer/safety-alert/undo/';
  static const String customerAlertDetails = '/api/v1/rideshare/customer/safety-alert/show/';
  static const String submitReview = '/api/v1/rideshare/customer/review/store';
  static const String paymentUri = '/api/v1/rideshare/customer/ride/payment';
  static const String getPaymentMethods = '/api/v1/rideshare/customer/config/get-payment-methods';
  static const String getZoneIdUri = '/api/v1/rideshare/customer/config/get-zone-id';
  static const String getRunningRideListUri = '/api/v1/rideshare/customer/ride/list-running';
  static const String getHistoryRideListUri = '/api/v1/rideshare/customer/ride/list-history';
  static const String digitalPayment = '/api/v1/rideshare/customer/ride/digital-payment';
  static const String bannerCountUpdate = '/api/v1/rideshare/customer/banner/update-redirection-count';
  static const String updateLiveLocation = '/api/v1/rideshare/user/store-live-location';

  /// service module
  static const String getServiceBannerUri = '/api/v1/service/customer/banner?limit=50&offset=1';
  static const String getServiceCategoryUri = '/api/v1/service/customer/category?limit=20&offset=1';
  static const String getServicePopularServicesUri = '/api/v1/service/customer/service/popular';
  static const String getServiceRecommendedServicesUri = '/api/v1/service/customer/service/recommended';
  static const String getServiceTrendingServicesUri = '/api/v1/service/customer/service/trending';
  static const String getServiceSpecialOfferServicesUri = '/api/v1/service/customer/service/offers';
  static const String getServiceFeatheredCategoryServicesUri = '/api/v1/service/customer/featured-categories';
  static const String getServiceAllServicesUri = '/api/v1/service/customer/service';
  static const String getServiceProviderListUri = '/api/v1/service/customer/provider/list';
  static const String getServiceDetailsUri = '/api/v1/service/customer/service/detail';
  static const String serviceAddToCart = '/api/v1/service/customer/cart/add';
  static const String getCartList = '/api/v1/service/customer/cart/list?limit=100&offset=1';
  static const String removeCartItem = '/api/v1/service/customer/cart/remove/';
  static const String removeAllCartItem = '/api/v1/service/customer/cart/data/empty';
  static const String updateCartProvider = '/api/v1/service/customer/cart/update/provider';
  static const String updateCartQuantity = '/api/v1/service/customer/cart/update-quantity/';
  static const String getProviderBasedOnSubcategory = '/api/v1/service/customer/provider/list-by-sub-category';
  static const String rebookApi = '/api/v1/service/customer/rebook/cart-add';
  static const String getPostDetails = '/api/v1/service/customer/post/details';
  static const String offlinePaymentDataStore = '/api/v1/service/customer/booking/store-offline-payment-data';
  static const String switchPaymentMethod = '/api/v1/service/customer/booking/switch-payment-method';
  static const String placeRequest = '/api/v1/service/customer/booking/request/send';
  static const String checkExistingUser = '/api/v1/service/customer/check-existing-customer';
  static const String serviceCouponUri = '/api/v1/service/customer/coupon?limit=100&offset=1';
  static const String serviceApplyCouponUri = '/api/v1/service/customer/coupon/apply';
  static const String serviceRemoveCouponUri = '/api/v1/service/customer/coupon/remove';
  static const String searchServiceUri = '/api/v1/service/customer/service/search';
  static const String searchServiceProviderUri = '/api/v1/service/customer/provider/list';
  static const String searchSuggestion = '/api/v1/service/customer/service/search-suggestion';
  static const String serviceItemsBasedOnCampaignId = '/api/v1/service/customer/campaign/data/items?campaign_id=';
  static const String serviceSubcategoryUri = '/api/v1/service/customer/category/childes?limit=20&offset=1&id=';
  static const String recommendedSearchUri = '/api/v1/service/customer/service/search/recommended';
  static const String serviceBasedOnSubcategory = '/api/v1/service/customer/service/sub-category/';
  static const String createCustomizedPost = '/api/v1/service/customer/post';
  static const String getMyPostList = '/api/v1/service/customer/post';
  static const String getProviderDetails = '/api/v1/service/customer/provider/details';
  static const String getServiceAdvertisementListUri = '/api/v1/service/customer/advertisements/ads-list';
  static const String bookingDetails = '/api/v1/service/customer/booking';
  static const String digitalPaymentResponse = '/api/v1/digital-payment-booking-response';
  static const String subBookingDetails = '/api/v1/service/customer/booking/single';
  static const String trackBooking = '/api/v1/service/customer/booking/track';
  static const String bookingCancel = '/api/v1/service/customer/booking/status-update';
  static const String subBookingCancel = '/api/v1/service/customer/booking/single-repeat-cancel';
  static const String bookingList = '/api/v1/service/customer/booking';
  // static const String rebookAvailabilityApi = '/api/v1/service/customer/rebooking-information?limit=100&offset=1';
  static const String rebookAvailabilityApi = '/api/v1/service/customer/provider/rebooking-information?limit=100&offset=1';
  static const String singleRepeatBookingInvoiceUrl = '/admin/service/booking/customer-fullbooking-single-invoice/';
  static const String regularBookingInvoiceUrl = '/admin/service/booking/customer-invoice/';
  static const String repeatBookingInvoiceUrl = '/admin/service/booking/customer-fullbooking-invoice/';
  static const String getFavoriteServiceList = '/api/v1/service/customer/service/favorite/service-list';
  static const String removeFavoriteService = "/api/v1/service/customer/service/favorite/service-delete";
  static const String updateFavoriteServiceStatus = "/api/v1/service/customer/service/favorite/service";
  static const String getFavoriteProviderList = '/api/v1/service/customer/provider/favorite/provider-list';
  static const String removeFavoriteProvider = "/api/v1/service/customer/provider/favorite/provider-destroy";
  static const String updateFavoriteProviderStatus = "/api/v1/service/customer/provider/favorite/provider";
  static const String getServiceReviewList = '/api/v1/service/customer/service/review';
  static const String recentlyViewedServiceUri = '/api/v1/customer/service/recently-viewed';
  static const String serviceReview = '/api/v1/service/customer/review/submit';
  static const String bookingReviewList = '/api/v1/service/customer/review';
  static const String itemsBasedOnCampaignId = '/api/v1/service/customer/campaign/data/items?campaign_id=';
  static const String getInterestedProviderList = '/api/v1/service/customer/post/bid';
  static const String updatePostStatus = '/api/v1/service/customer/post/bid/update-status';
  static const String getServiceZoneId = '/api/v1/service/customer/get-zone-id';
  static const String dashboardOrderUri = '/api/v1/customer/order/all-running-orders';
  static const String getServiceZoneIdUri = '/api/v1/service/customer/config/get-zone-id';
  static const String serviceCampaignUri = '/api/v1/service/customer/campaign';
  static const String getSuggestedServiceList = '/api/v1/service/customer/service/request/list';
  static const String submitNewServiceRequest = '/api/v1/service/customer/service/request/make';
  static const String savedFilesUri = '/api/v1/customer/saved-files';
  static const String deleteSavedFilesUri = '/api/v1/customer/saved-files/delete-all';
  static const String storeSavedFilesUri = '/api/v1/customer/saved-files/store';

  ///Reels
  static const String reelListUri = '/api/v1/customer/reels/list';
  static const String reelDetailsUri = '/api/v1/customer/reels/details';
  static const String reelStatsUri = '/api/v1/customer/reels/stats';
  static const String reelLikeUri = '/api/v1/customer/reels/like';
  static const String reelVisitUri = '/api/v1/customer/reels/visit';


  /// Shared Key
  static const String theme = 'picklespies_theme';
  static const String token = 'picklespies_token';
  static const String countryCode = 'picklespies_country_code';
  static const String languageCode = 'picklespies_language_code';
  static const String cacheCountryCode = 'cache_country_code';
  static const String cacheLanguageCode = 'cache_language_code';
  static const String cartList = 'picklespies_cart_list';
  static const String userPassword = 'picklespies_user_password';
  static const String userAddress = 'picklespies_user_address';
  static const String userNumber = 'picklespies_user_number';
  static const String userCountryCode = 'picklespies_user_country_code';
  static const String otpUserNumber = 'picklespies_otp_user_number';
  static const String otpUserCountryCode = 'picklespies_otp_user_country_code';
  static const String notification = 'picklespies_notification';
  static const String notificationIdList = 'notification_id_list';
  static const String searchHistory = 'picklespies_search_history';
  static const String intro = 'picklespies_intro';
  static const String notificationCount = 'picklespies_notification_count';
  static const String dmTipIndex = 'picklespies_dm_tip_index';
  static const String earnPoint = 'picklespies_earn_point';
  static const String acceptCookies = 'picklespies_accept_cookies';
  static const String suggestedLocation = 'picklespies_suggested_location';
  static const String walletAccessToken = 'picklespies_wallet_access_token';
  static const String guestId = 'picklespies_guest_id';
  static const String guestNumber = 'picklespies_guest_number';
  static const String referBottomSheet = 'picklespies_reffer_bottomsheet_show';
  static const String paymentIncompleteBottomSheet = 'picklespies_payment_incomplete_bottomsheet';
  static const String dmRegisterSuccess = 'picklespies_dm_registration_success';
  static const String isRestaurantRegister = 'picklespies_store_registration';
  static const String suggestLogin = 'picklespies_login_suggestion';

  // Keys added for account deletion cleanup
  static const String favouriteList = 'picklespies_favourite_list';
  static const String walletBalance = 'picklespies_wallet_balance';
  static const String loyaltyPoint = 'picklespies_loyalty_point';
  static const String userInfo = 'picklespies_user_info';
  static const String dmVehicleId = 'picklespies_dm_vehicle_id';
  static const String dmZoneId = 'picklespies_dm_zone_id';

  ///taxi
  static const String taxiSearchHistory = 'picklespies_taxi_search_history';
  static const String taxiSearchAddressHistory = 'picklespies_taxi_search_address_history';

  static const String prescriptionMediaLibrary = 'prescription_media_library';

  static const String topic = 'all_zone_customer';
  static const String zoneId = 'zoneId';
  static const String operationAreaId = 'operationAreaId';
  static const String moduleId = 'moduleId';
  static const String cacheModuleId = 'cacheModuleId';
  static const String localizationKey = 'X-localization';
  static const String latitude = 'latitude';
  static const String longitude = 'longitude';
  static const String cookiesManagement = 'cookies_management';

  ///Ride Share
  static const String rideSearchAddressHistory = 'picklespies_ride_search_address_history';
  static const String paymentType = 'paymentType';
  static const String paymentMethod = 'payment_method';

  ///service
  static const String lastIncompleteOfflineBookingId = 'last_incomplete_offline_booking_id';

  /// Persisted preference for the user's last payment method selection.
  /// Only the *method identifier* (COD / Wallet / Digital gateway / Offline bank)
  /// is stored — never card numbers, CVV, expiry, or any sensitive credential.
  /// The identity-suffixed variant prevents cross-user leakage on shared devices.
  static const String lastPaymentPrefBaseKey = 'picklespies_last_payment_method';

  ///Persisted local history for the house/street/floor TypeAhead fields.
  ///These are keyed locally on the device to power the address-field autocomplete.
  static const String houseHistoryList = 'picklespies_house_history_list';
  static const String streetHistoryList = 'picklespies_street_history_list';
  static const String floorHistoryList = 'picklespies_floor_history_list';

  ///Persisted "last used" apartment number (street_number) value.
  ///The value is automatically pre-filled into every address form's
  ///Apartment Number field on first open, and the user is free to
  ///edit it at any time. The new value replaces this stored one as
  ///soon as the field loses focus or the form is saved/submitted.
  static const String apartmentNumberLastUsed = 'picklespies_apartment_number_last_used';

  ///Base key for the one-time Delivery Address Confirmation flag.
  ///The final key is identity-suffixed (user id / guest id) so the popup is
  ///acknowledged once per account on this device, mirroring the
  ///[lastPaymentPrefBaseKey] convention. Stored in SharedPreferences — no
  ///in-memory flag is ever used.
  static const String deliveryAddressConfirmedBaseKey = 'picklespies_delivery_address_confirmed';
  
  ///Refer & Earn work flow list..
  static final dataList = [
    'invite_your_friends_and_business'.tr,
    '${'they_register'.tr} ${AppConstants.appName} ${'with_special_offer'.tr}',
    'you_made_your_earning'.tr,
  ];

  /// Delivery Tips
  static List<String> tips = ['0' ,'3', '5', '10', '15', 'custom'];
  static List<String> deliveryInstructionList = [
    'deliver_to_front_door',
    'deliver_the_reception_desk',
    'avoid_calling_phone',
    'come_with_no_sound',
  ];

  static List<ChooseUsModel> whyChooseUsList = [
    ChooseUsModel(icon: Images.landingTrusted, title: 'trusted_by_customers_and_store_owners'),
    ChooseUsModel(icon: Images.landingStores, title: 'thousands_of_stores'),
    ChooseUsModel(icon: Images.landingExcellent, title: 'excellent_shopping_experience'),
    ChooseUsModel(icon: Images.landingCheckout, title: 'easy_checkout_and_payment_system'),
  ];

  /// order status..
  static const String pending = 'pending';
  static const String accepted = 'accepted';
  static const String processing = 'processing';
  static const String confirmed = 'confirmed';
  static const String handover = 'handover';
  static const String pickedUp = 'picked_up';
  static const String delivered = 'delivered';
  static const String canceled = 'canceled';
  static const String failed = 'failed';
  static const String refunded = 'refunded';
  static const String returned = 'returned';

  /// Rider_module.
  static const String ongoing = 'ongoing';
  static const String completed = 'completed';
  static const String cancelled = 'cancelled';

  ///modules..
  static const String pharmacy = 'pharmacy';
  static const String food = 'food';
  static const String parcel = 'parcel';
  static const String ecommerce = 'ecommerce';
  static const String grocery = 'grocery';
  static const String taxi = 'rental';
  static const String ride = 'ride-share';
  static const String service = 'service';

  ///ride share map zoom
  static const double mapZoom = 20;

  ///
  static const int idleDebounceDuration = 800;

  // ===========================================================================
  // DELIVERY FEE BUSINESS RULE (Pickles & Pies)
  // ===========================================================================
  //
  // There is currently NO backend configuration for a "below-minimum delivery
  // fee" rule. The legacy _calculateDeliveryCharge in checkout_screen.dart
  // only honors:
  //   - store.freeDelivery
  //   - adminFreeDelivery (free_delivery_to_all_store | free_delivery_by_order_amount)
  //   - couponController.freeDelivery
  //   - guest-without-address fallback
  //
  // The Pickles & Pies business rule is:
  //
  //   IF   orderType == delivery
  //   AND  store.freeDelivery == false
  //   AND  orderAmount  <  deliveryFeeMinOrderAmount  ($20)
  //   THEN deliveryFee == deliveryFeeBelowMinimum      ($5)
  //
  // When the order amount reaches or exceeds `deliveryFeeMinOrderAmount`,
  // the regular per-km / minimum / maximum delivery charge calculation wins.
  // This rule must override adminFreeDelivery/couponFreeDelivery so the UI
  // never flickers between Free and the $5 charge while async responses are
  // being applied.
  //
  // If/when a backend configuration becomes available, replace these
  // constants with values coming from ConfigModel.
  static const double deliveryFeeMinOrderAmount = 20.0;
  static const double deliveryFeeBelowMinimum = 5.0;
  
  static List<LanguageModel> languages = [
    LanguageModel(imageUrl: Images.english, languageName: 'English', countryCode: 'US', languageCode: 'en'),
  ];

  static List<String> joinDropdown = [
    'join_us',
    'become_a_seller',
    'become_a_delivery_man',
    'join_as_a_rider',
  ];

  static final List<Map<String, String>> walletTransactionSortingList = [
    {
      'title' : 'all_transactions',
      'value' : 'all'
    },
    {
      'title' : 'order_transactions',
      'value' : 'order'
    },
    {
      'title' : 'converted_from_loyalty_point',
      'value' : 'loyalty_point'
    },
    {
      'title' : 'added_via_payment_method',
      'value' : 'add_fund'
    },
    {
      'title' : 'earned_by_referral',
      'value' : 'referrer'
    },
    {
      'title' : 'cash_back_transactions',
      'value' : 'CashBack'
    },
  ];

  //taxi seats..
  static List<String> seats = ['1-4', '5-8', '9-13', '14+'];

  ///Rental Type
  static const String hourly = 'hourly';
  static const String distanceWise = 'distance_wise';
  static const String dayWise = 'day_wise';
}
