import 'package:flutter/material.dart';

import 'package:social_media_app/core/common/pages/not_found_page.dart';
import 'package:social_media_app/features/auth/views/pages/auth_page.dart';
import 'package:social_media_app/features/auth/views/pages/login_tab_page.dart';
import 'package:social_media_app/features/auth/views/pages/sign_up_tab_page.dart';
import 'package:social_media_app/features/home/views/pages/home_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const AuthPage());
      case '/sign-up':
        return MaterialPageRoute(builder: (_) => const SignUpTabPage());
      case '/sign-in':
        return MaterialPageRoute(builder: (_) => const LoginTabPage());
      case '/home':
        return MaterialPageRoute(builder: (_) => const HomePage());
      default:
        return MaterialPageRoute(builder: (_) => const NotFoundPage());
    }
  }
}
