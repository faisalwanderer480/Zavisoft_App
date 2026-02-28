import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../model/user_response_model.dart';

class UserProfileSheet extends StatelessWidget {
  final UserModel user;

  const UserProfileSheet({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 32.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [






          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.cD1D5DB,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          UIHelper.verticalSpace(20.h),

          Container(
            width: 72.w,
            height: 72.h,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppColors.c3A1222, Color(0xFF6B1C35)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Text(
                user.initials,
                style: TextFontStyle.textStyle24cFFFFFFDMSans700,
              ),
            ),
          ),
          UIHelper.verticalSpace(12.h),




          Text(
            user.fullName.isNotEmpty ? user.fullName : user.username ?? 'User',
            style: TextFontStyle.textStyle18c111827DMSans700,
          ),
          UIHelper.verticalSpace(4.h),
          Text(
            '@${user.username ?? ''}',
            style: TextFontStyle.textStyle14c6B7280DMSans400,
          ),
          UIHelper.verticalSpace(24.h),

          _InfoTile(
            icon: Icons.email_outlined,
            label: 'Email',
            value: user.email ?? 'N/A',
          ),
          _InfoTile(
            icon: Icons.phone_outlined,
            label: 'Phone',
            value: user.phone ?? 'N/A',
          ),
          _InfoTile(
            icon: Icons.location_on_outlined,
            label: 'Address',
            value:
                '${user.address?.street ?? ''}, ${user.address?.city ?? ''}, ${user.address?.zipcode ?? ''}',
          ),

          UIHelper.verticalSpace(24.h),

          InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              width: double.infinity,
              height: 48.h,
              decoration: BoxDecoration(
                color: AppColors.c3A1222,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: Text(
                  'Close',
                  style: TextFontStyle.textStyle16cFFFFFFDMSans700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: AppColors.c3A1222.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, size: 18.sp, color: AppColors.c3A1222),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextFontStyle.textStyle12c6B7280DMSans400),
                Text(
                  value,
                  style: TextFontStyle.textStyle14c111827DMSans400,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
