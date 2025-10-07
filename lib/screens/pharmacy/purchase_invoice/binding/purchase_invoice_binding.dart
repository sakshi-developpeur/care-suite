import 'package:get/get.dart';
import 'package:hms/screens/pharmacy/purchase_invoice/controller/purchase_invoice_controller.dart';

class PurchaseInvoiceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PurchaseInvoiceController>(
      () => PurchaseInvoiceController(),
    );
  }
}
