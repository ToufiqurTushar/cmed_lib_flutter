import 'package:cmed_lib_flutter/common/helper/date_utils.dart';
import 'package:cmed_lib_flutter/common/widget/basic_app_bar.dart';
import 'package:cmed_lib_flutter/page/health_screening/repository/screening_report_repository.dart';
import 'package:cmed_lib_flutter/page/health_screening/health_screening_home_i18n.dart';
import 'package:cmed_lib_flutter/page/health_screening/npage/manual/npage/oxygen_saturation/oxygen_saturation_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:get/get.dart';

import 'package:cmed_lib_flutter/common/widget/cmed_birth_date_picker.dart';
import 'package:cmed_lib_flutter/common/widget/cmed_text_field.dart';
import 'package:cmed_lib_flutter/common/widget/cmed_white_elevated_button.dart';
import 'package:cmed_lib_flutter/common/helper/text_utils.dart';

import '../../../../../../common/widget/cmed_primary_elevated_button.dart';
import '../../../../../../common/widget/widget_v2.dart';

class OxygenSaturationInputView extends RapidView<OxygenSaturationLogic> {
  static String routeName = '/oxygen_saturation_input_page';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: widgetV(
        v2: GradientWhiteToPrimary(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: controller.isNestedRoute? null: BasicAppBarV2('label_oxygen_saturation'.tr),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Form(
                  key: controller.screeningReportFormKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Card(
                          shadowColor: Theme.of(context).primaryColor,
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: <Widget>[
                                const SizedBox(
                                  height: 4,
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: Text(
                                    'label_select_date'.tr,
                                    style: CMEDTextUtils.inputTextLabelStyle,
                                  ),
                                ),
                                CMEDBirthDatePicker(
                                  bottomMargin: 12,
                                  title:  controller.dateController.text.isEmpty ? null : CustomDateUtils.formatDatePicker(controller.dateController.text),
                                  isShowCurrentDate: true,
                                  onDateSelect: (DateTime date) {
                                    controller.dateController.text = date.millisecondsSinceEpoch.toString();
                                  },
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Row(
                                  children: [
                                    Padding(
                                      padding:
                                      const EdgeInsets.symmetric(horizontal: 2.0),
                                      child: Text(
                                        'input_label_oxygen_saturation'.tr,
                                        style: CMEDTextUtils.inputTextLabelStyle,
                                      ),
                                    ),
                                    const Text(
                                      ' *',
                                      style: TextStyle(color: Colors.red, fontSize: 14.0),
                                    ),
                                  ],
                                ),
                                CMEDTextField('input_hint_oxygen_saturation'.tr,
                                    autovalidateMode: AutovalidateMode.onUserInteraction,
                                    keyboardType: TextInputType.number,
                                    textEditingController: controller.spo2Controller,
                                    onSaved: (value) {}, onValidator: (value) {
                                      return controller.validateSPO2(value!);
                                    }),
                                const SizedBox(
                                  height: 4,
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'input_label_pulse_rate'.tr,
                                      style: CMEDTextUtils.inputTextLabelStyle,
                                    ),
                                    const Text(
                                      ' *',
                                      style: TextStyle(color: Colors.red, fontSize: 14.0),
                                    ),
                                  ],
                                ),
                                CMEDTextField('input_hint_bpm'.tr,
                                    autovalidateMode: AutovalidateMode.onUserInteraction,
                                    keyboardType: TextInputType.number,
                                    textEditingController: controller.pulseController,
                                    onSaved: (value) {}, onValidator: (value) {
                                      return controller.validatePulse(value!);
                                    }
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 16.0),
                        child: Stack(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: CMEDPrimaryElevatedButton(
                                    'label_enter'.tr,
                                        () => {
                                      if (controller.isValidInput())
                                        controller.sendMeasurement(),
                                      // CMEDDialogs.showDoubleButtonDialog(
                                      //     'label_measurement_store_warning'.tr,
                                      //     bodyText: controller.getInputText(),
                                      //     onPositiveButtonClick: () => {
                                      //       controller.sendMeasurement(),
                                      //     }),
                                    },
                                  ),
                                ),
                              ],
                            ),
                            Obx(() {
                              return Visibility(
                                  visible: controller.isLoading.value,
                                  child:
                                  const Center(child: CircularProgressIndicator()));
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        v1: Scaffold(
          appBar: BasicAppBar('label_oxygen_saturation'.tr, comorbidityCustomer: controller.customer.value),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: controller.screeningReportFormKey,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Card(
                        shadowColor: Theme.of(context).primaryColor,
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: <Widget>[
                              const SizedBox(
                                height: 4,
                              ),
                              Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 2.0),
                                child: Text(
                                  'label_select_date'.tr,
                                  style: CMEDTextUtils.inputTextLabelStyle,
                                ),
                              ),
                              CMEDBirthDatePicker(
                                bottomMargin: 12,
                                title:  controller.dateController.text.isEmpty ? null : CustomDateUtils.formatDatePicker(controller.dateController.text),
                                isShowCurrentDate: true,
                                onDateSelect: (DateTime date) {
                                  controller.dateController.text = date.millisecondsSinceEpoch.toString();
                                },
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              Row(
                                children: [
                                  Padding(
                                    padding:
                                    const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'input_label_oxygen_saturation'.tr,
                                      style: CMEDTextUtils.inputTextLabelStyle,
                                    ),
                                  ),
                                  const Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red, fontSize: 14.0),
                                  ),
                                ],
                              ),
                              CMEDTextField('input_hint_oxygen_saturation'.tr,
                                  autovalidateMode: AutovalidateMode.onUserInteraction,
                                  keyboardType: TextInputType.number,
                                  textEditingController: controller.spo2Controller,
                                  onSaved: (value) {}, onValidator: (value) {
                                    return controller.validateSPO2(value!);
                                  }),
                              const SizedBox(
                                height: 4,
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              Row(
                                children: [
                                  Text(
                                    'input_label_pulse_rate'.tr,
                                    style: CMEDTextUtils.inputTextLabelStyle,
                                  ),
                                  const Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red, fontSize: 14.0),
                                  ),
                                ],
                              ),
                              CMEDTextField('input_hint_bpm'.tr,
                                  autovalidateMode: AutovalidateMode.onUserInteraction,
                                  keyboardType: TextInputType.number,
                                  textEditingController: controller.pulseController,
                                  onSaved: (value) {}, onValidator: (value) {
                                    return controller.validatePulse(value!);
                                  }
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 16.0),
                      child: Stack(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: CMEDWhiteElevatedButton(
                                  'label_enter'.tr,
                                      () => {
                                    if (controller.isValidInput())
                                      controller.sendMeasurement(),
                                    // CMEDDialogs.showDoubleButtonDialog(
                                    //     'label_measurement_store_warning'.tr,
                                    //     bodyText: controller.getInputText(),
                                    //     onPositiveButtonClick: () => {
                                    //       controller.sendMeasurement(),
                                    //     }),
                                  },
                                ),
                              ),
                            ],
                          ),
                          Obx(() {
                            return Visibility(
                                visible: controller.isLoading.value,
                                child:
                                const Center(child: CircularProgressIndicator()));
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Map<String, Map<String, String>> getI18n() {
    return {
      "en_US": {
        "Normal": "Normal",
        "Healthy": "Healthy",
        "Oxygen saturation level is NORMAL.": "Oxygen saturation level is NORMAL.",
        "Low": "Low",
        "High Risk": "High Risk",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "Oxygen saturation level is LOW, please consult doctor for evaluation.",
        "Very low": "Very low",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately."
      },
      "bn_BD": {
        "Normal": "স্বাভাবিক",
        "Healthy": "ঝুকিমুক্ত",
        "Oxygen saturation level is NORMAL.": "স্বাভাবিক অক্সিজেন মাত্রা। নিয়মিত ব্যায়াম, দৈহিক পরিশ্রম ও সুষম খাবার গ্রহণের মাধ্যমে এই মাত্রা বজায় রাখুন।",
        "Low": "নিম্ন",
        "High Risk": "বেশি ঝুঁকি সম্পন্ন",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "অক্সিজেনের মাত্রা কম, এ ব্যাপারে নিশ্চিত হওয়ার  চিকিৎসকের পরামর্শ নিন |",
        "Very low": "মাত্রাতিরিক্ত নিম্ন",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "অক্সিজেনের মাত্রা অনেক কম, দ্রুত চিকিৎসকের পরামর্শ নিন বা নিকটস্থ স্বাস্থ্য কেন্দ্রে যোগাযোগ করুন। "
      },
      "kn_IN": {
        "Normal": "ಸಾಮಾನ್ಯ",
        "Healthy": "ಆರೋಗ್ಯಕರ",
        "Oxygen saturation level is NORMAL.": "ಆಮ್ಲಜನಕದ ಶುದ್ಧತ್ವ ಮಟ್ಟವು ಸಾಮಾನ್ಯವಾಗಿದೆ.",
        "Low": "ಕಡಿಮೆ",
        "High Risk": "ಹೆಚ್ಚಿನ ಅಪಾಯ",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "ಆಮ್ಲಜನಕದ ಶುದ್ಧತ್ವ ಮಟ್ಟ ಕಡಿಮೆಯಾಗಿದೆ, ಮೌಲ್ಯಮಾಪನಕ್ಕಾಗಿ ದಯವಿಟ್ಟು ವೈದ್ಯರನ್ನು ಸಂಪರ್ಕಿಸಿ.",
        "Very low": "ತುಂಬಾ ಕಡಿಮೆ",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "ಆಮ್ಲಜನಕದ ಶುದ್ಧತ್ವ ಮಟ್ಟ ತುಂಬಾ ಕಡಿಮೆಯಾಗಿದೆ, ದಯವಿಟ್ಟು ವೈದ್ಯರನ್ನು ಸಂಪರ್ಕಿಸಿ ಅಥವಾ ತಕ್ಷಣ ಹತ್ತಿರದ ಆಸ್ಪತ್ರೆಗೆ ಭೇಟಿ ನೀಡಿ."
      },
      "hi_IN": {
        "Normal": "सामान्य",
        "Healthy": "स्वस्थ",
        "Oxygen saturation level is NORMAL.": "ऑक्सीजन संतृप्ति का स्तर सामान्य है।",
        "Low": "कम",
        "High Risk": "उच्च जोखिम",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "ऑक्सीजन संतृप्ति का स्तर कम है, कृपया मूल्यांकन के लिए डॉक्टर से परामर्श लें।",
        "Very low": "बहुत कम",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "ऑक्सीजन संतृप्ति का स्तर बहुत कम है, कृपया डॉक्टर से परामर्श लें या तुरंत निकटतम अस्पताल जाएं।"
      },
      "ta_IN": {
        "Normal": "இயல்பு",
        "Healthy": "ஆரோக்கியமான",
        "Oxygen saturation level is NORMAL.": "ஆக்சிஜன் செறிவூட்டல் அளவு இயல்பாக உள்ளது.",
        "Low": "குறைவு",
        "High Risk": "அதிக ஆபத்து",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "ஆக்சிஜன் செறிவூட்டல் அளவு குறைவாக உள்ளது, மதிப்பீட்டிற்காக தயவுசெய்து மருத்துவரை அணுகவும்.",
        "Very low": "மிகவும் குறைவு",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "ஆக்சிஜன் செறிவூட்டல் அளவு மிகவும் குறைவாக உள்ளது, தயவுசெய்து மருத்துவரை அணுகவும் அல்லது உடனடியாக அருகிலுள்ள மருத்துவமனைக்குச் செல்லவும்."
      },
      "te_IN": {
        "Normal": "సాధారణం",
        "Healthy": "ఆరోగ్యకరమైన",
        "Oxygen saturation level is NORMAL.": "ఆక్సిజన్ సంతృప్తత స్థాయి సాధారణంగా ఉంది.",
        "Low": "తక్కువ",
        "High Risk": "అధిక ప్రమాదం",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "ఆక్సిజన్ సంతృప్తత స్థాయి తక్కువగా ఉంది, దయచేసి మూల్యాంకనం కోసం వైద్యుడిని సంప్రదించండి.",
        "Very low": "చాలా తక్కువ",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "ఆక్సిజన్ సంతృప్తత స్థాయి చాలా తక్కువగా ఉంది, దయచేసి వైద్యుడిని సంప్రదించండి లేదా వెంటనే సమీపంలోని ఆసుపత్రిని సందర్శించండి."
      },
      "or_IN": {
        "Normal": "ସାଧାରଣ",
        "Healthy": "ସୁସ୍ଥ",
        "Oxygen saturation level is NORMAL.": "ଅମ୍ଳଜାନ ସାଚୁରେସନ୍ ସ୍ତର ସାଧାରଣ ଅଛି।",
        "Low": "କମ୍",
        "High Risk": "ଅଧିକ ବିପଦ",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "ଅମ୍ଳଜାନ ସାଚୁରେସନ୍ ସ୍ତର କମ୍ ଅଛି, ଦୟାକରି ମୂଲ୍ୟାଙ୍କନ ପାଇଁ ଡାକ୍ତରଙ୍କ ସହ ପରାମର୍ଶ କରନ୍ତୁ।",
        "Very low": "ବହୁତ କମ୍",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "ଅମ୍ଳଜାନ ସାଚୁରେସନ୍ ସ୍ତର ବହୁତ କମ୍ ଅଛି, ଦୟାକରି ଡାକ୍ତରଙ୍କ ସହ ପରାମର୍ଶ କରନ୍ତୁ କିମ୍ବା ତୁରନ୍ତ ନିକଟସ୍ଥ ହସ୍ପିଟାଲକୁ ଯାଆନ୍ତୁ।"
      },
      "ur_PK": {
        "Normal": "نارمل",
        "Healthy": "صحت مند",
        "Oxygen saturation level is NORMAL.": "آکسیجن سنترپتی کی سطح نارمل ہے۔",
        "Low": "کم",
        "High Risk": "ہائی رسک",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "آکسیجن سیچوریشن لیول کم ہے، براہ کرم تشخیص کے لیے ڈاکٹر سے رجوع کریں۔",
        "Very low": "بہت کم",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "آکسیجن سیچوریشن لیول بہت کم ہے، براہ کرم ڈاکٹر سے رجوع کریں یا فوری طور پر قریبی ہسپتال جائیں۔",
      },
      "ar_SA": {
        "Normal": "طبيعي",
        "Healthy": "صحيح",
        "Oxygen saturation level is NORMAL.": "مستوى تشبع الأكسجين طبيعي.",
        "Low": "قليل",
        "High Risk": "خطر مرتفع",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "مستوى تشبع الأكسجين منخفض، يرجى استشارة الطبيب لإجراء التقييم.",
        "Very low": "منخفض جداً",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "مستوى تشبع الأكسجين منخفض للغاية، يرجى استشارة الطبيب أو زيارة أقرب مستشفى على الفور.",
      },
      "es_ES": {
        "Normal": "Normal",
        "Healthy": "Saludable",
        "Oxygen saturation level is NORMAL.": "El nivel de saturación de oxígeno es NORMAL.",
        "Low": "Bajo",
        "High Risk": "Alto riesgo",
        "Oxygen saturation level is LOW, please consult doctor for evaluation.": "El nivel de saturación de oxígeno es BAJO, por favor consulte a un médico para una evaluación.",
        "Very low": "Muy bajo",
        "Oxygen saturation level is VERY LOW, please consult with doctor or visit nearby hospital immediately.": "El nivel de saturación de oxígeno es MUY BAJO, por favor consulte a un médico o acuda al hospital más cercano de inmediato.",
      },
    };
  }

  @override
  String getRouteName() {
    return routeName;
  }

  @override
  void loadDependentLogics() {

    Get.put(ScreeningReportRepository());
    Get.put(OxygenSaturationLogic(
        repository: Get.find<ScreeningReportRepository>()));
  }

  static Widget widgetV({required Widget v1, Widget? v2}) {
    if (Get.find<OxygenSaturationLogic>().isThemeV2) {
      return v2 ?? v1;
    }
    return v1;
  }
}
