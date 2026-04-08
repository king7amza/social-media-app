import 'package:flutter/material.dart';
import 'package:social_media_app/core/utils/app_assets.dart';
import 'package:social_media_app/core/utils/themes/app_colors.dart';
import 'package:social_media_app/features/auth/views/pages/login_tab_page.dart';
import 'package:social_media_app/features/auth/views/pages/sign_up_tab_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Tab> tabs = const [Tab(text: 'Sign Up'), Tab(text: 'Sign In')];
    final List<Widget> tabViews = const [SignUpTabPage(), LoginTabPage()];
    final size = MediaQuery.sizeOf(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colorScheme.surface, colorScheme.surfaceDim],
            stops: const [0.15, 0.25],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: DefaultTabController(
          length: tabs.length,
          child: Builder(
            builder: (context) {
              return SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.1,
                    vertical: size.height * 0.05,
                  ),
                  child: Column(
                    children: [
                      Image.asset(AppAssets.logo),
                      SizedBox(height: size.height * 0.05),
                      TabBar(
                        controller: DefaultTabController.of(context),
                        tabs: tabs,
                        isScrollable: true,
                        labelColor: colorScheme.outline,
                        tabAlignment: TabAlignment.start,
                        unselectedLabelColor: colorScheme.onSurfaceVariant,
                        indicatorColor: colorScheme.onSurface,
                        dividerColor: colorScheme.onPrimary,
                      ),
                      SizedBox(height: size.height * 0.05),
                      Expanded(
                        child: TabBarView(
                          controller: DefaultTabController.of(context),
                          children: tabViews,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
