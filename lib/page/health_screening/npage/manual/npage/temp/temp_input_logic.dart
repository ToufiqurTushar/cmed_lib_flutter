import 'package:cmed_lib_flutter/common/api/api_url.dart';
import 'package:cmed_lib_flutter/common/app_uid_config.dart';
import 'package:cmed_lib_flutter/page/health_screening/dto/measurement_dto.dart';
import 'package:cmed_lib_flutter/page/health_screening/repository/screening_report_repository.dart';
import 'package:cmed_lib_flutter/common/base/base_logic.dart';
import 'package:cmed_lib_flutter/common/helper/utils.dart';
import 'package:cmed_lib_flutter/page/health_screening/constant/measurementconstants.dart';
import 'package:flutter_rapid/flutter_rapid.dart';

import '../../../../dto/screening_report_result_details_argument.dart';
import '../../../../measurement_view_arg.dart';

class TempInputLogic extends BaseLogic {
  final ScreeningReportRepository repository;

  TempInputLogic({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController dateController;
  late TextEditingController temperatureEditTextController;

  var temperatureUnit = TemperatureUnit.FAHRENHEIT.name.obs;

  var screeningReport = MeasurementDTO().obs;
  bool isNestedRoute = false;
  bool isThemeV2 = false;

  @override
  void onInit() {
    super.onInit();
    dateController = TextEditingController();
    temperatureEditTextController = TextEditingController();
    isNestedRoute = Get.arguments is MeasurementViewArg? (Get.arguments as MeasurementViewArg).isNestedRoute??false : false;
    isThemeV2 = Get.arguments is MeasurementViewArg? (Get.arguments as MeasurementViewArg).isThemeV2??false : false;

  }

  String? validateTemperatureInput(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value),
            temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name
                ? MeasurementConstant.MAX_TEMPERATURE_F
                : MeasurementConstant.MAX_TEMPERATURE_C) ||
        GetUtils.isLowerThan(
            double.parse(value),
            temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name
                ? MeasurementConstant.MIN_TEMPERATURE_F
                : MeasurementConstant.MIN_TEMPERATURE_C)) {
      final isFahrenheit = temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name;
      return '@error (\u2066@min-@max\u2069)'.trParams({
        'error': 'error_message_invalid_range'.tr,
        'min': (isFahrenheit
                ? MeasurementConstant.MIN_TEMPERATURE_F
                : MeasurementConstant.MIN_TEMPERATURE_C)
            .trDigits,
        'max': (isFahrenheit
                ? MeasurementConstant.MAX_TEMPERATURE_F
                : MeasurementConstant.MAX_TEMPERATURE_C)
            .trDigits,
      });
    }
    return null;
  }

  bool isValidInput() {
    return screeningReportFormKey.currentState!.validate();
  }

  String getInputText() {
    String text = "${'label_body_temp'.tr}: ${temperatureEditTextController.text}";
    if(temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name) {
      return "$text°F";
    } else {
      return "$text°C";
    }
  }

  void sendMeasurement() {
    if (isLoading.isTrue) return;
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: customer.value.userId,
        measurementTypeCodeId: MeasurementType.TEMP.value,
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        inputs: {
          TemperatureAttribute.TEMP.name: double.parse(temperatureUnit.value ==
                  TemperatureUnit.FAHRENHEIT.name
              ? temperatureEditTextController.text
              : getTemperatureInFahrenheit(temperatureEditTextController.text)),
        });


    repository.sendData(AppUidConfig.getPreviewOrPostMeasurementUrl(), (measurement).toJson()).then((value) {
      isLoading.value = false;
      if (value != null) {
        measurement.result = value.result;
        screeningReport.value = value;
        updateMeasurementAndNavigate(measurement);
      }
    });
  }

  updateMeasurementAndNavigate(measurement) {
    Get.offNamed('/screening_report_result_details', arguments: [
      ScreeningReportResultDetailsArgument(
          screeningReport: screeningReport.value, isAuto: false, measurementsWithResult: [measurement],isNestedRoute: isNestedRoute
      )
    ], id: isNestedRoute? 1: null);
  }

  @override
  void onClose() {
    super.onClose();
    dateController.dispose();
    temperatureEditTextController.dispose();
  }

  toggleTemperatureUnitWithValue() {
    final text = temperatureEditTextController.text.trim();
    if (text.isEmpty) {
      toggleUnit();
      return;
    }

    final doubleValue = double.tryParse(text);
    if (doubleValue == null) {
      toggleUnit();
      return;
    }

    if (temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name) {
      temperatureUnit.value = TemperatureUnit.CELSIUS.name;
      var value = ((doubleValue - 32) * 5) / 9;
      temperatureEditTextController.text =
          value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
    } else {
      temperatureUnit.value = TemperatureUnit.FAHRENHEIT.name;
      temperatureEditTextController.text =
          getTemperatureInFahrenheit(text);
    }
    debugPrint(temperatureEditTextController.text.toString());
  }

  void toggleUnit() {
    if (temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name) {
      temperatureUnit.value = TemperatureUnit.CELSIUS.name;
    } else {
      temperatureUnit.value = TemperatureUnit.FAHRENHEIT.name;
    }
  }

  String getTemperatureInFahrenheit(String text) {
    final doubleValue = double.tryParse(text);
    if (doubleValue == null) return "0";
    var value = ((doubleValue * 9) / 5) + 32;
    return value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1);
  }

}
