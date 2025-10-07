class EndPoints {
  /// auth
  static const String login = 'user/login';
  static const String signUp = 'user/register';

  /// patient
  static const String getPetientData = 'getAllOpdPagedData';
  static const String savePatientData = 'saveOpd';
  static const String updatePatientData = 'updateOPdPatientData';

  /// IPD
  static const String getIpdData = 'ipdregistration/getAllPaginationData';
  static const String saveIpdData = 'ipdregistration';
  static const String updateIpdData = 'ipdregistration/updateDetails';
  static const String getRoomTypes = 'patientRoom/getAllDetailofRoom';

  /// Medicine Category
  static const String getMedicineCategories = 'mediceneCategory/getAllDataSimple';
  static const String saveMedicineCategory = 'mediceneCategory/save';

  /// Company
  static const String getCompanies = 'compny/getAllCompnyName';
  static const String saveCompany = 'compny/save';

  /// HSN Master
  static const String getHsnData = 'hsnMaster/getAllData';
  static const String saveHsnData = 'hsnMaster/saveData';

  /// Supplier Master
  static const String getSupplierData = 'spplierData/getAllData';
  static const String saveSupplierData = 'spplierData/save';

  /// Purchase Invoice
  static const String getPurchaseInvoiceData = 'purchaseInvoice_table/getAllData';
  static const String savePurchaseInvoiceData = 'purchaseInvoice_table/saveData';
  static const String getAllTax = 'tax/getAllTax';

  /// Purchase Return
  static const String getPurchaseReturnData = 'purchaseInvoiceReturn/getAllData';
  static const String savePurchaseReturnData = 'purchaseInvoiceReturn/ReturnData';

  /// Item Master
  static const String getItemMasterData = 'PharmacyMedicine/getAllItemName';
  static const String saveItemMasterData = 'PharmacyMedicine/saveData';

  /// Salt Master
  static const String getSaltMasterData = 'saltMaster/getAllData';
  static const String saveSaltMasterData = 'saltMaster/saveDAta';

  /// Opening Stock
  static const String getOpeningStockData = 'openingStock/getAllData';
  static const String saveOpeningStockData = 'openingStock/saveAllData';
}
