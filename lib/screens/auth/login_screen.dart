import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../services/auth_service.dart';
import '../admin/dashboard_screen.dart';
import '../customer/home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final _formKey =
      GlobalKey<FormState>();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool isLoading = false;
  bool obscurePassword = true;

  Future<void> login() async {

    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    try {

      setState(() {
        isLoading = true;
      });

      final response =
          await AuthService().login(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      final token =
          response.data['token'];

      final user =
          response.data['user'];

      SharedPreferences prefs =
          await SharedPreferences
              .getInstance();

      await prefs.setString(
        'token',
        token,
      );

      await prefs.setString(
        'role',
        user['role'],
      );

      await prefs.setInt(
        'user_id',
        user['id'],
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text("Login berhasil"),
        ),
      );

      if (user['role'] ==
          'admin') {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const DashboardScreen(),
          ),
        );

      } else {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const HomeScreen(),
          ),
        );
      }

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text("Login gagal"),
        ),
      );

    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey.shade100,

      body: SafeArea(

        child: Center(

          child: SingleChildScrollView(

            padding:
                const EdgeInsets.all(
                    24),

            child: Form(

              key: _formKey,

              child: Column(

                children: [

                  Container(
                    width: 110,
                    height: 110,

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.blue
                              .shade50,

                      borderRadius:
                          BorderRadius
                              .circular(
                                  25),
                    ),

                    child: const Icon(
                      Icons.hotel,
                      size: 60,
                      color:
                          Colors.blue,
                    ),
                  ),

                  const SizedBox(
                      height: 20),

                  const Text(
                    "CupsStay",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 8),

                  const Text(
                    "Book Your Dream Stay",
                    style: TextStyle(
                      color:
                          Colors.grey,
                    ),
                  ),

                  const SizedBox(
                      height: 40),

                  TextFormField(
                    controller:
                        emailController,

                    keyboardType:
                        TextInputType
                            .emailAddress,

                    decoration:
                        InputDecoration(
                      labelText:
                          "Email",

                      prefixIcon:
                          const Icon(
                        Icons.email,
                      ),

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),
                      ),
                    ),

                    validator:
                        (value) {

                      if (value ==
                              null ||
                          value
                              .isEmpty) {
                        return "Email wajib diisi";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(
                      height: 16),

                  TextFormField(
                    controller:
                        passwordController,

                    obscureText:
                        obscurePassword,

                    decoration:
                        InputDecoration(
                      labelText:
                          "Password",

                      prefixIcon:
                          const Icon(
                        Icons.lock,
                      ),

                      suffixIcon:
                          IconButton(
                        icon: Icon(
                          obscurePassword
                              ? Icons
                                  .visibility
                              : Icons
                                  .visibility_off,
                        ),

                        onPressed: () {

                          setState(() {
                            obscurePassword =
                                !obscurePassword;
                          });
                        },
                      ),

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),
                      ),
                    ),

                    validator:
                        (value) {

                      if (value ==
                              null ||
                          value
                              .isEmpty) {
                        return "Password wajib diisi";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(
                      height: 25),

                  SizedBox(

                    width:
                        double.infinity,

                    height: 55,

                    child:
                        ElevatedButton(

                      onPressed:
                          isLoading
                              ? null
                              : login,

                      style:
                          ElevatedButton
                              .styleFrom(
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  12),
                        ),
                      ),

                      child:
                          isLoading

                              ? const SizedBox(
                                  height:
                                      25,
                                  width:
                                      25,

                                  child:
                                      CircularProgressIndicator(),
                                )

                              : const Text(
                                  "Login",
                                  style:
                                      TextStyle(
                                    fontSize:
                                        16,
                                  ),
                                ),
                    ),
                  ),

                  const SizedBox(
                      height: 20),

                  Row(

                    mainAxisAlignment:
                        MainAxisAlignment
                            .center,

                    children: [

                      const Text(
                        "Belum punya akun?",
                      ),

                      TextButton(
                        onPressed: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (_) =>
                                      const RegisterScreen(),
                            ),
                          );
                        },

                        child:
                            const Text(
                          "Daftar",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}