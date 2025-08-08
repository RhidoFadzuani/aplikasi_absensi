import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

class LoginController extends GetxController {
  var email = ''.obs;
  var password = ''.obs;
  var isLoading = false.obs;

  Future<void> signIn() async {
    try {
      isLoading.update((val) => true);
      await supabase.auth.signInWithPassword(
        email: email.value,
        password: password.value
      );

      Get.offAllNamed('/');
      Get.snackbar('Login Success', supabase.auth.currentUser?.email ?? email.value);
      email.update((val) => "");
    } on AuthException catch (error) {
      Get.snackbar('Login Error', error.message);
    } catch (error) {
      Get.snackbar('Server Error', 'Unexpected error occurred');
    } finally {
      isLoading.update((val) => false);
      password.update((val) => '');
    }
  }

  Future<void> signOut() async {
  try {
    await Supabase.instance.client.auth.signOut();
  } catch (e) {
    Get.snackbar('Server Error', 'Unexpected error occurred');
  }
}

}
