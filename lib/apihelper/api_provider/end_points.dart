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
  static const String updateSupplierData = 'spplierData/updateData/byId';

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
  static const String updateItemMasterData = 'PharmacyMedicine/updateData';

  /// Salt Master
  static const String getSaltMasterData = 'saltMaster/getAllData';
  static const String saveSaltMasterData = 'saltMaster/saveDAta';
  static const String updateSaltMasterData = 'saltMaster/updateSaltmaster';

  /// Doctor Master
  static const String getDoctorData = 'doc/getAllDoc';
  static const String saveDoctorData = 'doc/saveDoc';
  static const String updateDoctorData = 'doc/updateDocDetails';
  static const String getDepartmentByGrade = 'dep/getAllDepartmentByGrade';

  /// Opening Stock
  static const String getOpeningStockData = 'openingStock/getAllData';
  static const String saveOpeningStockData = 'openingStock/saveAllData';

  /// Sale Invoice
  static const String getSaleInvoiceData = 'itemSale/getAllData';
  static const String saveSaleInvoiceData = 'itemSale/saveData';

  /// Sale Return
  static const String getSaleReturnData = 'itemSale/getAllData/returnData';
  static const String saveSaleReturnData = 'itemSale/returnData';

  /// Medicine Time Master
  static const String getMedicineTimeData = 'medicineTime/getAllData';
  static const String saveMedicineTimeData = 'medicineTime/saveData';
  static const String updateMedicineTimeData = 'medicineTime/updateData';

  /// Department Master
  static const String getDepartmentData = 'dep/getAllDepartment';
  static const String saveDepartmentData = 'dep/saveDep';
  static const String updateDepartmentData = 'dep/updateDep';

  /// Service Type Master
  static const String getServiceTypeMasterData = 'servicetypemaster/getAll';
  static const String saveServiceTypeMasterData = 'servicetypemaster/saveServiceTypeMaster';
  static const String updateServiceTypeMasterData = 'servicetypemaster/updateServiceTypeData';

  /// Service Master
  static const String getServiceMasterData = 'serviceMaster/getAllServiceMaster';
  static const String saveServiceMasterData = 'serviceMaster/saveServiceMaster';

  /// Room Type Master
  static const String getRoomTypeMasterData = 'roomTypeMaster/getAllDetailofRoomTypeMaster';
  static const String saveRoomTypeMasterData = 'roomTypeMaster/saveRoomType';
  static const String updateRoomTypeMasterData = 'roomTypeMaster/updateRoomTypeMaster';

  /// Room Master
  static const String getRoomMasterData = 'patientRoom/getAllDetailofRoom';
  static const String saveRoomMasterData = 'patientRoom/admitRoom';
  static const String updateRoomMasterData = 'patientRoom/updateRoomMaster';

  /// Shift Master
  static const String getShiftMasterData = 'shiftMaster/getAllDetailsghiftMaster';
  static const String saveShiftMasterData = 'shiftMaster/saveShiftMaster';
  static const String updateShiftMasterData = 'shiftMaster/updateShiftMaster';

  /// Diagnosis Master
  static const String getDiagnosisMasterData = 'DiagnosisMaster/getAlldAtaInList';
  static const String saveDiagnosisMasterData = 'DiagnosisMaster/saveAllData';
  static const String updateDiagnosisMasterData = 'DiagnosisMaster/updateData';

  /// Discount Master
  static const String getDiscountMasterData = 'descount/getDescount';
  static const String saveDiscountMasterData = 'descount/create';
  static const String updateDiscountMasterData = 'descount/updateDescount';
  static const String getAllUsers = 'user/getAllUser';

  /// Tax Master
  static const String getTaxMasterData = 'tax/getAllTax';
  static const String saveTaxMasterData = 'tax/save';
  static const String updateTaxMasterData = 'tax/updatTax';

  /// Insurance Master
  static const String getInsuranceMasterData = 'insurance/getAllData';
  static const String saveInsuranceMasterData = 'insurance/createInsuranceCompany';
  static const String updateInsuranceMasterData = 'insurance/updateInsuranceData';

  /// Ambulance Master
  static const String getAmbulanceMasterData = 'ambulanceMaster/getAllData';
  static const String saveAmbulanceMasterData = 'ambulanceMaster/create';
  static const String updateAmbulanceMasterData = 'ambulanceMaster/updateData';
  static const String getAllDrivers = 'emp/getAllEmployee/Driver';

  /// Test Type Master
  static const String getTestTypeMasterData = 'testTypeMaster/getAllTestTypeMaster';
  static const String saveTestTypeMasterData = 'testTypeMaster/saveTestTypeMaster';
  static const String updateTestTypeMasterData = 'testTypeMaster/update';
}
