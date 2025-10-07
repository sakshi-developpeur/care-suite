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
  ];
}
