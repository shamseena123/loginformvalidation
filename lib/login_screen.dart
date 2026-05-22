import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_form_validation/bloc/auth_bloc.dart';
import 'package:login_form_validation/home_screen.dart';
import 'widgets/social_button.dart';
import 'widgets/login_field.dart';
import 'widgets/gradient_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signIn() {
    String email = emailController.text;
    String password = passwordController.text;

    print("Email: $email");
    print("Password: $password");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F111D),

      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
          }

          if (state is AuthSucess) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
              (route) => false,
            );
          }
        },

        builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: SizedBox(
              height: MediaQuery.of(context).size.height,

              child: Stack(
                children: [
                  Positioned(
                    top: -80,
                    left: -40,
                    child: Container(
                      height: 180,
                      width: 180,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Colors.purple, Colors.pink, Colors.orange],
                        ),
                      ),
                    ),
                  ),

                  // Small circle
                  Positioned(
                    top: 70,
                    right: 70,
                    child: Container(
                      height: 70,
                      width: 70,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 35),

                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Sign in.",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 50),

                          SocialButton(
                            icon: Icons.g_mobiledata,
                            text: "Continue with Google",
                            onTap: () {},
                          ),

                          const SizedBox(height: 20),

                          SocialButton(
                            icon: Icons.facebook,
                            text: "Continue with Facebook",
                            onTap: () {},
                          ),

                          const SizedBox(height: 20),

                          const Text(
                            "or",
                            style: TextStyle(color: Colors.white70),
                          ),

                          const SizedBox(height: 20),

                          LoginField(
                            controller: emailController,
                            hintText: "Email",
                          ),

                          const SizedBox(height: 20),

                          LoginField(
                            controller: passwordController,
                            hintText: "Password",
                            isPassword: true,
                          ),

                          const SizedBox(height: 30),

                          GradientButton(
                            text: 'Sign in',
                            onPressed: () {
                              context.read<AuthBloc>().add(
                                AuthLoginRequested(
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
