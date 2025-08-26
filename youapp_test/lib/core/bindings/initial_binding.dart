import 'package:get/get.dart';
import 'package:youapp_test/features/auth/profile/presentation/controllers/profile_controller.dart';
import '../network/dio_client.dart';
import '../storage/token_store.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/chat_repository.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';


class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // core singletons
    Get.put<TokenStore>(TokenStore(), permanent: true);
    Get.put<DioClient>(DioClient(Get.find<TokenStore>()), permanent: true);

    // repositories
    Get.put<AuthRepository>(AuthRepository(Get.find(), Get.find()), permanent: true);
    Get.put<ProfileRepository>(ProfileRepository(Get.find()), permanent: true);
    Get.put<ChatRepository>(ChatRepository(Get.find()), permanent: true);

    // controllers
    Get.put<AuthController>(AuthController(Get.find()), permanent: true);
    Get.put<ProfileController>(ProfileController(Get.find()), permanent: true);
  }
}