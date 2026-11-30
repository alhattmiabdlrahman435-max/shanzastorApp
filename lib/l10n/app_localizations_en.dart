// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'SHANZA';

  @override
  String get appTagline => 'SHOP EVERYTHING, ANYWHERE';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get save => 'Save';

  @override
  String get retry => 'Retry';

  @override
  String get skip => 'Skip';

  @override
  String get done => 'Done';

  @override
  String get submit => 'Submit';

  @override
  String get continueText => 'Continue';

  @override
  String get viewAll => 'View All';

  @override
  String get change => 'Change';

  @override
  String get apply => 'Apply';

  @override
  String get search => 'Search';

  @override
  String get loading => 'Loading...';

  @override
  String get and => ' and';

  @override
  String get navHome => 'Home';

  @override
  String get navStore => 'Store';

  @override
  String get navCategories => 'Categories';

  @override
  String get navWishlist => 'Wishlist';

  @override
  String get navOrders => 'Orders';

  @override
  String get navProfile => 'Profile';

  @override
  String get deliverTo => 'Deliver to';

  @override
  String get flashSale => 'Flash Deals';

  @override
  String get flashSaleEndsIn => 'Ends in';

  @override
  String get recommendedForYou => 'Recommended For You';

  @override
  String get newArrivals => 'New Arrivals';

  @override
  String get popularBrands => 'Popular Brands';

  @override
  String get reorder => 'Reorder';

  @override
  String get orderStatusUnderReview => 'Under Review';

  @override
  String get orderStatusConfirmed => 'Confirmed';

  @override
  String get orderStatusProcessing => 'Processing';

  @override
  String get orderStatusOutForDelivery => 'Out for Delivery';

  @override
  String get orderStatusDelivered => 'Delivered';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String get onBoardingTitle1 => 'Choose your product';

  @override
  String get onBoardingTitle2 => 'Select Payment Method';

  @override
  String get onBoardingTitle3 => 'Deliver at your door step';

  @override
  String get onBoardingSubTitle1 =>
      'Welcome to a World of Limitless Choices - Your Perfect Product Awaits!';

  @override
  String get onBoardingSubTitle2 =>
      'For Seamless Transactions, Choose Your Payment Path - Your Convenience, Our Priority!';

  @override
  String get onBoardingSubTitle3 =>
      'From Our Doorstep to Yours - Swift, Secure, and Contactless Delivery!';

  @override
  String get loginTitle => 'Welcome back,';

  @override
  String get loginSubTitle =>
      'Discover Limitless Choices and Unmatched Convenience.';

  @override
  String get signUpTitle => 'Let\'s create your account';

  @override
  String get forgetPasswordTitle => 'Forget password';

  @override
  String get forgetPasswordSubTitle =>
      'Don\'t worry sometimes people can forget too, enter your email and we will send you a password reset link.';

  @override
  String get changeYourPasswordTitle => 'Password Reset Email Sent';

  @override
  String get changeYourPasswordSubTitle =>
      'Your Account Security is Our Priority! We\'ve Sent You a Secure Link to Safely Change Your Password and Keep Your Account Protected.';

  @override
  String get confirmEmailTitle => 'Verify your email address!';

  @override
  String get confirmEmailSubTitle =>
      'Congratulations! Your Account Awaits: Verify Your Email to Start Shopping and Experience a World of Unrivaled Deals and Personalized Offers.';

  @override
  String get yourAccountCreatedTitle => 'Your account successfully created!';

  @override
  String get yourAccountCreatedSubTitle =>
      'Welcome to Your Ultimate Shopping Destination: Your Account is Created, Unleash the Joy of Seamless Online Shopping!';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get fullName => 'Full Name';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get newPassword => 'New Password';

  @override
  String get username => 'Username';

  @override
  String get phoneNo => 'Phone Number';

  @override
  String get address => 'Address';

  @override
  String get rememberMe => 'Remember Me';

  @override
  String get forgetPassword => 'Forget Password?';

  @override
  String get signIn => 'Sign In';

  @override
  String get createAccount => 'Create Account';

  @override
  String get continueAsGuest => 'Continue as Guest';

  @override
  String get logout => 'Logout';

  @override
  String get orSignInWith => 'Or Sign In With';

  @override
  String get orSignUpWith => 'Or sign up with';

  @override
  String get iAgreeTo => 'I agree to ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfUse => 'Terms of use';

  @override
  String get resendEmail => 'Resend Email';

  @override
  String get mustAgreeToTerms =>
      'Please agree to the Privacy Policy and Terms of use';

  @override
  String get guestUser => 'Guest User';

  @override
  String get guestModeWelcome => 'Signed in as Guest';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get guestAccountSubtitle => 'Sign in to manage your account';

  @override
  String get guestActionRequiredTitle => 'Sign In Required';

  @override
  String get guestCartPrompt =>
      'Sign in to add products to your cart and place orders.';

  @override
  String get guestWishlistPrompt =>
      'Sign in to save products to your wishlist.';

  @override
  String get guestOrdersPrompt =>
      'Sign in to view your current and past orders.';

  @override
  String get guestAddressesPrompt =>
      'Sign in to manage your delivery addresses.';

  @override
  String get guestProfilePrompt =>
      'You are browsing as a guest. Sign in to access your profile.';

  @override
  String confirmEmailSentMessage(String email) {
    return 'Confirmation link sent to $email';
  }

  @override
  String pleaseConfirmEmailMessage(String email) {
    return 'Please verify your email: $email';
  }

  @override
  String passwordResetEmailSentMessage(String email) {
    return 'Password reset email sent to $email';
  }

  @override
  String socialSignInUnavailable(String provider) {
    return 'Sign in with $provider is currently unavailable or was cancelled';
  }

  @override
  String get emailRequired => 'Email is required.';

  @override
  String get invalidEmail => 'Invalid email address.';

  @override
  String get passwordRequired => 'Password is required.';

  @override
  String get passwordMinLength =>
      'Password must be at least 6 characters long.';

  @override
  String get passwordUppercase =>
      'Password must contain at least one uppercase letter.';

  @override
  String get passwordNumber => 'Password must contain at least one number.';

  @override
  String get passwordSpecialChar =>
      'Password must contain at least one special character.';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get phoneRequired => 'Phone number is required.';

  @override
  String get invalidPhone =>
      'Invalid phone number format (9 to 15 digits required).';

  @override
  String get firstNameRequired => 'First name is required.';

  @override
  String get lastNameRequired => 'Last name is required.';

  @override
  String get addressRequired => 'Address is required.';

  @override
  String get fieldRequired => 'This field is required.';

  @override
  String get homeAppbarTitle => 'Good day for shopping';

  @override
  String get searchInStore => 'Search in Store';

  @override
  String get popularCategories => 'Popular Categories';

  @override
  String get topRatedProducts => 'Top Rated Products';

  @override
  String get featuredProducts => 'Featured Products';

  @override
  String get noProductsFound => 'No products found';

  @override
  String get searchProductsHint => 'Search products by name or description...';

  @override
  String get noSearchResults => 'No products matched your search';

  @override
  String get storeTitle => 'Store';

  @override
  String get allProducts => 'All Products';

  @override
  String get allBrands => 'All Brands';

  @override
  String get featuredBrands => 'Featured Brands';

  @override
  String get featured => 'Featured Brand';

  @override
  String get youMightLike => 'You Might Like';

  @override
  String productsCount(int count) {
    return '$count Products';
  }

  @override
  String get noCategoriesFound => 'No categories found';

  @override
  String get noBrandsFound => 'No brands found';

  @override
  String get sortBy => 'Sort By';

  @override
  String get sortHighestRated => 'Highest Rated';

  @override
  String get sortPriceLowToHigh => 'Price: Low to High';

  @override
  String get sortPriceHighToLow => 'Price: High to Low';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortName => 'Name';

  @override
  String get productDetails => 'Product Details';

  @override
  String get variation => 'Variation';

  @override
  String get priceLabel => 'Price:';

  @override
  String get stockLabel => 'Stock:';

  @override
  String get statusLabel => 'Status:';

  @override
  String get inStock => 'In Stock';

  @override
  String get lowStock => 'Low Stock';

  @override
  String get outOfStock => 'Out of Stock';

  @override
  String get colors => 'Colors';

  @override
  String get sizes => 'Sizes';

  @override
  String get description => 'Description';

  @override
  String reviewsWithCount(int count) {
    return 'Reviews ($count)';
  }

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get addedToCart => 'Added to cart';

  @override
  String get addedToWishlist => 'Added to wishlist';

  @override
  String get removedFromWishlist => 'Removed from wishlist';

  @override
  String get checkoutNow => 'Buy Now';

  @override
  String get showMore => 'Show More';

  @override
  String get showLess => 'Show Less';

  @override
  String get shareProductMessage => 'Product details copied for sharing';

  @override
  String get noDescriptionAvailable =>
      'No description available for this product.';

  @override
  String get reviewsAndRatings => 'Reviews & Ratings';

  @override
  String get reviewsVerifiedNote =>
      'Ratings and reviews are verified from people who purchased this product.';

  @override
  String ratingsCount(String count) {
    return '$count ratings';
  }

  @override
  String get noReviewsYet => 'No reviews for this product yet';

  @override
  String get addReview => 'Add Review';

  @override
  String get reviewTitleHint => 'Review title (optional)';

  @override
  String get reviewCommentHint => 'Share your experience with this product...';

  @override
  String get reviewSubmitted => 'Your review has been submitted';

  @override
  String get verifiedPurchase => 'Verified Purchase';

  @override
  String get storeReply => 'Store Reply';

  @override
  String get wishlistTitle => 'Wishlist';

  @override
  String get wishlistEmpty => 'Your wishlist is empty';

  @override
  String get wishlistEmptySubtitle =>
      'Add items you like to find them easily later.';

  @override
  String get browseStore => 'Browse Store';

  @override
  String get cartTitle => 'Cart';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get cartEmptySubtitle =>
      'Looks like you haven\'t added any items yet.';

  @override
  String get checkout => 'Checkout';

  @override
  String checkoutWithAmount(String amount) {
    return 'Checkout ($amount)';
  }

  @override
  String get orderReview => 'Order Review';

  @override
  String get promoCodeHint => 'Have a promo code? Enter here';

  @override
  String get promoCodeApplied => 'Promo code applied';

  @override
  String get promoCodeInvalid => 'Please enter a valid promo code';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get shippingFee => 'Shipping Fee';

  @override
  String get discountLabel => 'Discount';

  @override
  String get orderTotal => 'Order Total';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get selectPaymentMethod => 'Select Payment Method';

  @override
  String get shippingAddress => 'Shipping Address';

  @override
  String get noAddressSelected => 'No shipping address selected';

  @override
  String get addAddressToCheckout =>
      'Please add a shipping address to place your order';

  @override
  String get paymentSuccessful => 'Payment Successful!';

  @override
  String get paymentSuccessfulSubtitle =>
      'Thank you for your order! Your items will be shipped soon.';

  @override
  String get cashOnDelivery => 'Cash on Delivery';

  @override
  String get creditCard => 'Credit Card';

  @override
  String get applePay => 'Apple Pay';

  @override
  String get mada => 'Mada';

  @override
  String get paypal => 'PayPal';

  @override
  String get kuraimi => 'Kuraimi Bank (Kuraimi Jawal)';

  @override
  String get oneCash => 'OneCash Wallet';

  @override
  String get mfloos => 'mFloos Wallet';

  @override
  String get floosak => 'Floosak Wallet';

  @override
  String get jaib => 'Jaib Wallet';

  @override
  String get jawali => 'Jawali Wallet';

  @override
  String get exchangeTransfer => 'Money Transfer (Al-Najm, Al-Emtiaz)';

  @override
  String get paymentReference => 'Transfer Reference / Transaction ID';

  @override
  String get paymentReferenceHint =>
      'Enter transfer or transaction number to confirm payment';

  @override
  String get kuraimiAccountInfo => 'Kuraimi Account: 12345678 (SHANZA)';

  @override
  String get oneCashAccountInfo => 'OneCash No: 733271647 (SHANZA)';

  @override
  String get mfloosAccountInfo => 'mFloos No: 733271647 (SHANZA)';

  @override
  String get exchangeTransferInfo =>
      'Send transfer to: SHANZA Management - Tel: 733271647 (Al-Najm or Al-Emtiaz)';

  @override
  String get ordersTitle => 'My Orders';

  @override
  String get ordersEmpty => 'No orders yet';

  @override
  String get ordersEmptySubtitle =>
      'Once you place an order, its details will appear here.';

  @override
  String get orderNumberLabel => 'Order';

  @override
  String get copyOrderNumber => 'Copy order number';

  @override
  String get orderNumberCopied => 'Order number copied successfully';

  @override
  String get shippingDateLabel => 'Order Date';

  @override
  String orderItemsCount(int count) {
    return '$count items';
  }

  @override
  String get cancelOrder => 'Cancel Order';

  @override
  String get orderCancelled => 'Order cancelled successfully';

  @override
  String get statusPending => 'Under Review';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusProcessing => 'Processing';

  @override
  String get statusShipped => 'Out for Delivery';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusRefunded => 'Refunded';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountSettings => 'Account Settings';

  @override
  String get appSettings => 'App Settings';

  @override
  String get myAddresses => 'My Addresses';

  @override
  String get myAddressesSubtitle => 'Set shopping delivery address';

  @override
  String get myCart => 'My Cart';

  @override
  String get myCartSubtitle => 'Add, remove products and move to checkout';

  @override
  String get myOrders => 'My Orders';

  @override
  String get myOrdersSubtitle => 'In-progress and completed orders';

  @override
  String get bankAccount => 'Bank Account';

  @override
  String get bankAccountSubtitle =>
      'Withdraw balance to registered bank account';

  @override
  String get myCoupons => 'My Coupons';

  @override
  String get myCouponsSubtitle => 'List of all discounted coupons';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle => 'Set any kind of notifications message';

  @override
  String get accountPrivacy => 'Account Privacy';

  @override
  String get accountPrivacySubtitle =>
      'Manage data usage and connected accounts';

  @override
  String get uploadData => 'Upload Data';

  @override
  String get uploadDataSubtitle => 'Sync your data with the server';

  @override
  String get geolocation => 'Geolocation';

  @override
  String get geolocationSubtitle => 'Set recommendation based on location';

  @override
  String get safeMode => 'Safe Mode';

  @override
  String get safeModeSubtitle => 'Search result is safe for all ages';

  @override
  String get hdImageQuality => 'HD Image Quality';

  @override
  String get hdImageQualitySubtitle => 'Set image quality to high quality';

  @override
  String get comingSoonMessage => 'This feature will be available soon';

  @override
  String get profileTitle => 'Profile';

  @override
  String get changeProfilePicture => 'Change Profile Picture';

  @override
  String get profileInformation => 'Profile Information';

  @override
  String get personalInformation => 'Personal Information';

  @override
  String get userId => 'User ID';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get editName => 'Edit Name';

  @override
  String get editPhone => 'Edit Phone';

  @override
  String get profileUpdatedSuccess => 'Profile updated successfully';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountConfirm =>
      'Are you sure you want to delete your account?';

  @override
  String get notProvided => 'Not set';

  @override
  String get addressesTitle => 'Addresses';

  @override
  String get addNewAddressTitle => 'Add New Address';

  @override
  String get addressesEmpty => 'No saved addresses';

  @override
  String get addressesEmptySubtitle =>
      'Add a delivery address for faster checkout.';

  @override
  String get street => 'Street / Neighborhood';

  @override
  String get postalCode => 'Postal Code (Optional)';

  @override
  String get city => 'City';

  @override
  String get state => 'District / Governorate';

  @override
  String get country => 'Country';

  @override
  String get governorate => 'Governorate';

  @override
  String get selectGovernorate => 'Select Governorate';

  @override
  String get district => 'District / Area';

  @override
  String get nearestLandmark => 'Nearest Landmark';

  @override
  String get nearestLandmarkHint => 'e.g., Near school, behind supermarket...';

  @override
  String get pinLocationOnMap => 'Pin Current Location (GPS)';

  @override
  String get locationPinnedSuccess => 'Location captured accurately';

  @override
  String get locationPermissionDenied => 'Please enable location permission';

  @override
  String get alternatePhone => 'Alternate or WhatsApp Phone';

  @override
  String get setAsDefaultAddress => 'Set as default address';

  @override
  String get addressAddedSuccess => 'Address added successfully';

  @override
  String get addressDeletedSuccess => 'Address deleted';

  @override
  String get notificationsEmpty => 'No notifications yet';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get currencySymbol => 'YER';

  @override
  String get orderViaWhatsApp => 'Order via WhatsApp';

  @override
  String get shareViaWhatsApp => 'Share via WhatsApp';

  @override
  String get whatsAppSupport => 'Customer Support (WhatsApp)';

  @override
  String get whatsAppOrderHeader =>
      'Hello SHANZA, I would like to order this item:';

  @override
  String get guestCartNotice => 'Browsing as guest - you can shop freely';

  @override
  String get colorLabel => 'Color';

  @override
  String get sizeLabel => 'Size';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get cancelOrderConfirmTitle => 'Cancel Order';

  @override
  String get cancelOrderConfirmMessage =>
      'Are you sure you want to cancel this order? This action cannot be undone.';

  @override
  String get deleteAddressConfirmTitle => 'Delete Address';

  @override
  String get deleteAddressConfirmMessage =>
      'Are you sure you want to permanently remove this address?';

  @override
  String get logoutConfirmTitle => 'Log Out';

  @override
  String get logoutConfirmMessage =>
      'Are you sure you want to log out of your account?';

  @override
  String get deleteAccountWarning =>
      'Your account and associated data will be permanently deleted once confirmed.';

  @override
  String get orderDetailsTitle => 'Order Details';

  @override
  String get itemsLabel => 'Items';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceSubtitle => 'Choose light, dark, or system theme';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light mode';

  @override
  String get themeDark => 'Dark mode';

  @override
  String get backButtonTooltip => 'Back';

  @override
  String get closeButtonTooltip => 'Close';

  @override
  String get clearSearchTooltip => 'Clear search';

  @override
  String get togglePasswordTooltip => 'Show or hide password';

  @override
  String get addToWishlistTooltip => 'Add to wishlist';

  @override
  String get removeFromWishlistTooltip => 'Remove from wishlist';

  @override
  String get addToCartTooltip => 'Add to cart';

  @override
  String get shareProductTooltip => 'Share product';

  @override
  String get removeFromCartTooltip => 'Remove from cart';

  @override
  String get increaseQuantityTooltip => 'Increase quantity';

  @override
  String get decreaseQuantityTooltip => 'Decrease quantity';

  @override
  String get openCartTooltip => 'Open shopping cart';

  @override
  String get nextPageTooltip => 'Next';

  @override
  String get openNotificationsTooltip => 'Notifications';

  @override
  String get openSettingsTooltip => 'Settings';

  @override
  String get liveChatSupport => 'Live Support Chat';

  @override
  String get liveChatSubtitle => 'Chat directly with SHANZA support team';

  @override
  String get onlineNow => 'Online Now';

  @override
  String get typeMessageHint => 'Type your message here...';

  @override
  String get supportTitle => 'Customer Support';

  @override
  String get chatEmptyTitle => 'Contact Customer Support';

  @override
  String get chatEmptySubtitle =>
      'Welcome! Our support team is ready to help you with any inquiries or order updates.';

  @override
  String get chatLoginPrompt =>
      'Please sign in to start a live chat and save your message history.';

  @override
  String get chatQuickHelpOrder => '📦 Order status inquiry';

  @override
  String get chatQuickHelpShipping => '🚚 Delivery times & rates';

  @override
  String get chatQuickHelpPayment => '💳 Available payment methods';

  @override
  String get chatQuickHelpReturn => '🔄 Returns & exchange policy';

  @override
  String get chatWhatsAppDirect => 'Quick WhatsApp Chat';

  @override
  String get sendButtonTooltip => 'Send message';

  @override
  String get failedToSendMessage => 'Failed to send message, please try again';

  @override
  String get policiesAndTerms => 'Policies & Terms';

  @override
  String get privacyPolicySubtitle =>
      'View data protection and privacy clauses';

  @override
  String get termsAndConditions => 'Terms & Conditions';

  @override
  String get termsAndConditionsSubtitle =>
      'View terms of service and fair use policy';

  @override
  String get aboutApp => 'About App';

  @override
  String get aboutAppSubtitle => 'Version & development team Silicon Apex';

  @override
  String get signInOrCreateAccount => 'Sign In / Create Account';

  @override
  String get aboutAppDescription =>
      'Yemen\'s leading e-commerce platform blending authentic Yemeni heritage with Apple Human Interface Guidelines.';

  @override
  String get developedBy => 'Development Team';

  @override
  String get developerTeamName => 'Silicon Apex';

  @override
  String get versionLabel => 'Version 1.0.0';
}
