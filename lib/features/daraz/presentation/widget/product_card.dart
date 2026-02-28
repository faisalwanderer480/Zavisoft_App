import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../constants/text_font_style.dart';
import '../../model/product_response_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.cE5E7EB),
        boxShadow: [
          BoxShadow(
            color: AppColors.c000000.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
            child: AspectRatio(
              aspectRatio: 1.1,
              child: Container(
                color: AppColors.cF5F5F5,
                padding: EdgeInsets.all(10.w),
                child: CachedNetworkImage(
                  imageUrl: product.image ?? '',
                  fit: BoxFit.contain,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: AppColors.cE8E8E8,
                    highlightColor: AppColors.cFFFFFF,
                    child: Container(color: AppColors.cE8E8E8),
                  ),
                  errorWidget: (context, url, error) => Icon(
                    Icons.broken_image_outlined,
                    color: AppColors.c9CA3AF,
                    size: 32.sp,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextFontStyle.textStyle12c111827DMSans400,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\$${product.price?.toStringAsFixed(2) ?? '0.00'}',
                        style: TextFontStyle.textStyle16c3A1222DMSans700,
                      ),
                      SizedBox(height: 3.h),
                      Row(
                        children: [
                          RatingBarIndicator(
                            rating: product.rating?.rate ?? 0,
                            itemBuilder: (context, _) => const Icon(
                              Icons.star_rounded,
                              color: AppColors.cFFD700,
                            ),
                            itemCount: 5,
                            itemSize: 11.sp,
                          ),
                          SizedBox(width: 3.w),
                          Text(
                            '(${product.rating?.count ?? 0})',
                            style: TextFontStyle.textStyle12c6B7280DMSans400,
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      Container(
                        width: double.infinity,
                        height: 28.h,
                        decoration: BoxDecoration(
                          color: AppColors.c3A1222,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Center(
                          child: Text(
                            'Add to Cart',
                            style: TextFontStyle.textStyle12cFFFFFFDMSans700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
