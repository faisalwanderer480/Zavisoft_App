import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../api_access.dart';
import '../../../../common_widgets/waiting_widget.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController(text: 'mor_2314');
  final _passwordCtrl = TextEditingController(text: '83r5^_');
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final success = await postLoginRxObj.postLogin(
      username: _usernameCtrl.text.trim(),
      password: _passwordCtrl.text.trim(),
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (success) {
      NavigationService.navigateToReplacement(Routes.darazHomeScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                UIHelper.verticalSpace(60.h),

            
                Container(
                  width: 80.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [AppColors.c3A1222, Color(0xFF6B1C35)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.c3A1222.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.shopping_bag_rounded,
                    color: AppColors.cFFFFFF,
                    size: 36.sp,
                  ),
                ),

                UIHelper.verticalSpace(20.h),

                Text(
                  'Daraz',
                  style: TextFontStyle.textStyle24c111827DMSans700,
                ),
                UIHelper.verticalSpace(6.h),
                Text(
                  'Sign in to continue shopping',
                  style: TextFontStyle.textStyle14c6B7280DMSans400,
                ),

                UIHelper.verticalSpace(48.h),

             
                Container(
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    color: AppColors.cFFFFFF,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(color: AppColors.cE5E7EB),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.c000000.withValues(alpha: 0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
      
                      Text('Username',
                          style: TextFontStyle.textStyle14c111827DMSans700),
                      UIHelper.verticalSpace(8.h),
                      _buildTextField(
                        controller: _usernameCtrl,
                        hint: 'Enter your username',
                        icon: Icons.person_outline_rounded,
                        validator: (v) => (v == null || v.isEmpty)
                            ? 'Username is required'
                            : null,
                      ),

                      UIHelper.verticalSpace(16.h),

                      Text('Password',
                          style: TextFontStyle.textStyle14c111827DMSans700),
                      UIHelper.verticalSpace(8.h),
                      _buildTextField(
                        controller: _passwordCtrl,
                        hint: 'Enter your password',
                        icon: Icons.lock_outline_rounded,
                        obscure: _obscurePassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.c9CA3AF,
                            size: 20.sp,
                          ),
                          onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                        ),
                        validator: (v) => (v == null || v.isEmpty)
                            ? 'Password is required'
                            : null,
                      ),

                      UIHelper.verticalSpace(24.h),

 
                      InkWell(
                        onTap: _isLoading ? null : _onLogin,
                        borderRadius: BorderRadius.circular(12.r),
                        child: Container(
                          width: double.infinity,
                          height: 52.h,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.c3A1222, Color(0xFF6B1C35)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.c3A1222.withValues(alpha: 0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Center(
                            child: _isLoading
                                ? const WaitingWidget()
                                : Text(
                                    'Sign In',
                                    style: TextFontStyle
                                        .textStyle16cFFFFFFDMSans700,
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                UIHelper.verticalSpace(20.h),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: 16.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    color: AppColors.cFEF3C7,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.info_outline_rounded,
                          color: const Color(0xFFD97706), size: 16.sp),
                      SizedBox(width: 8.w),
                      Text(
                        'Demo: mor_2314 / 83r5^_',
                        style: TextFontStyle.textStyle12c6B7280DMSans400
                            .copyWith(color: const Color(0xFF92400E)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      style: TextFontStyle.textStyle14c111827DMSans400,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextFontStyle.textStyle14c9CA3AFDMSans400,
        prefixIcon: Icon(icon, color: AppColors.c9CA3AF, size: 20.sp),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: AppColors.cF5F5F5,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.c3A1222, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.cF44336),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: const BorderSide(color: AppColors.cF44336),
        ),
        contentPadding:
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      ),
    );
  }
}
