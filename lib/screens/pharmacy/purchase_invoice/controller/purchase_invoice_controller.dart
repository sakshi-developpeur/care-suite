import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/purchase_invoice_model.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:intl/intl.dart';
import '../service/purchase_invoice_service.dart';

class PurchaseInvoiceController extends BaseController {
  final PurchaseInvoiceService _service = PurchaseInvoiceService();

  // Form controllers for purchase details
  final billNoController = TextEditingController();
  final purDateController = TextEditingController();
  final billDateController = TextEditingController();
  final searchController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Form controllers for medicine details
  final medicineNameController = TextEditingController();
  final batchNoController = TextEditingController();
  final expiryDateController = TextEditingController();
  final quantityController = TextEditingController();
  final rateController = TextEditingController();
  final mrpController = TextEditingController();
  final itemDiscountController = TextEditingController();
  final discountAmountController = TextEditingController();
  final balanceController = TextEditingController();
  final medicineFormKey = GlobalKey<FormState>();

  // Observable variables
  final RxList<PurchaseInvoiceData> purchaseInvoiceList = <PurchaseInvoiceData>[].obs;
  final RxList<PurchaseInvoiceData> filteredPurchaseInvoiceList = <PurchaseInvoiceData>[].obs;
  final RxList<MedicineItem> medicineItems = <MedicineItem>[].obs;
  final RxList<SupplierData> supplierList = <SupplierData>[].obs;
  final RxList<TaxData> taxList = <TaxData>[].obs;
  final RxString searchQuery = ''.obs;

  // Dropdown values
  final RxString selectedSupplier = ''.obs;
  final RxInt selectedSupplierId = 0.obs;
  final RxString selectedUnit = ''.obs;
  final RxString selectedTax = ''.obs;
  final RxString selectedPaymentMode = ''.obs;

  // Dropdown options
  final List<String> units = ['Pieces', 'Packet'];
  final List<String> paymentModes = ['Cash', 'Online'];

  // Calculated values
  final RxDouble totalAmount = 0.0.obs;
  final RxDouble cgst = 0.0.obs;
  final RxDouble sgst = 0.0.obs;
  final RxDouble igst = 0.0.obs;
  final RxDouble netAmount = 0.0.obs;
  final RxDouble itemNetAmount = 0.0.obs;
  final RxDouble itemAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPurchaseInvoiceData();
    fetchSupplierData();
    fetchTaxData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
    // Listen to balance changes for automatic calculation
    balanceController.addListener(() => calculateTotalAmounts());
    // Set default values
    quantityController.text = '0';
    rateController.text = '0';
    mrpController.text = '0';
    itemDiscountController.text = '0';
    discountAmountController.text = '0';
    balanceController.clear(); // Clear balance field for manual input
    purDateController.text = _getCurrentDate();
    billDateController.text = _getCurrentDate();
    selectedUnit.value = 'Pieces';
    selectedPaymentMode.value = 'Cash';
  }

  @override
  void onClose() {
    billNoController.dispose();
    purDateController.dispose();
    billDateController.dispose();
    medicineNameController.dispose();
    batchNoController.dispose();
    expiryDateController.dispose();
    quantityController.dispose();
    rateController.dispose();
    mrpController.dispose();
    itemDiscountController.dispose();
    discountAmountController.dispose();
    balanceController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Get current date in yyyy-mm-dd format
  String _getCurrentDate() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }


  // Fetch purchase invoice data from API
  Future<void> fetchPurchaseInvoiceData() async {
    try {
      setLoadingState(true);
      final response = await _service.getPurchaseInvoiceData();

      if (response != null && response.data != null) {
        purchaseInvoiceList.value = response.data!;
        filteredPurchaseInvoiceList.value = response.data!;
      } else {
        purchaseInvoiceList.value = [];
        filteredPurchaseInvoiceList.value = [];
      }
    } catch (e) {
      purchaseInvoiceList.value = [];
      filteredPurchaseInvoiceList.value = [];
      showErrorMessage(message: 'Failed to fetch purchase invoice data');
    } finally {
      setLoadingState(false);
    }
  }

  // Fetch supplier data for dropdown
  Future<void> fetchSupplierData() async {
    try {
      final response = await _service.getSupplierData();
      if (response != null && response.data != null) {
        supplierList.value = response.data!;
      }
    } catch (e) {
      print('Error fetching supplier data: ₹e');
    }
  }

  // Fetch tax data for dropdown
  Future<void> fetchTaxData() async {
    try {
      final response = await _service.getTaxData();
      if (response != null && response.data != null) {
        taxList.value = response.data!;
      }
    } catch (e) {
      print('Error fetching tax data: ₹e');
    }
  }

  // Validation methods
  String? validateBillNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Bill number is required';
    }
    return null;
  }

  String? validateMedicineName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Medicine name is required';
    }
    return null;
  }

  String? validateBatchNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Batch number is required';
    }
    return null;
  }

  String? validateQuantity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Quantity is required';
    }
    if (int.tryParse(value) == null || int.parse(value) <= 0) {
      return 'Please enter a valid quantity';
    }
    return null;
  }

  String? validateRate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Rate is required';
    }
    if (double.tryParse(value) == null || double.parse(value) < 0) {
      return 'Please enter a valid rate';
    }
    return null;
  }

  String? validateMRP(String? value) {
    if (value == null || value.isEmpty) {
      return 'MRP is required';
    }
    if (double.tryParse(value) == null || double.parse(value) < 0) {
      return 'Please enter a valid MRP';
    }
    return null;
  }

  // Calculate item amounts
  void calculateItemAmounts() {
    final quantity = int.tryParse(quantityController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0.0;
    final itemDiscount = double.tryParse(itemDiscountController.text) ?? 0.0;

    // Calculate amount (quantity * rate)
    itemAmount.value = quantity * rate;

    // Calculate net amount (amount - item discount)
    itemNetAmount.value = itemAmount.value - itemDiscount;

    // Update the text fields
    update();
  }

  // Add medicine item to the list
  void addMedicineItem() {
    if (!medicineFormKey.currentState!.validate()) {
      return;
    }

    if (selectedTax.value.isEmpty) {
      showErrorMessage(message: 'Please select a tax percentage');
      return;
    }

    final quantity = int.tryParse(quantityController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0.0;
    final mrp = double.tryParse(mrpController.text) ?? 0.0;
    final itemDiscount = double.tryParse(itemDiscountController.text) ?? 0.0;
    final taxId = int.tryParse(selectedTax.value.split(' ')[0]) ?? 0;

    final medicineItem = MedicineItem(
      medicineName: medicineNameController.text.trim(),
      batchNo: batchNoController.text.trim(),
      expiryDate: expiryDateController.text.trim(),
      quantity: quantity,
      unit: selectedUnit.value,
      rate: rate,
      mrp: mrp,
      itemDiscountAmount: itemDiscount,
      taxId: taxId,
      netAmount: itemNetAmount.value,
      amount: itemAmount.value,
    );

    medicineItems.add(medicineItem);
    _clearMedicineForm();
    calculateTotalAmounts();
  }

  // Remove medicine item from the list
  void removeMedicineItem(int index) {
    medicineItems.removeAt(index);
    calculateTotalAmounts();
  }

  // Calculate total amounts
  void calculateTotalAmounts() {
    // Calculate subtotal from all medicine items (before any discounts)
    final subtotal = medicineItems.fold(0.0, (sum, item) => sum + (item.amount ?? 0.0));
    
    // Calculate total item discounts
    final totalItemDiscounts = medicineItems.fold(0.0, (sum, item) => sum + (item.itemDiscountAmount ?? 0.0));
    
    // Calculate taxable amount (subtotal - item discounts)
    final taxableAmount = subtotal - totalItemDiscounts;
    
    // Get additional discount amount
    final additionalDiscount = double.tryParse(discountAmountController.text) ?? 0.0;
    
    // Calculate amount after additional discount
    final amountAfterDiscount = taxableAmount - additionalDiscount;
    
    // Calculate GST based on individual item tax rates
    double totalCgst = 0.0;
    double totalSgst = 0.0;
    double totalIgst = 0.0;
    
    for (var item in medicineItems) {
      final itemTaxableAmount = (item.amount ?? 0.0) - (item.itemDiscountAmount ?? 0.0);
      final taxData = taxList.firstWhereOrNull((tax) => tax.taxId == item.taxId);
      if (taxData != null && taxData.tax != null) {
        final taxRate = taxData.tax! / 100.0; // Convert percentage to decimal
        final itemTaxAmount = itemTaxableAmount * taxRate;
        
        // For simplicity, assuming CGST and SGST are half of total tax
        // In real implementation, this should be based on supplier location
        totalCgst += itemTaxAmount / 2;
        totalSgst += itemTaxAmount / 2;
        // IGST would be used for interstate transactions
      }
    }
    
    cgst.value = totalCgst;
    sgst.value = totalSgst;
    igst.value = totalIgst;
    
    // Calculate amount after GST
    final amountAfterGst = amountAfterDiscount + totalCgst + totalSgst + totalIgst;
    
    // Get balance amount (user input)
    final balanceAmount = double.tryParse(balanceController.text) ?? 0.0;
    
    // Calculate final payable amount (amount after GST - balance)
    netAmount.value = amountAfterGst - balanceAmount;
    
    // Set total amount (subtotal)
    totalAmount.value = subtotal;

    update();
  }

  // Clear medicine form
  void _clearMedicineForm() {
    medicineNameController.clear();
    batchNoController.clear();
    expiryDateController.clear();
    quantityController.text = '0';
    rateController.text = '0';
    mrpController.text = '0';
    itemDiscountController.text = '0';
    selectedTax.value = '';
    itemNetAmount.value = 0.0;
    itemAmount.value = 0.0;
  }

  // Save purchase invoice data
  Future<void> savePurchaseInvoiceData() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (selectedSupplier.value.isEmpty) {
      showErrorMessage(message: 'Please select a supplier');
      return;
    }

    if (medicineItems.isEmpty) {
      showErrorMessage(message: 'Please add at least one medicine item');
      return;
    }

    try {
      setLoadingState(true);
      
      // Get selected supplier ID
      final selectedSupplierId = getSelectedSupplierId();
      final selectedSupplierData = supplierList.firstWhere(
        (supplier) => supplier.supplierId == selectedSupplierId,
      );

      final purchaseInvoiceData = PurchaseInvoiceData(
        purchaseId: 0, // New purchase invoice
        purchaseDate: purDateController.text.trim(),
        purNo: '', // Auto-generated by backend
        billNo: billNoController.text.trim(),
        billDate: billDateController.text.trim(),
        medcineName: medicineItems.map((item) => item.medicineName).toList(),
        batchNo: medicineItems.map((item) => item.batchNo).toList(),
        expiryDates: medicineItems.map((item) => item.expiryDate).toList(),
        quntity: medicineItems.map((item) => item.quantity).toList(),
        unit: medicineItems.map((item) => item.unit).toList(),
        rate: medicineItems.map((item) => item.rate).toList(),
        mrp: medicineItems.map((item) => item.mrp).toList(),
        amount: medicineItems.map((item) => item.amount).toList(),
        itemDiscAmnt: medicineItems.map((item) => item.itemDiscountAmount).toList(),
        taxId: medicineItems.map((item) => item.taxId).toList(),
        netAmount: medicineItems.map((item) => item.netAmount).toList(),
        supplierId: selectedSupplierData.supplierId,
        supplierName: getSelectedSupplierName(),
        phoneNo: selectedSupplierData.phoneNo,
        discAmnt: double.tryParse(discountAmountController.text) ?? 0.0,
        totalAmount: totalAmount.value,
        payMode: selectedPaymentMode.value,
        cgst: cgst.value,
        sgst: sgst.value,
        igst: igst.value,
        netAmnt: netAmount.value,
        balance: double.tryParse(balanceController.text) ?? 0.0,
      );

      print('Purchase invoice data created: ${purchaseInvoiceData.toJson()}');
      final success = await _service.savePurchaseInvoiceData(purchaseInvoiceData);

      if (success) {
        showSuccessMessage(message: 'Purchase invoice saved successfully');
        _clearAllForms();
        await fetchPurchaseInvoiceData(); // Refresh the list
      } else {
        showErrorMessage(message: 'Failed to save purchase invoice');
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred while saving: ₹e');
    } finally {
      setLoadingState(false);
    }
  }

  // Clear all forms
  void _clearAllForms() {
    billNoController.clear();
    purDateController.text = _getCurrentDate();
    billDateController.text = _getCurrentDate();
    selectedSupplier.value = '';
    selectedSupplierId.value = 0;
    medicineItems.clear();
    discountAmountController.text = '0';
    balanceController.clear(); // Clear balance field for manual input
    totalAmount.value = 0.0;
    cgst.value = 0.0;
    sgst.value = 0.0;
    igst.value = 0.0;
    netAmount.value = 0.0;
    _clearMedicineForm();
  }

  // Search purchase invoice data
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredPurchaseInvoiceList.value = purchaseInvoiceList;
    } else {
      filteredPurchaseInvoiceList.value = purchaseInvoiceList.where((invoice) {
        return (invoice.purNo?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (invoice.billNo?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (invoice.supplierName?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false);
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredPurchaseInvoiceList.value = purchaseInvoiceList;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchPurchaseInvoiceData();
  }

  // Get rate label based on selected unit
  String getRateLabel() {
    switch (selectedUnit.value) {
      case 'Packet':
        return 'Rate per Packet';
      case 'Pieces':
        return 'Rate per Piece';
      default:
        return 'Rate per';
    }
  }

  // Get supplier options for dropdown (ID - Name format)
  List<String> getSupplierOptions() {
    return supplierList.map((supplier) => '${supplier.supplierId} - ${supplier.supplierName}').toList();
  }

  // Get supplier name from selected option
  String getSelectedSupplierName() {
    if (selectedSupplier.value.isEmpty) return '';
    final parts = selectedSupplier.value.split(' - ');
    return parts.length > 1 ? parts[1] : selectedSupplier.value;
  }

  // Get supplier ID from selected option
  int getSelectedSupplierId() {
    if (selectedSupplier.value.isEmpty) return 0;
    final parts = selectedSupplier.value.split(' - ');
    return int.tryParse(parts[0]) ?? 0;
  }

  // Get tax options for dropdown
  List<String> getTaxOptions() {
    return taxList.map((tax) => '${tax.taxId} - ${tax.tax}%').toList();
  }

  // Date picker method
  Future<void> selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: AppColor.surfaceColor,
              surface: AppColor.surfaceColor,
              onSurface: AppColor.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      controller.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }
}
