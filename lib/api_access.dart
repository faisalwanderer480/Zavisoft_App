import 'package:rxdart/rxdart.dart';
import 'features/daraz/data/rx_post_login/rx.dart';
import 'features/daraz/data/rx_get_products/rx.dart';
import 'features/daraz/data/rx_get_categories/rx.dart';
import 'features/daraz/data/rx_get_user_profile/rx.dart';

PostLoginRx postLoginRxObj =
    PostLoginRx(empty: {}, dataFetcher: BehaviorSubject<Map>());


GetProductsRx getElectronicsRxObj =
    GetProductsRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetProductsRx getJeweleryRxObj =
    GetProductsRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetProductsRx getMensClothingRxObj =
    GetProductsRx(empty: {}, dataFetcher: BehaviorSubject<Map>());


GetCategoriesRx getCategoriesRxObj =
    GetCategoriesRx(empty: {}, dataFetcher: BehaviorSubject<Map>());


GetUserProfileRx getUserProfileRxObj =
    GetUserProfileRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
