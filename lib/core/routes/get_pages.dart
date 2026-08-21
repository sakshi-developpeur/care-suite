import 'package:get/get.dart';
import 'package:hms/binding/create_patient_registration_binding.dart';
import 'package:hms/binding/dashboard_binding.dart';
import 'package:hms/binding/get_petient_binding.dart';
import 'package:hms/binding/ipd_binding.dart';
import 'package:hms/binding/login_binding.dart';
import 'package:hms/binding/signup_binding.dart';
import 'package:hms/core/routes/app_routes.dart';
import 'package:hms/screens/dashboard/view/dashboard_view.dart';
import 'package:hms/screens/login/view/login_view.dart';
import 'package:hms/screens/receptionist_role/petient_registration/create_patient_registration/view/create_patient_registration_view.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/view/ipd_view.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/create_ipd_registration/view/create_ipd_view.dart';
import 'package:hms/screens/sign_up/view/signup_view.dart';
import 'package:hms/screens/splash/splash_binding.dart';
import 'package:hms/screens/splash/splash_view.dart';

import '../../screens/receptionist_role/petient_registration/view/get_petient_view.dart';
import '../../screens/receptionist_role/ipd_registration/create_ipd_registration/binding/create_ipd_binding.dart';
import '../../screens/pharmacy/category_master/binding/category_master_binding.dart';
import '../../screens/pharmacy/category_master/view/category_master_view.dart';
import '../../screens/pharmacy/company_master/binding/company_master_binding.dart';
import '../../screens/pharmacy/company_master/view/company_master_view.dart';
import '../../screens/pharmacy/hsn_master/binding/hsn_master_binding.dart';
import '../../screens/pharmacy/hsn_master/view/hsn_master_view.dart';
import '../../screens/pharmacy/supplier_master/binding/supplier_master_binding.dart';
import '../../screens/pharmacy/supplier_master/view/supplier_master_view.dart';
import '../../screens/pharmacy/item_master/binding/item_master_binding.dart';
import '../../screens/pharmacy/item_master/view/item_master_view.dart';
import '../../screens/pharmacy/purchase_invoice/binding/purchase_invoice_binding.dart';
import '../../screens/pharmacy/purchase_invoice/view/purchase_invoice_view.dart';
import '../../screens/pharmacy/purchase_return/binding/purchase_return_binding.dart';
import '../../screens/pharmacy/purchase_return/view/purchase_return_view.dart';
import '../../screens/pharmacy/salt_master/binding/salt_master_binding.dart';
import '../../screens/pharmacy/salt_master/view/salt_master_view.dart';
import '../../screens/pharmacy/opening_stock/binding/opening_stock_binding.dart';
import '../../screens/pharmacy/opening_stock/view/opening_stock_view.dart';
import '../../screens/pharmacy/sale_invoice/binding/sale_invoice_binding.dart';
import '../../screens/pharmacy/sale_invoice/view/sale_invoice_view.dart';
import '../../screens/pharmacy/sale_return/binding/sale_return_binding.dart';
import '../../screens/pharmacy/sale_return/view/sale_return_view.dart';
import '../../screens/master/medicine_time/binding/medicine_time_binding.dart';
import '../../screens/master/medicine_time/view/medicine_time_view.dart';
import '../../screens/master/department/binding/department_binding.dart';
import '../../screens/master/department/view/department_view.dart';
import '../../screens/master/doctor/binding/doctor_binding.dart';
import '../../screens/master/doctor/view/doctor_view.dart';
import '../../screens/master/service_type_master/binding/service_type_master_binding.dart';
import '../../screens/master/service_type_master/view/service_type_master_view.dart';
import '../../screens/master/service_master/binding/service_master_binding.dart';
import '../../screens/master/service_master/view/service_master_view.dart';
import '../../screens/master/room_type_master/binding/room_type_master_binding.dart';
import '../../screens/master/room_type_master/view/room_type_master_view.dart';
import '../../screens/master/room_master/binding/room_master_binding.dart';
import '../../screens/master/room_master/view/room_master_view.dart';
import '../../screens/master/shift_master/binding/shift_master_binding.dart';
import '../../screens/master/shift_master/view/shift_master_view.dart';
import '../../screens/master/diagnosis_master/binding/diagnosis_master_binding.dart';
import '../../screens/master/diagnosis_master/view/diagnosis_master_view.dart';
import '../../screens/master/discount_master/binding/discount_master_binding.dart';
import '../../screens/master/discount_master/view/discount_master_view.dart';
import '../../screens/master/tax_master/binding/tax_master_binding.dart';
import '../../screens/master/tax_master/view/tax_master_view.dart';
import '../../screens/master/insurance_master/binding/insurance_master_binding.dart';
import '../../screens/master/insurance_master/view/insurance_master_view.dart';
import '../../screens/master/ambulance_master/binding/ambulance_master_binding.dart';
import '../../screens/master/ambulance_master/view/ambulance_master_view.dart';
import '../../screens/diagnostics/test_type_master/binding/test_type_master_binding.dart';
import '../../screens/diagnostics/test_type_master/view/test_type_master_view.dart';

class PageRoutes {
  static const INITIAL = AppRoutes.root;
  static const leftToRight = Transition.leftToRight;
  static final routes = [
    GetPage(
      name: AppRoutes.root,
      page: () => const SplashView(),
      transition: leftToRight,
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.getPatient,
      page: () => const GetPetientView(),
      binding: GetPetientBinding(),
    ),
    GetPage(
      name: AppRoutes.createPatientRegistration,
      page: () => const CreatePatientRegistrationView(),
      binding: CreatePatientRegistrationBinding(),
    ),
    GetPage(
      name: AppRoutes.ipdRegistration,
      page: () => const IpdView(),
      binding: IpdBinding(),
    ),
    GetPage(
      name: AppRoutes.createIpdRegistration,
      page: () => const CreateIpdView(),
      binding: CreateIpdBinding(),
    ),
    GetPage(
      name: AppRoutes.categoryMaster,
      page: () => const CategoryMasterView(),
      binding: CategoryMasterBinding(),
    ),
    GetPage(
      name: AppRoutes.companyMaster,
      page: () => const CompanyMasterView(),
      binding: CompanyMasterBinding(),
    ),
    GetPage(
      name: AppRoutes.hsnMaster,
      page: () => const HsnMasterView(),
      binding: HsnMasterBinding(),
    ),
    GetPage(
      name: AppRoutes.supplierMaster,
      page: () => const SupplierMasterView(),
      binding: SupplierMasterBinding(),
    ),
    GetPage(
      name: AppRoutes.itemMaster,
      page: () => const ItemMasterView(),
      binding: ItemMasterBinding(),
    ),
    GetPage(
      name: AppRoutes.purchaseInvoice,
      page: () => const PurchaseInvoiceView(),
      binding: PurchaseInvoiceBinding(),
    ),
    GetPage(
      name: AppRoutes.purchaseReturn,
      page: () => const PurchaseReturnView(),
      binding: PurchaseReturnBinding(),
    ),
    GetPage(
      name: AppRoutes.saltMaster,
      page: () => const SaltMasterView(),
      binding: SaltMasterBinding(),
    ),
    GetPage(
      name: AppRoutes.openingStock,
      page: () => const OpeningStockView(),
      binding: OpeningStockBinding(),
    ),
    GetPage(
      name: AppRoutes.saleInvoice,
      page: () => const SaleInvoiceView(),
      binding: SaleInvoiceBinding(),
    ),
    GetPage(
      name: AppRoutes.saleReturn,
      page: () => const SaleReturnView(),
      binding: SaleReturnBinding(),
    ),
    // Sale Report - redirect to sale invoice for now
    GetPage(
      name: AppRoutes.saleReport,
      page: () => const SaleInvoiceView(),
      binding: SaleInvoiceBinding(),
    ),
    // Medicine Time Master
    GetPage(
      name: AppRoutes.medicineTime,
      page: () => const MedicineTimeView(),
      binding: MedicineTimeBinding(),
    ),
          // Department Master
          GetPage(
            name: AppRoutes.departmentMaster,
            page: () => const DepartmentView(),
            binding: DepartmentBinding(),
          ),
          // Doctor Master
          GetPage(
            name: AppRoutes.doctorMaster,
            page: () => const DoctorView(),
            binding: DoctorBinding(),
          ),
          // Service Type Master
          GetPage(
            name: AppRoutes.serviceTypeMaster,
            page: () => const ServiceTypeMasterView(),
            binding: ServiceTypeMasterBinding(),
          ),
          // Service Master
          GetPage(
            name: AppRoutes.serviceMaster,
            page: () => const ServiceMasterView(),
            binding: ServiceMasterBinding(),
          ),
          // Room Type Master
          GetPage(
            name: AppRoutes.roomTypeMaster,
            page: () => const RoomTypeMasterView(),
            binding: RoomTypeMasterBinding(),
          ),
          // Room Master
          GetPage(
            name: AppRoutes.roomMaster,
            page: () => const RoomMasterView(),
            binding: RoomMasterBinding(),
          ),
          // Shift Master
          GetPage(
            name: AppRoutes.shiftMaster,
            page: () => const ShiftMasterView(),
            binding: ShiftMasterBinding(),
          ),
          // Diagnosis Master
          GetPage(
            name: AppRoutes.diagnosisMaster,
            page: () => const DiagnosisMasterView(),
            binding: DiagnosisMasterBinding(),
          ),
          // Discount Master
          GetPage(
            name: AppRoutes.discountMaster,
            page: () => const DiscountMasterView(),
            binding: DiscountMasterBinding(),
          ),
          // Tax Master
          GetPage(
            name: AppRoutes.taxMaster,
            page: () => const TaxMasterView(),
            binding: TaxMasterBinding(),
          ),
          // Insurance Master
          GetPage(
            name: AppRoutes.insuranceMaster,
            page: () => const InsuranceMasterView(),
            binding: InsuranceMasterBinding(),
          ),
          // Ambulance Master
          GetPage(
            name: AppRoutes.ambulanceMaster,
            page: () => const AmbulanceMasterView(),
            binding: AmbulanceMasterBinding(),
          ),
          // Test Type Master
          GetPage(
            name: AppRoutes.testTypeMaster,
            page: () => const TestTypeMasterView(),
            binding: TestTypeMasterBinding(),
          ),
  ];
}
