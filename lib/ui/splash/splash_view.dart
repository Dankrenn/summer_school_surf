import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/ui/splash/splash_vm.dart';
import 'package:summer_school_surf/ui/splash/widgets/gradient_background.dart';
import 'package:summer_school_surf/ui/splash/widgets/splash_logo.dart';

import '../../service/storage_service.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final SplashViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = SplashViewModel(
      vsync: this,
      storageService: Provider.of<StorageService>(context, listen: false),
    );
    viewModel.handleNavigation(context);
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Scaffold(
        body: Consumer<SplashViewModel>(
          builder: (context, vm, _) {
            return GradientBackground(
              animation: vm.gradientAnimation,
              primaryColor: colorScheme.primary,
              secondaryColor: colorScheme.secondaryContainer,
              child: Center(
                child: FadeTransition(
                  opacity: Tween(begin: 0.0, end: 1.0).animate(
                    CurvedAnimation(
                      parent: vm.controller,
                      curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
                    ),
                  ),
                  child: SplashLogo(color: colorScheme.onPrimary),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
