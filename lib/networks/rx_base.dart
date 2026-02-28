import 'package:rxdart/rxdart.dart';

abstract class RxResponseInt {
  final Map empty;
  final BehaviorSubject dataFetcher;

  RxResponseInt({required this.empty, required this.dataFetcher});

  handleSuccessWithReturn(dynamic data);
  handleErrorWithReturn(dynamic error);
}
