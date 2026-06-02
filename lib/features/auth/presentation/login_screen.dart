import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/mobile_shell.dart';
import '../domain/auth_repository.dart';
import '../application/login_bloc.dart';
import '../application/login_event.dart';
import '../application/login_state.dart';
import 'widgets/login_hero_header.dart';
import 'widgets/login_form_card.dart';
import 'widgets/login_footer.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, this.prefillPhone, this.prefillPwd});
  final String? prefillPhone;
  final String? prefillPwd;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(AuthRepository(dioProvider))
        ..add(LoginHydrated(phone: prefillPhone, password: prefillPwd)),
      child: BlocListener<LoginBloc, LoginState>(
        listenWhen: (previous, current) =>
            previous.submitting != current.submitting ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (!state.submitting) {
            if (state.isSuccess) {
              context.go('/home');
            } else if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          }
        },
        child: MobileShell(
          backgroundColor: AppColors.background,
          child: Scaffold(
            backgroundColor: AppColors.background,
            resizeToAvoidBottomInset: true,
            body: SafeArea(
              top: false, // Header full-bleed
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const LoginHeroHeader(),
                      Transform.translate(
                        offset: const Offset(0, -60), // overlap Header
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: const LoginFormCard(),
                            ),
                            const SizedBox(height: 24),
                            const LoginFooter(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
