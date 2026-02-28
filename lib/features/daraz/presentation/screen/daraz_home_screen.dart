import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../api_access.dart';
import '../../../../common_widgets/waiting_widget.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../model/product_response_model.dart';
import '../../model/user_response_model.dart';
import '../widget/product_card.dart';
import '../widget/shimmer_product_grid.dart';
import '../widget/user_profile_sheet.dart';

class TabItem {
  final String label;
  final String category;
  const TabItem({required this.label, required this.category});
}

const List<TabItem> tabList = [
  TabItem(label: 'Electronics', category: 'electronics'),
  TabItem(label: 'Jewelery', category: 'jewelery'),
  TabItem(label: "Men's", category: "men's clothing"),
];

class PinnedTabDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  const PinnedTabDelegate({required this.tabBar});

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Material(
      color: AppColors.cFFFFFF,
      elevation: overlapsContent ? 2 : 0,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(PinnedTabDelegate old) => tabBar != old.tabBar;
}

class DarazHomeScreen extends StatefulWidget {
  const DarazHomeScreen({super.key});

  @override
  State<DarazHomeScreen> createState() => _DarazHomeScreenState();
}

class _DarazHomeScreenState extends State<DarazHomeScreen>
    with TickerProviderStateMixin {
  late TabController tabCtrl;
  late PageController pageCtrl;

  bool isTabAnimating = false;

  @override
  void initState() {
    super.initState();

    tabCtrl = TabController(length: tabList.length, vsync: this);
    pageCtrl = PageController();

    tabCtrl.addListener(() {
      if (isTabAnimating || !tabCtrl.indexIsChanging) return;
      isTabAnimating = true;
      pageCtrl
          .animateToPage(
            tabCtrl.index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          )
          .then((_) => isTabAnimating = false);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getElectronicsRxObj.getProducts('electronics');
      getJeweleryRxObj.getProducts('jewelery');
      getMensClothingRxObj.getProducts("men's clothing");
      getUserProfileRxObj.getUserProfile(1);
    });
  }

  @override
  void dispose() {
    tabCtrl.dispose();
    pageCtrl.dispose();
    super.dispose();
  }

  Future<void> refreshCurrentTab() async {
    final category = tabList[tabCtrl.index].category;
    switch (category) {
      case 'electronics':
        await getElectronicsRxObj.getProducts('electronics');
        break;
      case 'jewelery':
        await getJeweleryRxObj.getProducts('jewelery');
        break;
      default:
        await getMensClothingRxObj.getProducts("men's clothing");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: RefreshIndicator(
        color: AppColors.c3A1222,
        onRefresh: refreshCurrentTab,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            buildHeader(),
            buildStickyTabBar(),
            buildTabContent(),
          ],
        ),
      ),
    );
  }

  SliverAppBar buildHeader() {
    return SliverAppBar(
      expandedHeight: 185.h,
      pinned: false,
      floating: false,
      snap: false,
      backgroundColor: AppColors.c3A1222,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        background: HomeBanner(onAvatarTap: showUserProfile),
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: Container(
          color: AppColors.c3A1222,
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 10.h),
          child: const HomeSearchBar(),
        ),
      ),
    );
  }

  SliverPersistentHeader buildStickyTabBar() {
    return SliverPersistentHeader(
      pinned: true,
      delegate: PinnedTabDelegate(
        tabBar: TabBar(
          controller: tabCtrl,
          labelColor: AppColors.c3A1222,
          unselectedLabelColor: AppColors.c6B7280,
          indicatorColor: AppColors.c3A1222,
          indicatorWeight: 2.5,
          labelStyle: TextFontStyle.textStyle14c3A1222DMSans700,
          unselectedLabelStyle: TextFontStyle.textStyle14c6B7280DMSans400,
          tabs: tabList.map((t) => Tab(text: t.label)).toList(),
        ),
      ),
    );
  }

  SliverFillRemaining buildTabContent() {
    return SliverFillRemaining(
      hasScrollBody: true,
      child: PageView.builder(
        controller: pageCtrl,
        // ClampingScrollPhysics = only intercepts horizontal swipes
        // vertical gestures pass through to CustomScrollView above
        physics: const ClampingScrollPhysics(),
        itemCount: tabList.length,
        onPageChanged: (index) {
          // when user swipes → sync the tab indicator
          if (!isTabAnimating) {
            isTabAnimating = true;
            tabCtrl.animateTo(index);
            Future.delayed(
              const Duration(milliseconds: 350),
              () => isTabAnimating = false,
            );
          }
        },
        itemBuilder: (context, index) {
          return TabProductView(tab: tabList[index]);
        },
      ),
    );
  }

  void showUserProfile() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return StreamBuilder(
          stream: getUserProfileRxObj.fileData,
          builder: (context, snapshot) {
            if (!snapshot.hasData || snapshot.data == null) {
              return Container(
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24.r)),
                ),
                padding: EdgeInsets.all(48.w),
                child: const Center(child: WaitingWidget()),
              );
            }
            final user = UserModel.fromJson(
                Map<String, dynamic>.from(snapshot.data as Map));
            return UserProfileSheet(user: user);
          },
        );
      },
    );
  }
}

class HomeBanner extends StatelessWidget {
  final VoidCallback onAvatarTap;

  const HomeBanner({super.key, required this.onAvatarTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.c3A1222, Color(0xFF6B1C35)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40.w,
            top: -40.h,
            child: Container(
              width: 180.w,
              height: 180.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.cFFFFFF.withValues(alpha: 0.06),
              ),
            ),
          ),
          Positioned(
            left: -30.w,
            bottom: 30.h,
            child: Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.cFFFFFF.withValues(alpha: 0.04),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 56.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.shopping_bag_rounded,
                          color: AppColors.cFFFFFF, size: 22.sp),
                      UIHelper.horizontalSpace(6.w),
                      Text(
                        'Daraz',
                        style: TextFontStyle.textStyle20cFFFFFFDMSans700,
                      ),
                      const Spacer(),
                      BannerIconButton(
                        icon: Icons.notifications_none_rounded,
                        badgeCount: 2,
                        onTap: () {},
                      ),
                      UIHelper.horizontalSpace(8.w),
                      BannerIconButton(
                        icon: Icons.shopping_cart_outlined,
                        badgeCount: 3,
                        onTap: () {},
                      ),
                      UIHelper.horizontalSpace(8.w),
                      StreamBuilder(
                        stream: getUserProfileRxObj.fileData,
                        builder: (context, snapshot) {
                          String initials = '?';
                          if (snapshot.hasData && snapshot.data != null) {
                            final user = UserModel.fromJson(
                                Map<String, dynamic>.from(
                                    snapshot.data as Map));
                            initials = user.initials;
                          }
                          return GestureDetector(
                            onTap: onAvatarTap,
                            child: CircleAvatar(
                              radius: 17.r,
                              backgroundColor:
                                  AppColors.cFFFFFF.withValues(alpha: 0.2),
                              child: Text(
                                initials,
                                style:
                                    TextFontStyle.textStyle14cFFFFFFDMSans700,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(14.h),
                  Text(
                    'Mega Sale 🔥',
                    style: TextFontStyle.textStyle24cFFFFFFDMSans700,
                  ),
                  UIHelper.verticalSpace(3.h),
                  Text(
                    'Up to 70% off on top brands',
                    style: TextFontStyle.textStyle14cFFFFFFDMSans400.copyWith(
                        color: AppColors.cFFFFFF.withValues(alpha: 0.8)),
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

class BannerIconButton extends StatelessWidget {
  final IconData icon;
  final int badgeCount;
  final VoidCallback onTap;

  const BannerIconButton({
    super.key,
    required this.icon,
    required this.badgeCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 34.w,
            height: 34.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cFFFFFF.withValues(alpha: 0.15),
            ),
            child: Icon(icon, color: AppColors.cFFFFFF, size: 18.sp),
          ),
          if (badgeCount > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 14.w,
                height: 14.h,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.cFFD700,
                ),
                child: Center(
                  child: Text(
                    '$badgeCount',
                    style: TextStyle(
                      fontSize: 8.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.c3A1222,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          UIHelper.horizontalSpace(12.w),
          Icon(Icons.search_rounded, color: AppColors.c9CA3AF, size: 18.sp),
          UIHelper.horizontalSpace(8.w),
          Text(
            'Search products, brands...',
            style: TextFontStyle.textStyle14c9CA3AFDMSans400,
          ),
        ],
      ),
    );
  }
}

class TabProductView extends StatelessWidget {
  final TabItem tab;

  const TabProductView({super.key, required this.tab});

  @override
  Widget build(BuildContext context) {
    final stream = switch (tab.category) {
      'electronics' => getElectronicsRxObj.fileData,
      'jewelery' => getJeweleryRxObj.fileData,
      _ => getMensClothingRxObj.fileData,
    };

    return StreamBuilder(
      stream: stream,
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data == null) {
          return const ShimmerProductGrid();
        }

        if (snapshot.hasError) {
          return ProductErrorState(onRetry: () => loadProducts(tab.category));
        }

        final rawData = Map<String, dynamic>.from(snapshot.data as Map);
        final dataList = (rawData['data'] as List<dynamic>?) ?? [];

        if (dataList.isEmpty) {
          return const ProductEmptyState();
        }

        final products = dataList
            .map((e) =>
                ProductModel.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();

        return GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.only(
            left: 12.w,
            right: 12.w,
            top: 12.h,
            bottom: 24.h,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12.h,
            crossAxisSpacing: 12.w,
            childAspectRatio: 0.54,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        );
      },
    );
  }

  void loadProducts(String category) {
    switch (category) {
      case 'electronics':
        getElectronicsRxObj.getProducts('electronics');
        break;
      case 'jewelery':
        getJeweleryRxObj.getProducts('jewelery');
        break;
      default:
        getMensClothingRxObj.getProducts("men's clothing");
    }
  }
}

class ProductErrorState extends StatelessWidget {
  final VoidCallback onRetry;

  const ProductErrorState({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.wifi_off_rounded, color: AppColors.c9CA3AF, size: 48.sp),
          UIHelper.verticalSpace(12.h),
          Text(
            'Failed to load products',
            style: TextFontStyle.textStyle14c6B7280DMSans400,
          ),
          UIHelper.verticalSpace(16.h),
          GestureDetector(
            onTap: onRetry,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: AppColors.c3A1222,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                'Retry',
                style: TextFontStyle.textStyle14cFFFFFFDMSans700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductEmptyState extends StatelessWidget {
  const ProductEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_rounded, color: AppColors.c9CA3AF, size: 48.sp),
          UIHelper.verticalSpace(12.h),
          Text(
            'No products found',
            style: TextFontStyle.textStyle14c6B7280DMSans400,
          ),
        ],
      ),
    );
  }
}
