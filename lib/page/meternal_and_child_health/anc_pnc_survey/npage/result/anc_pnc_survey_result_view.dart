import 'package:flutter_rapid/flutter_rapid.dart';
import '../../../../../common/widget/basic_app_bar.dart';
import 'anc_pnc_survey_result_logic.dart';

class AncPncSurveyResultView extends RapidView<AncPncSurveyResultLogic> {
  static String routeName = '/AncPncSurveyResultView';

  const AncPncSurveyResultView({super.key});

  @override
  Widget build(BuildContext context) {
    final title = controller.ancPncSurveyResultArgument.title ?? 'ANC / PNC Survey'.tr;
    return Scaffold(
      appBar: BasicAppBar(title),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/healthy_days_result.png',
                                errorBuilder: (_, _, _) => const SizedBox.shrink(),
                              ),
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    controller.selectedSurveyResult.value.result?.advice?.tr ?? '',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(12.0, 0, 12, 12),
        child: FrElevatedButton(
          name: !controller.isHistoryView.value ? 'FINISH'.tr : 'End'.tr,
          onPressed: () => Get.back(),
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor,
            foregroundColor: Colors.white,
            elevation: 10,
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Map<String, Map<String, String>> getI18n() {
    return {};
  }

  @override
  String getRouteName() {
    return routeName;
  }

  @override
  void loadDependentLogics() {
    Get.put(AncPncSurveyResultLogic());
  }
}
