import 'package:cmed_lib_flutter/common/api/api_url.dart';
import 'package:cmed_lib_flutter/common/app_uid_config.dart';
import 'package:cmed_lib_flutter/page/health_screening/dto/measurement_dto.dart';
import 'package:cmed_lib_flutter/page/health_screening/repository/screening_report_repository.dart';
import 'package:cmed_lib_flutter/page/health_screening/constant/measurementconstants.dart';
import 'package:cmed_lib_flutter/common/base/base_logic.dart';
import 'package:cmed_lib_flutter/common/helper/utils.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:cmed_lib_flutter/page/health_screening/measurement_view_arg.dart';
import '../../../../../../common/helper/toast_utils.dart';
import '../../../../dto/request_bundle_measurement_dto.dart';
import '../../../../dto/screening_report_result_details_argument.dart';

class BpInputLogic extends BaseLogic {
  final ScreeningReportRepository repository;

  BpInputLogic({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController dateController;
  late TextEditingController systolicController;
  late TextEditingController diastolicController;
  late TextEditingController pulseController;

  var screeningReport = MeasurementDTO().obs;

  bool isNestedRoute = false;
  bool isThemeV2 = false;


  @override
  void onInit() {
    super.onInit();
    dateController = TextEditingController();
    systolicController = TextEditingController();
    diastolicController = TextEditingController();
    pulseController = TextEditingController();
    print("Get.arguments: ${Get.arguments}");
    isNestedRoute = Get.arguments is MeasurementViewArg? (Get.arguments as MeasurementViewArg).isNestedRoute??false : false;
    isThemeV2 = Get.arguments is MeasurementViewArg? (Get.arguments as MeasurementViewArg).isThemeV2??false : false;
  }

  String? validateSystolic(String value) {
    if (!value.isNum){
      return '@error (\u2066@min-@max\u2069)'.trParams({
        'error': 'error_message_invalid_range'.tr,
        'min': MeasurementConstant.MIN_SYSTOLIC.trDigits,
        'max': MeasurementConstant.MAX_SYSTOLIC.trDigits,
      });
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.MAX_SYSTOLIC) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.MIN_SYSTOLIC)) {
      return '@error (\u2066@min-@max\u2069)'.trParams({
        'error': 'error_message_invalid_range'.tr,
        'min': MeasurementConstant.MIN_SYSTOLIC.trDigits,
        'max': MeasurementConstant.MAX_SYSTOLIC.trDigits,
      });
    }
    if (diastolicController.value.text.isBlank == false && GetUtils.isNum(diastolicController.value.text) &&
        (GetUtils.isEqual(double.parse(value),
                double.parse(diastolicController.value.text)) ||
            GetUtils.isLowerThan(double.parse(value),
                double.parse(diastolicController.value.text)))) {
      return 'error_systolic_is_equal_or_less_than_diastolic'.tr;
    }
    return null;
  }

  String? validateDiastolic(String value) {
    if (!value.isNum){
      return '@error (\u2066@min-@max\u2069)'.trParams({
        'error': 'error_message_invalid_range'.tr,
        'min': MeasurementConstant.MIN_DIASTOLIC.trDigits,
        'max': MeasurementConstant.MAX_DIASTOLIC.trDigits,
      });
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.MAX_DIASTOLIC) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.MIN_DIASTOLIC)) {
      return '@error (\u2066@min-@max\u2069)'.trParams({
        'error': 'error_message_invalid_range'.tr,
        'min': MeasurementConstant.MIN_DIASTOLIC.trDigits,
        'max': MeasurementConstant.MAX_DIASTOLIC.trDigits,
      });
    }
    if (systolicController.value.text.isBlank == false && GetUtils.isNum(systolicController.value.text) &&
        (GetUtils.isEqual(double.parse(value),
                double.parse(systolicController.value.text)) ||
            GetUtils.isGreaterThan(double.parse(value),
                double.parse(systolicController.value.text)))) {
      return 'error_diastolic_is_equal_or_greater_than_systolic'.tr;
    }
    return null;
  }

  String? validatePulse(String value) {
    if (value.isEmpty) return null;
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.MAX_PULSE) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.MIN_PULSE)) {
      return '@error (\u2066@min-@max\u2069)'.trParams({
        'error': 'error_message_invalid_range'.tr,
        'min': MeasurementConstant.MIN_PULSE.trDigits,
        'max': MeasurementConstant.MAX_PULSE.trDigits,
      });
    }
    return null;
  }

  bool isValidInput() {
    return screeningReportFormKey.currentState!.validate();
  }

  String getInputText() {
    String text =
        "${'label_systolic'.tr}: ${systolicController.text} ${'input_hint_systolic_bp'.tr} \n${'label_diastolic'.tr}: ${diastolicController.text} ${'input_hint_systolic_bp'.tr}";

    if (pulseController.text.isNotEmpty) {
      text += "\n${'label_pulse'.tr}: ${pulseController.text} bpm";
    }

    return text;
  }

  void sendBpAndPulseMeasurement() {

    if (isLoading.isTrue) return;
    
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;


    var BPMeasurement = MeasurementDTO(
        userId: customer.value.userId,
        measurementTypeCodeId: MeasurementType.BP.value,
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BPAttribute.SYSTOLIC.name:
              double.parse(systolicController.value.text),
          BPAttribute.DIASTOLIC.name:
              double.parse(diastolicController.value.text),
        }
    );
    var allMeasurements = [BPMeasurement];

    var pulseMeasurement = MeasurementDTO(
        userId: customer.value.userId,
        measurementTypeCodeId: MeasurementType.PULSE_RATE.value,
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        inputs: {}
    );

    if (pulseController.value.text.isNotEmpty) {
      pulseMeasurement.inputs!.addAll({
        PulseAttribute.PULSE_RATE.name: double.parse(pulseController.value.text)
      });
      allMeasurements = [BPMeasurement, pulseMeasurement];
    }

    bool useBundleMeasuementApi = false;
    bool useMeasuementApi = false;
    String url = ApiUrl.addMeasurementUrl();
    if(AppUidConfig.isCmedUserApp || AppUidConfig.isI4WeMemberApp) {
      useBundleMeasuementApi = true;
      url = AppUidConfig.getMeasurementBundleUrl();
    } else if(AppUidConfig.isCmedAgentApp || AppUidConfig.isI4WeAgentApp) {
      useMeasuementApi = true;
      url = ApiUrl.previewMeasurementUrl();
    }

    isLoading.value = true;
    if(useBundleMeasuementApi) {
      var requestMeasurementData = RequestBundleMeasurementDto(
          userId: customer.value.userId,
          bundlesMeasurements: [BPMeasurement, pulseMeasurement]
      ).toJson();
      httpProvider.POST(url, requestMeasurementData).then((response) {
        isLoading.value = false;
        if(response.isOk) {
          final value = RequestBundleMeasurementDto.fromJson(response.body);
          //bp
          allMeasurements[0].result = value.bundlesMeasurements?.first.result;
          allMeasurements[0].inputsWithUnit = value.bundlesMeasurements?.first.inputsWithUnit;
          screeningReport.value = value.bundlesMeasurements!.first;
          //pulse

          allMeasurements[1].result = value.bundlesMeasurements?[1].result;
          allMeasurements[1].inputsWithUnit = value.bundlesMeasurements?[1].inputsWithUnit;
          screeningReport.value.inputs!.addAll({
            BPAttribute.PULSE.name: double.parse(pulseController.value.text)
          });

          updateMeasurementAndNavigate(allMeasurements);
        } else {
          ShowToast.error(response.body.toString());
        }
      });
    } else if(useMeasuementApi) {
      repository.sendData(url, (BPMeasurement).toJson()).then((bpMeasurementWithResult) {
        isLoading.value = false;
        if (bpMeasurementWithResult != null) {
          screeningReport.value = bpMeasurementWithResult;
          allMeasurements[0].result = bpMeasurementWithResult.result;
          if (pulseController.value.text.isNotEmpty) {
            isLoading.value = true;
            repository.sendData(url, (pulseMeasurement).toJson()).then((pulseMeasurementWithResult) {
              isLoading.value = false;
              allMeasurements[1].result = pulseMeasurementWithResult!.result;
              screeningReport.value.inputs!.addAll({
                BPAttribute.PULSE.name: double.parse(pulseController.value.text)
              });
              updateMeasurementAndNavigate(allMeasurements);
            });
          } else {
            updateMeasurementAndNavigate(allMeasurements);
          }
        }
      });
    }

  }

  updateMeasurementAndNavigate(List<MeasurementDTO> allMeasurements) {
      Get.offNamed('/screening_report_result_details', arguments: [
        ScreeningReportResultDetailsArgument(
            screeningReport: screeningReport.value, isAuto: false, measurementsWithResult: allMeasurements, isNestedRoute: isNestedRoute
        )
      ], id:isNestedRoute? 1: null);
  }

  @override
  void onClose() {
    super.onClose();
    dateController.dispose();
    systolicController.dispose();
    diastolicController.dispose();
    pulseController.dispose();
  }
}
