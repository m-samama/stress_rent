import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProgressController extends GetxController {
  ValueNotifier<double> progressNotifier =
  ValueNotifier<double>(300.0); //* Set progress manually
}