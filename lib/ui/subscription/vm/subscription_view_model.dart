import 'package:base_flutter/base/base_view_model.dart';
import 'package:base_flutter/ui/subscription/navigator/subscription_navigator.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionViewModel extends BaseViewModel<SubscriptionNavigator>{
  final InAppPurchase _iap = InAppPurchase.instance;
  bool isAvailable = false;
  List<ProductDetails> products = [];
  List<PurchaseDetails> purchases = [];
  bool purchasePending = false;
  String? queryProductError;

  final Set<String> _productIds = {'your_product_id_here'};

  IAPViewModel() {
    _initialize();
  }

  Future<void> _initialize() async {
    isAvailable = await _iap.isAvailable();

    if (!isAvailable) {
      notifyListeners();
      return;
    }

    await _getProducts();

    // Listen to purchase updates
    _iap.purchaseStream.listen(_onPurchaseUpdated);
  }

  Future<void> _getProducts() async {
    final response = await _iap.queryProductDetails(_productIds);

    if (response.error != null) {
      queryProductError = response.error!.message;
    }

    if (response.productDetails.isEmpty) {
      queryProductError = 'No products found';
    }

    products = response.productDetails;
    notifyListeners();
  }

  void buyProduct(ProductDetails product) {
    final purchaseParam = PurchaseParam(productDetails: product);
    _iap.buyNonConsumable(purchaseParam: purchaseParam);
    purchasePending = true;
    notifyListeners();
  }

  void _onPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    for (var purchase in purchaseDetailsList) {
      if (purchase.status == PurchaseStatus.purchased) {
        // TODO: Verify purchase here if needed
        _deliverProduct(purchase);
      } else if (purchase.status == PurchaseStatus.error) {
        purchasePending = false;
      } else if (purchase.status == PurchaseStatus.pending) {
        purchasePending = true;
      }

      if (purchase.pendingCompletePurchase) {
        _iap.completePurchase(purchase);
      }
    }

    purchases.addAll(purchaseDetailsList);
    purchasePending = false;
    notifyListeners();
  }

  void _deliverProduct(PurchaseDetails purchase) {
    print('Deliver product: ${purchase.productID}');
    // Unlock features/content
  }
}