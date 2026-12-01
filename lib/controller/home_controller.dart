import 'package:get/get.dart';

class HomeController extends GetxController {
  // User data (can be fetched from the login result later)
  final userName = 'Fernando Torres';
  final avatarPath = 'lib/assets/images/profile_pic.JPG';

  // Today's motivational quote
  final motivation =
      "It doesn't matter whether your step today is big or small, "
      "what matters is that you're heading in the right direction. "
      'Consistency beats intensity.';

  // Selected mood: null = not selected yet, 0..3 = mood order
  final selectedMood = RxnInt();

  void selectMood(int index) {
    selectedMood.value = index;
  }
}