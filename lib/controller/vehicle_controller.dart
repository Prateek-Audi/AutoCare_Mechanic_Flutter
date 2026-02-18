import 'package:get/get.dart';
import 'package:mechanic/controller/profile_controller.dart';
import 'package:mechanic/screens/Home/home_screen.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../model/service_model.dart';
import '../model/vehicle_model.dart';
import '../model/vehicle_typeModel.dart';
import '../screens/Profile/add_shop.dart';
import '../service/api/httpServices.dart';
import '../widgets/utils.dart';

class VehicleController extends GetxController {
  // Observables
  final services = <ServiceData>[].obs;
  final typeData = <TypeData>[].obs;
  var profileController=Get.put(ProfileController());

  final isLoading = false.obs;
  final isFavLoading = false.obs;
  final isAdding = false.obs;
  final isBuying = false.obs;

  final refreshController = RefreshController().obs;

  final selectedServiceIndices = <int>[].obs; // Store selected indices
  final selectedTransportTypes = <String>[].obs; // Track selected transport types

  final HttpServices httpServices = HttpServices();

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  /// Fetch all required data on initialization
  Future<void> fetchData() async {
    try {
      isLoading.value = true;

      await Future.wait([
        getAllType(),
        getService(),
      ]);

      // Call refresh completed after both succeed
      refreshController.value.refreshCompleted();
    } catch (e) {
      refreshController.value.refreshFailed();
      handleError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetch vehicle types
  Future<void> getAllType() async {
    try {
      final res = await httpServices.vehicleTypeApi();
      if (res != null && res.success == true) {
        typeData.assignAll(res.data);
        print("AllTypes: ${res.data}");
      } else {
        handleError(res?.message ?? "Failed to fetch vehicle types.");
      }
    } catch (e) {
      handleError(e.toString());
    }
  }

  /// Fetch all services
  Future<void> getService() async {
    try {
      final res = await httpServices.getAllServiceApi();
      if (res != null && res.success == true) {
        services.assignAll(res.data);
        print("Services: ${res.data}");
      } else {
        handleError(res?.message ?? "Failed to fetch services.");
      }
    } catch (e) {
      handleError(e.toString());
    }
  }

  /// Submit selected services
  Future<void> submitService({required List<String> vendorServices, required List<String> transportType, required bool isEdit}) async {
    try {
      isAdding.value = true;
      final res = await httpServices.updateServiceApi(vendorServices,transportType);
      if (res != null && res.success == true) {
        isAdding.value = false;
        if(isEdit){
          profileController.getProfile();
          Get.offAll(() => const HomeScreen());
        }else {
          Get.to(() => AddShopProfileScreen());
        }
        Utils.showSnackBar("Service", res.message ?? "Service updated successfully.");
      } else {
        handleError(res?.message ?? "Failed to update services.");
      }
    } catch (e) {
      handleError(e.toString());
    } finally {
      isAdding.value = false;
    }
  }

  /// Handle API errors
  void handleError(String errorMessage) {
    print("Error: $errorMessage");
    Utils.showSnackBar("Error", errorMessage);
  }

  /// Toggle selection of a service
  void onServiceSelected(int index) {
    if (selectedServiceIndices.contains(index)) {
      selectedServiceIndices.remove(index);
    } else {
      selectedServiceIndices.add(index);
    }
  }

  /// Toggle transport type selection
  void onTransportTypeSelected(String transport) {
    if (selectedTransportTypes.contains(transport)) {
      selectedTransportTypes.remove(transport);
    } else {
      selectedTransportTypes.add(transport);
    }
  }
}
