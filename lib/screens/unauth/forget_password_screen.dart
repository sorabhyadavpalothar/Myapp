import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_in/components/button_component.dart';
import 'package:sign_in/components/textfield_component.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _showError = false;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_validateEmail);
  }

  void _validateEmail() {
    final email = _emailController.text.trim();
    bool isValid = email.contains('@');

    setState(() {
      _isButtonEnabled = isValid;
      if (_showError) _showError = false;
    });
  }

  void _resetPassword() {
    final email = _emailController.text.trim();

    if (email == "test@gmail.com") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password reset link sent!")),
      );
    } else {
      setState(() {
        _showError = true;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: SvgPicture.asset('assets/svg/logo.svg', height: 60),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Transform.translate(
          offset: const Offset(0, -20),
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Forget Password',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87)),
                const SizedBox(height: 20),
                CustomTextField(
                  controller: _emailController,
                  label: 'Email',
                  hint: 'example@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                if (_showError)
                  const Text("Invalid email address",
                      style: TextStyle(color: Colors.red, fontSize: 14)),
                const SizedBox(height: 12),
                CustomButton(
                  text: "Reset Password",
                  onPressed: _isButtonEnabled ? _resetPassword : () {},
                  backgroundColor: _isButtonEnabled
                      ? Colors.black
                      : Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}