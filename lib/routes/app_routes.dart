import 'package:get/get.dart';
import 'package:login_page/bindings/login_binding.dart';
import 'package:login_page/bindings/signup_binding.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/home_screen.dart';

class AppRoutes {
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';

  static final routes = [
    GetPage(
      name: login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: signup,
      page: () => const SignupScreen(),
      binding: SignupBinding(),
    ),
    GetPage(name: home, page: () => const HomeScreen()),
  ];
}
