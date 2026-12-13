import 'dart:convert';
import 'package:cmed_lib_flutter/common/helper/toast_utils.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'dto/field_dto.dart';
import 'dto/survey_dto.dart';
import 'dto/tab_page.dart';
import 'enum/enum.dart';

class SurveyManagerLogic extends RapidStartLogic  with SingleGetTickerProviderMixin {
  final String? jsonAssetDirectory;
  final bool isTabStyle;
  final List<SurveyDto> surveys;
  final List<TabPage>? tabContents;
  final SurveyDto? selectedSurvey;
  final bool? showSerialNumber;
  final bool? hideSubmit;
  final int tabIndex;
  final Function(SurveyDto, Map<String, dynamic>)? onSubmit;
  SurveyManagerLogic({
    this.jsonAssetDirectory,
    this.selectedSurvey,
    this.showSerialNumber,
    this.isTabStyle = false,
    this.hideSubmit = false,
    required this.surveys,
    this.onSubmit,
    this.tabContents,
    this.tabIndex = 0,
  });

  final allSurveys = <SurveyDto>[].obs;
  final selectedSurveys = <SurveyDto>[].obs;
  var isFormValid = false.obs;
  var formKey = GlobalKey<FormBuilderState>();

  var currentTab = 0.obs;

  /// store all answers
  var answers = <String, dynamic>{}.obs;

  late TabController tabController;
  List<TabPage> tabPages = [];
  var tabTextList = <Tab>[].obs;
  var tabContentList = <Widget>[].obs;

  @override
  void onInit() {
    super.onInit();
    final len = tabContents?.length ?? 0;
    final initialIdx = len > 0 ? tabIndex.clamp(0, len - 1) : 0;
    currentTab.value = initialIdx;
    tabController = TabController(
      vsync: this,
      length: len,
      initialIndex: initialIdx,
      animationDuration: Duration.zero,
    );
    loadSurvey();
  }

  /// TAB VISIBILITY RULE
  bool isTabVisible(TabPage tab) {
    if(!tab.isTabVisible) return false;
    if (tab.visibleWhen == null) return true;

    final rule = tab.visibleWhen!.split(":");
    String field = rule[0];
    String neededValue = rule[1];

    return answers[field] == neededValue;
  }


  /// FIELD VISIBILITY
  bool questionVisible(Field field) {
    bool isVisiable = field.visibleWhen(formKey, answers);
    return isVisiable;
  }

  List<TabPage> getVisibleTabs() {
    return tabPages.where(isTabVisible).toList();
  }

  /// VALIDATION — all fields must be filled
  bool validateCurrentTab(TabPage tab) {
    for (Field field in tab.questions??[]) {
      if (questionVisible(field)) {
        if ((field.required??true) && (!answers.containsKey(field.name) ||
            answers[field.name] == null ||
            answers[field.name].toString().isEmpty)) {
          return false;
        }
      }
    }
    return true;
  }

  /// SET TAB INDEX
  void setTabIndex(int index) {
    final len = tabController.length;
    if (len <= 0) return;
    final safeIndex = index.clamp(0, len - 1);
    currentTab.value = safeIndex;
    tabController.index = safeIndex;
  }

  /// NEXT TAB
  void nextTab(List<TabPage> visibleTabs) {
    final current = visibleTabs[currentTab.value];

    if (!validateCurrentTab(current)) {
      ShowToast.error("Please fill all required fields");
      return;
    }

    int next = currentTab.value + 1;
    if (next < visibleTabs.length) {
      currentTab.value = next;
      tabController.index = currentTab.value;
    }
  }

  /// PREVIOUS TAB
  void prevTab(List<TabPage> visibleTabs) {
    int prev = currentTab.value - 1;
    if (prev >= 0) {
      currentTab.value = prev;
      tabController.index = currentTab.value;
    }
  }

  List<TabPage> _loadTabs(SurveyDto survey, List<TabPage>? tabContents) {
    if(tabContents?.isNotEmpty??false) {
      tabContents = tabContents!.where((field)=>field.isTabVisible).map((tabPage){
        var filterredQuestions = survey.fields!.where((field)=>tabPage.listOfQuestionUid?.contains(field.name)??false).toList();
        tabPage.questions = filterredQuestions;
        return tabPage;
      }).toList();

      final initialIdx = tabContents.isNotEmpty
          ? tabIndex.clamp(0, tabContents.length - 1)
          : 0;
      currentTab.value = initialIdx;
      tabController = TabController(
        vsync: this,
        length: tabContents.length,
        initialIndex: initialIdx,
        animationDuration: Duration.zero,
      );
      tabTextList.value = tabContents.map((e)=>Tab(
        text: e.title,
      )).toList();

    }
    return tabContents??[];
  }


  Future<void> loadSurvey() async {
    if(jsonAssetDirectory != null) {
      final String jsonStr = await rootBundle.loadString(jsonAssetDirectory!);
      final dynamic jsonData = json.decode(jsonStr);
      allSurveys.value = SurveyDataResponseDto.fromJson(jsonData).content??[];
    } else {
      allSurveys.value = surveys;
    }

    selectedSurveys.clear();
    //if selectedSurvey is not null, load that survey
    if(selectedSurvey != null) {
      selectedSurveys.value = [selectedSurvey!];
    }

    if(showSerialNumber??false){
      for(var i=0; i< (selectedSurvey?.fields?.length??0); i++) {
        final field = selectedSurvey!.fields![i];
        field.serial = '${(i+1)}';
      }
    }

    if(isTabStyle) {
      tabPages = _loadTabs(selectedSurvey!, tabContents);
    }
  }


  void formSubmit(selectedSurvey) {
    final visibleTabs = getVisibleTabs();
    for(var tab in visibleTabs) {
      if (!validateCurrentTab(tab)) {
        ShowToast.error("Please fill all required fields");
        return;
      }
    }

    final isValid = formKey.currentState!.saveAndValidate();
    if(isValid) {
      final formMap = formKey.currentState!.value;
      answers.addAll(formMap);
      if(answers.isNotEmpty){
        RLog.warning(answers);
        onSubmit?.call(selectedSurvey, answers);
      } else {
        RLog.warning(formMap);
        onSubmit?.call(selectedSurvey, formMap);
      }
    }
    else {
      for (var entry in formKey.currentState!.fields.entries) {
        final fieldName = entry.key;
        final fieldState = entry.value;
        if (fieldState.hasError) {
          final context = formKey.currentContext;
          if (context != null) {
            Scrollable.ensureVisible(
              context,
              duration: const Duration(milliseconds: 300),
              alignment: 0.1,
            );
          }
          break;
        }
      }
    }

  }

  bool checkRequiredFieldValidation() {
    formKey.currentState!.save();
    final formState = formKey.currentState!;

    bool isValid = true;
    // //required validation
    for (final field in selectedSurveys.first.fields!) {
      if (field.required??false) {
        final fieldState = formState.fields[field.name];
        final value = fieldState?.value;
        if (value == null || value.toString().trim().isEmpty) {
          isValid = false;
          break;
        }
      }
    }

    return isValid;
  }
}
