import 'package:cmed_lib_flutter/common/api/api_url.dart';
import 'package:cmed_lib_flutter/common/app_uid_config.dart';
import 'package:cmed_lib_flutter/common/helper/toast_utils.dart';
import 'package:cmed_lib_flutter/common/helper/utils.dart';
import 'package:cmed_lib_flutter/page/health_screening/dto/measurement_dto.dart';
import 'package:cmed_lib_flutter/page/health_screening/repository/screening_report_repository.dart';
import 'package:cmed_lib_flutter/page/health_screening/constant/measurementconstants.dart';
import 'package:cmed_lib_flutter/common/dto/master_data_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rapid/flutter_rapid.dart';

import 'package:cmed_lib_flutter/common/base/base_logic.dart';

import '../../../../../../common/helper/double_extension.dart';
import '../../../../dto/request_bundle_measurement_dto.dart';
import '../../../../dto/screening_report_result_details_argument.dart';
import '../../../../measurement_view_arg.dart';

class BloodGlucoseInputLogic extends BaseLogic {
  dynamic argumentData = Get.arguments;
  final ScreeningReportRepository repository;

  var tag = MasterDataDTO().obs;

  BloodGlucoseInputLogic({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController dateController;
  late TextEditingController bloodGlucoseEditTextController;

  var screeningReport = MeasurementDTO().obs;

  List<MasterDataDTO> glucoseUnit = [
    MasterDataDTO(labelEn: 'mg/dL'),
    MasterDataDTO(labelEn: 'mmol/L'),
  ];

  var selectedGlucoseMasterData = MasterDataDTO(labelEn: 'mg/dL').obs;

  String selectedGlucoseUnit = 'mg/dL';
  bool isNestedRoute = false;


  @override
  void onInit() {
    super.onInit();
    dateController = TextEditingController();
    bloodGlucoseEditTextController = TextEditingController();
    isNestedRoute = Get.arguments is MeasurementViewArg? (Get.arguments as MeasurementViewArg).isNestedRoute??false : false;
    tag.value = Get.arguments is MeasurementViewArg? (Get.arguments as MeasurementViewArg).masterDataDTO??MasterDataDTO() : MasterDataDTO();
    debugPrint(tag.value.toString());
  }

  String? validateGlucoseInput(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(double.parse(value), getMaxGlucoseValue()) ||
        GetUtils.isLowerThan(double.parse(value), getMinGlucoseValue())) {
      return '@error (\u2066@min-@max\u2069)'.trParams({
        'error': 'error_message_invalid_range'.tr,
        'min': getMinGlucoseValue().trDigits,
        'max': getMaxGlucoseValue().trDigits,
      });
    }
    return null;
  }

  bool isValidInput() {
    return screeningReportFormKey.currentState!.validate();
  }

  String getInputText() {
    return "${'label_time_period'.tr}: ${Utils.isLocaleBn() ? tag.value.labelBn : tag.value.labelEn} \n${'label_blood_glucose'.tr}: ${bloodGlucoseEditTextController.text} ${AppUidConfig.getGlucoseLabelHint('input_hint_glucose_mmol_dl'.tr)}";
  }


  void sendMeasurement() {
    if (isLoading.isTrue) return;
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: customer.value.userId,
        measurementTypeCodeId: MeasurementType.BLOOD_SUGAR.value,
        tag: getMeasurementTag(),
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BloodGlucoseAttribute.SUGAR.name: _getGlucoseUnit(bloodGlucoseEditTextController.value.text),
        });

    var json = measurement.toJson().toString();
    debugPrint(json);



    bool useBundleMeasuementApi = false;
    bool useMeasuementApi = false;
    String url = ApiUrl.addMeasurementUrl();
    var requestMeasurementData = measurement.toJson();
    if(AppUidConfig.isCmedUserApp || AppUidConfig.isI4WeMemberApp) {
      useBundleMeasuementApi = true;
      url = AppUidConfig.getMeasurementBundleUrl();
      requestMeasurementData = RequestBundleMeasurementDto(
          userId: customer.value.userId,
          bundlesMeasurements: [measurement]
      ).toJson();
    } else if(AppUidConfig.isCmedAgentApp || AppUidConfig.isI4WeAgentApp) {
      useMeasuementApi = true;
      url = ApiUrl.previewMeasurementUrl();
      requestMeasurementData = measurement.toJson();
    }

    isLoading.value = true;
    httpProvider.POST(url, requestMeasurementData).then((response) {
      isLoading.value = false;
      if(response.isOk) {
        if(useBundleMeasuementApi) {
          final value = RequestBundleMeasurementDto.fromJson(response.body);
          measurement.result = value.bundlesMeasurements?.first.result;
          measurement.inputsWithUnit = value.bundlesMeasurements?.first.inputsWithUnit;
          screeningReport.value = value.bundlesMeasurements!.first;
        } else {
          final value = MeasurementDTO.fromJson(response.body);
          measurement.result = value.result;
          measurement.inputsWithUnit = value.inputsWithUnit;
          screeningReport.value = value;
        }
        updateMeasurementAndNavigate(measurement);
      } else {
        ShowToast.error(response.body.toString());
      }
    });
  }

  double _getGlucoseUnit(String value) {
    var glucoseValue = double.parse(value);
    glucoseValue =  selectedGlucoseUnit == 'mg/dL'
        ? (glucoseValue / 18.016)
        : glucoseValue;
    RLog.error("glucoseValue $glucoseValue");
    glucoseValue = glucoseValue.roundDouble(2);
    RLog.error("glucoseValue $glucoseValue");
    return glucoseValue;

  }

  updateMeasurementAndNavigate(measurement){
    String route = '/screening_report_result_details';
      Get.offNamed(route, arguments: [
        ScreeningReportResultDetailsArgument(
            screeningReport: screeningReport.value, isAuto: false, measurementsWithResult: [measurement], isNestedRoute: isNestedRoute
        )
      ],id: isNestedRoute? 1: null);
  }

  @override
  void onClose() {
    super.onClose();
    dateController.dispose();
    bloodGlucoseEditTextController.dispose();
  }

  num getMaxGlucoseValue() {
    bool isUnitMgPerDL = selectedGlucoseUnit == 'mg/dL';
    return MeasurementConstant.MAX_GLUCOSE_LIMIT(isUnitMgPerDL:isUnitMgPerDL, isI4weApp: AppUidConfig.isI4WeApp);
    // if (tag.value.id == GlucoseTag.OGTT.tagId) {
    //   return selectedGlucoseUnit == 'mg/dL'? 900 : MeasurementConstant.MAX_GLUCOSE_OGTT;
    // } else {
    //   return selectedGlucoseUnit == 'mg/dL'? 900 : MeasurementConstant.MAX_GLUCOSE;
    // }
  }

  num getMinGlucoseValue() {
    if (tag.value.id == GlucoseTag.OGTT.tagId) {
      return MeasurementConstant.MIN_GLUCOSE_OGTT;
    } else {
      return MeasurementConstant.MIN_GLUCOSE;
    }
  }

  String getMeasurementTag() {
    if (tag.value.id == GlucoseTag.OGTT.tagId) {
      return GlucoseTag.OGTT.name;
    } else if (tag.value.id == GlucoseTag.FASTING.tagId) {
      return GlucoseTag.FASTING.name;
    } else if (tag.value.id == GlucoseTag.RANDOM.tagId) {
      return GlucoseTag.RANDOM.name;
    } else if (tag.value.id == GlucoseTag.TWO_HR_AFB.tagId) {
      return GlucoseTag.TWO_HR_AFB.name;
    } else {
      return GlucoseTag.RANDOM.name;
    }
  }
}
