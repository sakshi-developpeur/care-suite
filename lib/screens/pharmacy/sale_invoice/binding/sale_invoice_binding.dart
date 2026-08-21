import 'package:get/get.dart';
import 'package:hms/screens/pharmacy/sale_invoice/controller/sale_invoice_controller.dart';

class SaleInvoiceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SaleInvoiceController>(
      () => SaleInvoiceController(),
    );
  }
}
