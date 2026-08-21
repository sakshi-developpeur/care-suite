import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/sale_return_model.dart';
import 'package:hms/data_model/purchase_invoice_model.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:intl/intl.dart';
import '../service/sale_return_service.dart';

class SaleReturnController extends BaseController {
  final SaleReturnService _service = SaleReturnService();

  // Form controllers for sale return details
  final saleDateController = TextEditingController();
  final customerTypeController = TextEditingController();
  final customerNameController = TextEditingController();
  final doctorNameController = TextEditingController();
  final returnReasonController = TextEditingController();
  final searchController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Form controllers for medicine details
  final medicineNameController = TextEditingController();
  final batchNoController = TextEditingController();
  final expiryDateController = TextEditingController();
  final quantityController = TextEditingController();
  final packetOrPcsController = TextEditingController();
  final rateController = TextEditingController();
  final medicineFormKey = GlobalKey<FormState>();

  // Form controllers for amount details
  final totalAmountController = TextEditingController();
  final discountController = TextEditingController();
  final cgstController = TextEditingController();
  final sgstController = TextEditingController();
  final igstController = TextEditingController();
  final netAmountController = TextEditingController();
  final remarkController = TextEditingController();
  final paidAmountController = TextEditingController();
  final balanceController = TextEditingController();

  // Observable variables
  final RxList<SaleReturnData> saleReturnList = <SaleReturnData>[].obs;
  final RxList<SaleReturnData> filteredSaleReturnList = <SaleReturnData>[].obs;
  final RxList<SaleReturnMedicineItem> medicineItems = <SaleReturnMedicineItem>[].obs;
  final RxList<TaxData> taxList = <TaxData>[].obs;
  final RxString searchQuery = ''.obs;

  // Dropdown values
  final RxString selectedPaymentMode = ''.obs;
  final RxString selectedTaxType = 'CGST/SGST'.obs; // CGST/SGST or IGST
  final RxString selectedTax = ''.obs;
  final RxBool isDiscountPercentage = false.obs;
  final RxString selectedReturnStatus = 'Damaged'.obs;

  // Dropdown options
  final List<String> paymentModes = ['Cash', 'Online', 'Card', 'UPI'];
  final List<String> taxTypes = ['CGST/SGST', 'IGST'];
  final List<String> returnStatuses = ['Damaged', 'Expired', 'Wrong Item', 'Customer Request', 'Quality Issue'];

  // Calculated values
  final RxDouble totalAmount = 0.0.obs;
  final RxDouble discountAmount = 0.0.obs;
  final RxDouble cgst = 0.0.obs;
  final RxDouble sgst = 0.0.obs;
  final RxDouble igst = 0.0.obs;
  final RxDouble netAmount = 0.0.obs;
  final RxDouble paidAmount = 0.0.obs;
  final RxDouble balance = 0.0.obs;
  final RxDouble itemAmount = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSaleReturnData();
    fetchTaxData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
    // Listen to amount changes for automatic calculation
    totalAmountController.addListener(() => calculateAmounts());
    discountController.addListener(() => calculateAmounts());
    cgstController.addListener(() => calculateAmounts());
    sgstController.addListener(() => calculateAmounts());
    igstController.addListener(() => calculateAmounts());
    paidAmountController.addListener(() => calculateAmounts());
    
    // Set default values
    quantityController.text = '0';
    rateController.text = '0';
    packetOrPcsController.text = '0';
    discountController.text = '0';
    cgstController.text = '0';
    sgstController.text = '0';
    igstController.text = '0';
    paidAmountController.text = '0';
    saleDateController.text = _getCurrentDate();
    selectedPaymentMode.value = 'Cash';
    selectedTaxType.value = 'CGST/SGST';
    selectedReturnStatus.value = 'Damaged';
  }

  @override
  void onClose() {
    saleDateController.dispose();
    customerTypeController.dispose();
    customerNameController.dispose();
    doctorNameController.dispose();
    returnReasonController.dispose();
    medicineNameController.dispose();
    batchNoController.dispose();
    expiryDateController.dispose();
    quantityController.dispose();
    packetOrPcsController.dispose();
    rateController.dispose();
    totalAmountController.dispose();
    discountController.dispose();
    cgstController.dispose();
    sgstController.dispose();
    igstController.dispose();
    netAmountController.dispose();
    remarkController.dispose();
    paidAmountController.dispose();
    balanceController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Get current date in yyyy-mm-dd format
  String _getCurrentDate() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  // Fetch sale return data from API
  Future<void> fetchSaleReturnData() async {
    try {
      setLoadingState(true);
      final response = await _service.getSaleReturnData();

      if (response != null && response.data != null) {
        saleReturnList.value = response.data!;
        filteredSaleReturnList.value = response.data!;
      } else {
        saleReturnList.value = [];
        filteredSaleReturnList.value = [];
      }
    } catch (e) {
      saleReturnList.value = [];
      filteredSaleReturnList.value = [];
      showErrorMessage(message: 'Failed to fetch sale return data');
    } finally {
      setLoadingState(false);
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
      print('Error fetching tax data: $e');
    }
  }

  // Validation methods
  String? validateCustomerName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Customer name is required';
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

  // Calculate item amounts
  void calculateItemAmounts() {
    final quantity = int.tryParse(quantityController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0.0;

    // Calculate amount (quantity * rate)
    itemAmount.value = quantity * rate;

    // Update the text fields
    update();
  }

  // Add medicine item to the list
  void addMedicineItem() {
    if (!medicineFormKey.currentState!.validate()) {
      return;
    }

    final quantity = int.tryParse(quantityController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0.0;
    final packetOrPcs = packetOrPcsController.text.trim();

    final medicineItem = SaleReturnMedicineItem(
      medicineName: medicineNameController.text.trim(),
      batchNo: batchNoController.text.trim(),
      expiryDate: expiryDateController.text.trim(),
      quantity: quantity,
      packetOrPcs: packetOrPcs,
      rate: rate,
      amount: itemAmount.value,
      returnReason: selectedReturnStatus.value,
    );

    medicineItems.add(medicineItem);
    _clearMedicineForm();
    calculateTotalAmount();
  }

  // Remove medicine item from the list
  void removeMedicineItem(int index) {
    medicineItems.removeAt(index);
    calculateTotalAmount();
  }

  // Calculate total amount from medicine items
  void calculateTotalAmount() {
    final subtotal = medicineItems.fold(0.0, (sum, item) => sum + item.amount);
    totalAmount.value = subtotal;
    totalAmountController.text = subtotal.toString();
    calculateAmounts();
  }

  // Calculate all amounts including discount and tax
  void calculateAmounts() {
    final subtotal = double.tryParse(totalAmountController.text) ?? 0.0;
    final discountValue = double.tryParse(discountController.text) ?? 0.0;
    
    // Calculate discount amount
    if (isDiscountPercentage.value) {
      discountAmount.value = (subtotal * discountValue) / 100;
    } else {
      discountAmount.value = discountValue;
    }
    
    // Calculate amount after discount
    final amountAfterDiscount = subtotal - discountAmount.value;
    
    // Auto-calculate tax based on selected tax option
    if (selectedTax.value.isNotEmpty) {
      final taxData = getSelectedTaxData();
      if (taxData != null) {
        final taxRate = taxData.tax! / 100.0; // Convert percentage to decimal
        
        if (selectedTaxType.value == 'CGST/SGST') {
          // Split tax equally between CGST and SGST
          final halfTaxRate = taxRate / 2;
          cgst.value = amountAfterDiscount * halfTaxRate;
          sgst.value = amountAfterDiscount * halfTaxRate;
          igst.value = 0.0;
          
          // Update text fields
          cgstController.text = (halfTaxRate * 100).toStringAsFixed(2);
          sgstController.text = (halfTaxRate * 100).toStringAsFixed(2);
          igstController.text = '0';
        } else {
          // Use full tax rate for IGST
          cgst.value = 0.0;
          sgst.value = 0.0;
          igst.value = amountAfterDiscount * taxRate;
          
          // Update text fields
          cgstController.text = '0';
          sgstController.text = '0';
          igstController.text = (taxRate * 100).toStringAsFixed(2);
        }
      }
    } else {
      // Manual tax calculation if no tax option selected
      final cgstPercent = double.tryParse(cgstController.text) ?? 0.0;
      final sgstPercent = double.tryParse(sgstController.text) ?? 0.0;
      final igstPercent = double.tryParse(igstController.text) ?? 0.0;
      
      if (selectedTaxType.value == 'CGST/SGST') {
        cgst.value = (amountAfterDiscount * cgstPercent) / 100;
        sgst.value = (amountAfterDiscount * sgstPercent) / 100;
        igst.value = 0.0;
      } else {
        cgst.value = 0.0;
        sgst.value = 0.0;
        igst.value = (amountAfterDiscount * igstPercent) / 100;
      }
    }
    
    // Calculate net amount
    netAmount.value = amountAfterDiscount + cgst.value + sgst.value + igst.value;
    netAmountController.text = netAmount.value.toString();
    
    // Calculate balance
    paidAmount.value = double.tryParse(paidAmountController.text) ?? 0.0;
    balance.value = netAmount.value - paidAmount.value;
    balanceController.text = balance.value.toString();
    
    update();
  }

  // Toggle discount type (percentage vs fixed amount)
  void toggleDiscountType() {
    isDiscountPercentage.value = !isDiscountPercentage.value;
    calculateAmounts();
  }

  // Toggle tax type (CGST/SGST vs IGST)
  void toggleTaxType() {
    if (selectedTaxType.value == 'CGST/SGST') {
      selectedTaxType.value = 'IGST';
      cgstController.text = '0';
      sgstController.text = '0';
    } else {
      selectedTaxType.value = 'CGST/SGST';
      igstController.text = '0';
    }
    calculateAmounts();
  }

  // Get selected tax data
  TaxData? getSelectedTaxData() {
    if (selectedTax.value.isEmpty) return null;
    final taxId = int.tryParse(selectedTax.value.split(' ')[0]) ?? 0;
    return taxList.firstWhereOrNull((tax) => tax.taxId == taxId);
  }

  // Get tax options for dropdown
  List<String> getTaxOptions() {
    return taxList.map((tax) => '${tax.taxId} - ${tax.tax}%').toList();
  }

  // Clear medicine form
  void _clearMedicineForm() {
    medicineNameController.clear();
    batchNoController.clear();
    expiryDateController.clear();
    quantityController.text = '0';
    packetOrPcsController.text = '0';
    rateController.text = '0';
    itemAmount.value = 0.0;
  }

  // Save sale return data
  Future<void> saveSaleReturnData() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (medicineItems.isEmpty) {
      showErrorMessage(message: 'Please add at least one medicine item');
      return;
    }

    if (selectedPaymentMode.value.isEmpty) {
      showErrorMessage(message: 'Please select a payment mode');
      return;
    }

    try {
      setLoadingState(true);
      
      final saleReturnData = SaleReturnData(
        saleReturnNo: 0, // New sale return
        saleCode: '', // Auto-generated by backend
        saleDate: saleDateController.text.trim(),
        customerType: customerTypeController.text.trim(),
        customerName: customerNameController.text.trim(),
        doctorName: doctorNameController.text.trim(),
        medicineId: null,
        discount: discountAmount.value,
        totalAmount: totalAmount.value,
        remark: returnReasonController.text.trim().isNotEmpty 
            ? returnReasonController.text.trim() 
            : remarkController.text.trim(),
        cgst: cgst.value,
        sgst: sgst.value,
        igst: igst.value,
        payMode: selectedPaymentMode.value,
        netAmnt: netAmount.value,
        paid: paidAmount.value,
        balance: balance.value,
        batchNo: medicineItems.map((item) => item.batchNo).toList(),
        expariyDates: medicineItems.map((item) => item.expiryDate).toList(),
        quantity: medicineItems.map((item) => item.quantity).toList(),
        packetOrPcs: medicineItems.map((item) => item.packetOrPcs).toList(),
        rate: medicineItems.map((item) => item.rate).toList(),
        medicineNames: medicineItems.map((item) => item.medicineName).toList(),
        packageOrNonPackage: null,
      );

      print('Sale return data created: ${saleReturnData.toJson()}');
      final success = await _service.saveSaleReturnData(saleReturnData);

      if (success) {
        showSuccessMessage(message: 'Sale return saved successfully');
        _clearAllForms();
        await fetchSaleReturnData(); // Refresh the list only after successful submission
      } else {
        showErrorMessage(message: 'Failed to save sale return');
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred while saving: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Clear all forms
  void _clearAllForms() {
    saleDateController.text = _getCurrentDate();
    customerTypeController.clear();
    customerNameController.clear();
    doctorNameController.clear();
    returnReasonController.clear();
    medicineItems.clear();
    totalAmountController.text = '0';
    discountController.text = '0';
    cgstController.text = '0';
    sgstController.text = '0';
    igstController.text = '0';
    netAmountController.text = '0';
    remarkController.clear();
    paidAmountController.text = '0';
    balanceController.text = '0';
    selectedPaymentMode.value = 'Cash';
    selectedTaxType.value = 'CGST/SGST';
    selectedReturnStatus.value = 'Damaged';
    isDiscountPercentage.value = false;
    _clearMedicineForm();
  }

  // Search sale return data
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredSaleReturnList.value = saleReturnList;
    } else {
      filteredSaleReturnList.value = saleReturnList.where((returnData) {
        return (returnData.saleCode?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (returnData.customerName?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (returnData.customerType?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (returnData.doctorName?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (returnData.payMode?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false);
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredSaleReturnList.value = saleReturnList;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchSaleReturnData();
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
