import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/purchase_return_model.dart';
import 'package:hms/data_model/supplier_model.dart';
import 'package:hms/data_model/tax_model.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:intl/intl.dart';
import '../service/purchase_return_service.dart';

class PurchaseReturnController extends BaseController {
  final PurchaseReturnService _service = PurchaseReturnService();

  // Form controllers
  final billNoController = TextEditingController();
  final purDateController = TextEditingController();
  final billDateController = TextEditingController();
  final returnReasonController = TextEditingController();
  final medicineNameController = TextEditingController();
  final batchNoController = TextEditingController();
  final expiryDateController = TextEditingController();
  final quantityController = TextEditingController();
  final rateController = TextEditingController();
  final mrpController = TextEditingController();
  final itemDiscountController = TextEditingController();
  final discountAmountController = TextEditingController();
  final balanceController = TextEditingController();
  final searchController = TextEditingController();

  // Form keys
  final purchaseDetailsFormKey = GlobalKey<FormState>();
  final medicineDetailsFormKey = GlobalKey<FormState>();
  final amountSummaryFormKey = GlobalKey<FormState>();

  // Dropdown values
  final RxString selectedSupplier = ''.obs;
  final RxInt selectedSupplierId = 0.obs;
  final RxString selectedUnit = 'Pieces'.obs;
  final RxString selectedTax = ''.obs;
  final RxString selectedPaymentMode = 'Cash'.obs;
  final RxString selectedReturnStatus = 'Damaged'.obs;

  // Data lists
  final RxList<PurchaseReturnData> purchaseReturnList = <PurchaseReturnData>[].obs;
  final RxList<PurchaseReturnData> filteredPurchaseReturnList = <PurchaseReturnData>[].obs;
  final RxList<SupplierData> supplierList = <SupplierData>[].obs;
  final RxList<TaxData> taxList = <TaxData>[].obs;
  final RxList<MedicineReturnItem> medicineItems = <MedicineReturnItem>[].obs;

  // Calculated totals
  final RxDouble totalAmount = 0.0.obs;
  final RxDouble cgst = 0.0.obs;
  final RxDouble sgst = 0.0.obs;
  final RxDouble igst = 0.0.obs;
  final RxDouble netAmount = 0.0.obs;

  // Item calculations
  final RxDouble itemAmount = 0.0.obs;
  final RxDouble itemNetAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPurchaseReturnData();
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
    selectedReturnStatus.value = 'Damaged';
  }

  @override
  void onClose() {
    billNoController.dispose();
    purDateController.dispose();
    billDateController.dispose();
    returnReasonController.dispose();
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


  // Fetch purchase return data
  Future<void> fetchPurchaseReturnData() async {
    try {
      setLoadingState(true);
      final response = await _service.getPurchaseReturnData();
      if (response != null) {
        purchaseReturnList.value = response.data;
        filteredPurchaseReturnList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching purchase return data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Fetch supplier data
  Future<void> fetchSupplierData() async {
    try {
      final response = await _service.getSupplierData();
      if (response != null) {
        supplierList.value = response.data ?? [];
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching supplier data: $e');
    }
  }

  // Fetch tax data
  Future<void> fetchTaxData() async {
    try {
      final response = await _service.getTaxData();
      if (response != null) {
        taxList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching tax data: $e');
    }
  }

  // Validation methods
  String? validateBillNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter bill number';
    }
    return null;
  }

  String? validateMedicineName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter medicine name';
    }
    return null;
  }

  String? validateBatchNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter batch number';
    }
    return null;
  }

  String? validateQuantity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter quantity';
    }
    final quantity = int.tryParse(value);
    if (quantity == null || quantity <= 0) {
      return 'Please enter a valid quantity';
    }
    return null;
  }

  String? validateRate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter rate';
    }
    final rate = double.tryParse(value);
    if (rate == null || rate < 0) {
      return 'Please enter a valid rate';
    }
    return null;
  }

  String? validateMRP(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter MRP';
    }
    final mrp = double.tryParse(value);
    if (mrp == null || mrp < 0) {
      return 'Please enter a valid MRP';
    }
    return null;
  }

  String? validateNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    final number = double.tryParse(value);
    if (number == null || number < 0) {
      return 'Please enter a valid $fieldName';
    }
    return null;
  }

  // Get rate per label based on selected unit
  String getRatePerLabel() {
    return selectedUnit.value == 'Pieces' ? 'Rate per Piece' : 'Rate per Packet';
  }

  // Calculate item amounts
  void calculateItemAmounts() {
    final quantity = int.tryParse(quantityController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0.0;
    final itemDiscount = double.tryParse(itemDiscountController.text) ?? 0.0;

    itemAmount.value = quantity * rate;
    itemNetAmount.value = itemAmount.value - itemDiscount;
    update();
  }

  // Add medicine item to list
  void addMedicineItem() {
    if (!medicineDetailsFormKey.currentState!.validate()) {
      return;
    }
    if (selectedUnit.value.isEmpty) {
      showErrorMessage(message: 'Please select a unit');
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
    final taxId = int.tryParse(selectedTax.value.split(' - ')[0]) ?? 0;

    final medicineItem = MedicineReturnItem(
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

  void removeMedicineItem(int index) {
    medicineItems.removeAt(index);
    calculateTotalAmounts();
  }

  // Calculate overall totals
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

  void _clearMedicineForm() {
    medicineNameController.clear();
    batchNoController.clear();
    expiryDateController.clear();
    selectedUnit.value = 'Pieces';
    quantityController.text = '0';
    rateController.text = '0';
    mrpController.text = '0';
    itemDiscountController.text = '0';
    selectedTax.value = '';
    selectedReturnStatus.value = 'Damaged';
    itemNetAmount.value = 0.0;
    itemAmount.value = 0.0;
  }

  // Save Purchase Return
  Future<void> savePurchaseReturn() async {
    if (!purchaseDetailsFormKey.currentState!.validate() || !amountSummaryFormKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields in Purchase Details and Amount Summary.');
      return;
    }
    if (selectedSupplier.value.isEmpty) {
      showErrorMessage(message: 'Please select a supplier.');
      return;
    }
    if (medicineItems.isEmpty) {
      showErrorMessage(message: 'Please add at least one medicine item.');
      return;
    }

    try {
      setLoadingState(true);
      
      // Get selected supplier ID
      final selectedSupplierId = getSelectedSupplierId();
      final selectedSupplierData = supplierList.firstWhere(
        (supplier) => supplier.supplierId == selectedSupplierId,
      );

      final purchaseReturnData = PurchaseReturnData(
        purchaseReturnId: 0, // New purchase return
        purchaseDate: purDateController.text.trim(),
        purNo: '', // Auto-generated by backend
        billNo: billNoController.text.trim(),
        billDate: billDateController.text.trim(),
        medcineName: medicineItems.map((e) => e.medicineName ?? '').toList(),
        batchNo: medicineItems.map((e) => e.batchNo ?? '').toList(),
        expiryDates: medicineItems.map((e) => e.expiryDate ?? '').toList(),
        quntity: medicineItems.map((e) => e.quantity ?? 0).toList(),
        unit: medicineItems.map((e) => e.unit ?? '').toList(),
        rate: medicineItems.map((e) => e.rate ?? 0.0).toList(),
        mrp: medicineItems.map((e) => e.mrp ?? 0.0).toList(),
        amount: medicineItems.map((e) => e.amount ?? 0.0).toList(),
        itemDiscAmnt: medicineItems.map((e) => e.itemDiscountAmount ?? 0.0).toList(),
        taxId: medicineItems.map((e) => e.taxId ?? 0).toList(),
        netAmount: medicineItems.map((e) => e.netAmount ?? 0.0).toList(),
        supplierId: selectedSupplierData.supplierId,
        supplierName: getSelectedSupplierName(),
        phoneNo: selectedSupplierData.phoneNo,
        discAmnt: double.tryParse(discountAmountController.text) ?? 0.0,
        totalAmount: totalAmount.value,
        payMode: selectedPaymentMode.value,
        cgst: cgst.value,
        igst: igst.value,
        sgst: sgst.value,
        netAmnt: netAmount.value,
        balance: double.tryParse(balanceController.text) ?? 0.0,
      );

      print('Purchase return data created: ${purchaseReturnData.toJson()}');
      final success = await _service.savePurchaseReturnData(purchaseReturnData);

      if (success) {
        showSuccessMessage(message: 'Purchase Return saved successfully');
        _clearAllForms();
        await fetchPurchaseReturnData(); // Refresh the list
      } else {
        showErrorMessage(message: 'Failed to save Purchase Return');
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  void _clearAllForms() {
    billNoController.clear();
    purDateController.text = _getCurrentDate();
    billDateController.text = _getCurrentDate();
    returnReasonController.clear();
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
    selectedPaymentMode.value = 'Cash';
    selectedReturnStatus.value = 'Damaged';
    calculateTotalAmounts(); // Reset totals
  }

  // Search functionality
  void _onSearchChanged() {
    _applySearch();
  }

  void _applySearch() {
    final query = searchController.text.toLowerCase();
    if (query.isEmpty) {
      filteredPurchaseReturnList.value = purchaseReturnList;
    } else {
      filteredPurchaseReturnList.value = purchaseReturnList.where((purchaseReturn) {
        return (purchaseReturn.purNo?.toLowerCase().contains(query) ?? false) ||
               (purchaseReturn.supplierName?.toLowerCase().contains(query) ?? false) ||
               (purchaseReturn.purchaseDate?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    _applySearch();
  }

  Future<void> refreshData() async {
    await fetchPurchaseReturnData();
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
