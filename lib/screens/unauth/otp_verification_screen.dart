import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_in/components/button_component.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _otpControllers =
      List.generate(6, (_) => TextEditingController());

  bool _showError = false;
  bool _isButtonEnabled = false;

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // ✅ OTP Box Widget
  Widget _buildOtpBox(int index) {
    return SizedBox(
      width: 45,
      height: 60,
      child: TextField(
        controller: _otpControllers[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        decoration: const InputDecoration(
          counterText: "",
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black54, width: 2),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
        ),
        onChanged: (value) {
          // ❌ Error hide on any change
          if (_showError) {
            setState(() => _showError = false);
          }

          // Move next
          if (value.isNotEmpty && index < 5) {
            FocusScope.of(context).nextFocus();
          }

          // Move previous on backspace
          if (value.isEmpty && index > 0) {
            FocusScope.of(context).previousFocus();
          }

          // Check OTP filled or not
          _checkOtpFilled();
        },
      ),
    );
  }

  // ✅ Check if 6 digits entered
  void _checkOtpFilled() {
    String otp = _otpControllers.map((c) => c.text).join();
    bool allFilled = otp.length == 6;

    if (allFilled) {
      // Auto submit OTP
      FocusScope.of(context).unfocus(); // hide keyboard
      _verifyOtp(otp);
    }

    setState(() {
      _isButtonEnabled = allFilled;
    });
  }

  // ✅ OTP verify function
  void _verifyOtp(String otp) {
    // Dummy verification
    if (otp == "123456") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("OTP Verified Successfully!")),
      );
    } else {
      setState(() {
        _showError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: SvgPicture.asset(
          'assets/svg/logo.svg',
          height: 60,
        ),
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'OTP Verification',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ✅ OTP Boxes Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(6, (index) => _buildOtpBox(index)),
                    ),

                    const SizedBox(height: 12),

                    if (_showError)
                      const Text(
                        "Invalid OTP, please try again",
                        style: TextStyle(color: Colors.red, fontSize: 14),
                      ),

                    const SizedBox(height: 25),

                    // ✅ Verify Button (auto disabled)
                    CustomButton(
                      text: "Verify",
                      onPressed: _isButtonEnabled
                          ? () {
                              final otp =
                                  _otpControllers.map((c) => c.text).join();
                              _verifyOtp(otp);
                            }
                          : null, // disabled when OTP not filled
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}