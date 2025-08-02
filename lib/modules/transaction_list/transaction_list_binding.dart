import 'package:get/get.dart';

import 'transaction_list_controller.dart';

class TransactionListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TransactionListController>(() => TransactionListController());
  }
}
