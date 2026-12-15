import 'package:cmed_lib_flutter/survey/survey_manager_logic.dart';
import 'package:cmed_lib_flutter/survey/widget/app_dialog.dart';
import 'package:cmed_lib_flutter/survey/widget/checkbox_household_member.dart';
import 'package:cmed_lib_flutter/survey/widget/checkbox_single.dart';
import 'package:cmed_lib_flutter/survey/widget/decimal_edittext.dart';
import 'package:cmed_lib_flutter/survey/widget/dropdown_select.dart';
import 'package:cmed_lib_flutter/survey/widget/grey_out_scope.dart';
import 'package:cmed_lib_flutter/survey/widget/edittext.dart';
import 'package:cmed_lib_flutter/survey/widget/item_group.dart';
import 'package:cmed_lib_flutter/survey/widget/multiselect_checkbox.dart';
import 'package:cmed_lib_flutter/survey/widget/number_edittext.dart';
import 'package:cmed_lib_flutter/survey/widget/radio_groups.dart';
import 'package:cmed_lib_flutter/survey/widget/select_date.dart';
import 'package:cmed_lib_flutter/survey/widget/select_date_dmy.dart';
import 'package:cmed_lib_flutter/survey/widget/select_date_time.dart';
import 'package:cmed_lib_flutter/survey/widget/switch_buttons.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'dto/field_dto.dart';
import 'dto/survey_dto.dart';
import 'dto/tab_page.dart';
import 'dart:async';


class SurveyManagerWidget extends RapidBasicView<SurveyManagerLogic> {
  final String? jsonAssetDirectory;
  final String? submitText;
  final bool isTabStyle;
  final bool hideTabView;
  final List<TabPage>? tabContents;
  final List<SurveyDto> surveys;
  final SurveyDto? selectedSurvey;
  final Function(SurveyDto, Map<String, dynamic>)? onSubmit;
  final Function(String fieldName, dynamic val)? onSelectAnswer;
  final Function(SurveyDto?)? onSelectSurvey;
  final Future<bool> Function(Map<String, dynamic> answers)? beforeNext;
  final bool showSerialNumber;
  final bool hideSubmit;
  final VoidCallback? onBack;
  final int tabIndex;
  /// UI only: renders the answer controls (boxes, dropdowns, radios, buttons) in grey.
  final bool greyOutFields;
  const SurveyManagerWidget({
    super.key, this.jsonAssetDirectory,
    this.isTabStyle = false,
    this.hideTabView = false,
    this.selectedSurvey,
    required this.surveys,
    this.onSelectAnswer,
    this.onSelectSurvey,
    this.beforeNext,
    this.onSubmit,
    this.showSerialNumber = false,
    this.hideSubmit = false,
    this.tabContents,
    this.onBack,
    this.submitText,
    this.tabIndex = 0,
    this.greyOutFields = false,
  });

  @override
  SurveyManagerLogic get controller => Get.put(
    SurveyManagerLogic(
      jsonAssetDirectory:jsonAssetDirectory,
      isTabStyle: isTabStyle,
      surveys:surveys,
      onSubmit: onSubmit,
      selectedSurvey: selectedSurvey,
      showSerialNumber: showSerialNumber,
      tabContents: tabContents,
      hideSubmit: hideSubmit,
      tabIndex: tabIndex,
    )
  );

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.allSurveys.isEmpty) return const Center(child: CircularProgressIndicator());

      //category list
      if (controller.selectedSurveys.isEmpty) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.0),
                    side: const BorderSide(
                      color: Colors.blue,
                      width: 0.4,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 5, bottom: 5),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index){
                        return Divider(
                          color: Theme.of(context).primaryColorDark,
                          thickness: 0.5,
                        );
                      },
                      itemCount: controller.allSurveys.length,
                      itemBuilder: (context, index){
                        final survey = controller.allSurveys[index];
                        return GroupItem(
                          iconPath: survey.icon??'',
                          label: survey.name!.trim().tr,
                          subLabel: 'Tap to start'.tr,
                          onTap: () {
                            controller.selectedSurveys.value = [
                              survey
                            ];
                            onSelectSurvey?.call(survey);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }

      final visibleTabs = controller.getVisibleTabs();

      return WillPopScope(
        onWillPop: () async {
          if (onBack != null) {
            onBack!();
            return false;
          }
          if(controller.selectedSurveys.isNotEmpty) {
            AppDialogs.showDoubleButtonDialog(
              'Do you want to go back ?'.tr,
              onPositiveButtonClick: () => {
                if(controller.allSurveys.length ==1){
                  Get.back(),
                } else {
                  controller.selectedSurveys.clear(),
                  controller.isFormValid.value = false,
                  onSelectSurvey?.call(null),
                }
              }
            );

            return false;
          }
          return true;
        },
        child: controller.isTabStyle?
        Obx(
          ()=> FormBuilder(
            onChanged: (){
              bool isValid = controller.checkRequiredFieldValidation();
              if (isValid) {
                controller.isFormValid.value = true;
              } else {
                controller.isFormValid.value = false;
              }
            },
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Visibility(
                  visible: true.obs.value && !hideTabView, //ensure obs var
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.0),
                    child: Card(
                      elevation: 2,
                      child: Container(
                        width: double.infinity,
                        child: TabBar(
                          onTap: (index) {
                            controller.currentTab.value = index;
                          },
                          labelStyle: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor,),
                          unselectedLabelColor: Colors.black,
                          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
                          indicatorColor: Theme.of(context).primaryColor,
                          indicatorWeight: 3.0,
                          isScrollable: true,
                          controller: controller.tabController,
                          indicatorPadding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                          //labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          tabs:  controller.tabTextList,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    controller: controller.tabController,
                    children: _buildTabContents(visibleTabs, context, controller.formKey),
                  ),
                ),
                if(!hideSubmit)
                buildBottomNavigation(visibleTabs),
                //_buildTabHeader(visibleTabs),
                //Expanded(child: _buildTabContent(visibleTabs, context, controller.formKey)),
                //
              ],
            ),
          ),
        ):
        SingleChildScrollView(
          child: Obx(
            ()=> FormBuilder(
              onChanged: (){
                bool isValid = controller.checkRequiredFieldValidation();
                if (isValid) {
                  controller.isFormValid.value = true;
                } else {
                  controller.isFormValid.value = false;
                }
              },
              key: controller.formKey,
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: controller.selectedSurveys.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  final selectedSurvey = controller.selectedSurveys[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //title
                      //Text(selectedSurvey.name!, style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),),
                      //const SizedBox(height: 8),
                      ...selectedSurvey.fields!.asMap().entries.map((entry) {
                        final index = entry.key;
                        final field = entry.value;
                        // if(showSerialNumber) {
                        //   field.serial = '${(index+1)}';
                        // }
                        //bool visible = field.visibleWhen(controller.formKey, controller.answers);

                        final hasVisibilityConditions = field.visibilityConditions != null && field.visibilityConditions!.isNotEmpty;
                        if (!hasVisibilityConditions) {
                          return _buildReactiveField(field, context, controller.formKey);
                        }

                        return Obx(() {
                          final isVisible = field.visibleWhen(controller.formKey, controller.answers);
                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            transitionBuilder: (child, anim) {
                              return SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.2),
                                  end: Offset.zero,
                                ).animate(anim),
                                child: FadeTransition(
                                  opacity: anim,
                                  child: child,
                                ),
                              );
                            },
                            child: isVisible
                                ? _buildReactiveField(field, context, controller.formKey)
                                : const SizedBox.shrink(),
                          );
                        });
                      }).toList(),
                      const SizedBox(height: 16),
                      //result button
                      const SizedBox(height: 8,),
                      if(!hideSubmit)
                        Obx(
                          ()=> Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: double.infinity,
                              height: 50,
                              child: FrElevatedButton(
                                name:submitText??'SEE RESULT'.tr, onPressed: () async => {
                                controller.formSubmit(selectedSurvey)
                              },
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: controller.isFormValid.value? Theme.of(context).primaryColor: Colors.grey,
                                  foregroundColor: Colors.white,
                                  elevation: 10,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20), // Rounded corners
                                  ),
                                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      );
    });
  }


  Widget _buildFieldWidget(Field field, context, formKey, {Function(String fieldName, dynamic val)? onChanged}) {
    field.label = field.label?.tr;
    field.hint = field.hint?.tr;
    field.description = field.description?.tr;
    field.options?.forEach((e){
      e.title = e.title?.tr;
    });
    if(field.switchButton) {
      return Column(
        children: [
          SwitchButtons(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val){
                  onSelectAnswer?.call(field.name!, val);
                  onChanged?.call(field.name!, val);
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.number || field.intNumber) {
      return Column(
        children: [
          NumberEditText(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val){
                final str = val?.toString().trim() ?? '';
                final parsedInt = int.tryParse(str);
                final finalVal = str.isEmpty ? null : (parsedInt ?? str);
                onSelectAnswer?.call(field.name!, finalVal);
                onChanged?.call(field.name!, finalVal);
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.radio) {
      return Column(
        children: [
          RadioGroups(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val){
                onSelectAnswer?.call(field.name!, val);
                onChanged?.call(field.name!, val);
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.dropdown) {
      return Column(
        children: [
          DropdownSelect(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val){
                onSelectAnswer?.call(field.name!,val);
                onChanged?.call(field.name!, val);
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.text) {
      return Column(
        children: [
          EditText(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val){
                onSelectAnswer?.call(field.name!,val);
                onChanged?.call(field.name!, val);
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.date || field.dateStart || field.dateEnd) {
      return Column(
        children: [
          SelectDate(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (value) {
                if(value == null) {
                  onSelectAnswer?.call(field.name!,value);
                  onChanged?.call(field.name!, value);
                  return;
                }
                final pickedDate = DateTime.fromMillisecondsSinceEpoch(value);
                var formattedDate = DateTime.now().millisecondsSinceEpoch;
                if(field.dateStart) {
                  final combinedDateTime = DateTime(
                    pickedDate.year,
                    pickedDate.month,
                    pickedDate.day,
                    0,
                    0,
                    0,
                  );
                  formattedDate = combinedDateTime.millisecondsSinceEpoch;
                }
                else if(field.date) {
                  final combinedDateTime = DateTime(
                    pickedDate.year,
                    pickedDate.month,
                    pickedDate.day,
                    DateTime.now().hour,
                    DateTime.now().minute,
                    DateTime.now().second,
                  );
                  formattedDate = combinedDateTime.millisecondsSinceEpoch;
                }
                else if(field.dateEnd) {
                  final combinedDateTime = DateTime(
                    pickedDate.year,
                    pickedDate.month,
                    pickedDate.day,
                    23,
                    59,
                    59,
                  );
                  formattedDate = combinedDateTime.millisecondsSinceEpoch;
                }
                RLog.error(field.inputType);
                onSelectAnswer?.call(field.name!,formattedDate);
                onChanged?.call(field.name!, formattedDate);
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.dateDmy) {
      return Column(
        children: [
          SelectDateDMY(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (value) {
                onSelectAnswer?.call(field.name!, value);
                onChanged?.call(field.name!, value);
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.dateTime) {
      return Column(
        children: [
          SelectDateTime(
            field: field,
            context: context,
            formKey: formKey,
            padding: 12,
            elevation: 2,
            onChanged: (val){
              onSelectAnswer?.call(field.name!,val);
              onChanged?.call(field.name!, val);
            }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.decimal) {
      return Column(
        children: [
          DecimalEditText(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val){
                num value = 0;
                final parsedInt = int.tryParse(val);
                final parsedDouble = double.tryParse(val);
                if(parsedInt != null  && parsedDouble != null){
                  if(parsedDouble > parsedInt) {
                    value = parsedDouble;
                  } else {
                    value = parsedInt;
                  }
                  onSelectAnswer?.call(field.name!,value);
                  onChanged?.call(field.name!, value);
                }
                //controller.formKey.currentState!.fields[field.name]!.invalidate("Less Than 24");
                //controller.formKey.currentState!.fields[field.name]!.validate();
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.multiSelect) {
      return Column(
        children: [
          MultiSelectCheckbox(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val){
                onSelectAnswer?.call(field.name!,val);
                onChanged?.call(field.name!, val);
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.checkboxHouseholdMember) {
      return Column(
        children: [
          CheckboxHouseholdMember(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val, [members]){
                onSelectAnswer?.call(field.name!, val);
                onChanged?.call(field.name!, val);
                if (members != null) {
                  controller.answers['${field.name}_members'] = members;
                } else {
                  controller.answers.remove('${field.name}_members');
                }
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.checkboxSingle) {
      return Column(
        children: [
          CheckboxSingle(
              field: field,
              context: context,
              formKey: formKey,
              padding: 12,
              elevation: 2,
              onChanged: (val, [members]){
                onSelectAnswer?.call(field.name!, val);
                onChanged?.call(field.name!, val);
                if (members != null) {
                  controller.answers['${field.name}_members'] = members;
                } else {
                  controller.answers.remove('${field.name}_members');
                }
              }
          ),
          const SizedBox(height: 8,)
        ],
      );
    }
    else if(field.hidden) {
      return SizedBox(
        height: 0,
        child: Column(
          children: [
            EditText(
                field: field,
                context: context,
                formKey: formKey,
                padding: 12,
                elevation: 2,
                onChanged: (val){
                  onSelectAnswer?.call(field.name!,val);
                  onChanged?.call(field.name!, val);
                }
            ),
            const SizedBox(height: 8,)
          ],
        ),
      );
    }
    return Text("Unknown Input Type: ${field.inputType}");
  }

  Widget _buildCurrentTabHeader(List<TabPage> visibleTabs) {
    return Obx(() {
      return Row(
        children: List.generate(visibleTabs.length, (i) {
          final isSelected = i == controller.currentTab.value;

          return Expanded(
            child: Container(
              padding: EdgeInsets.all(14),
              color: isSelected ? Colors.blue : Colors.grey.shade300,
              child: Center(
                child: Text(
                  visibleTabs[i].title,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          );
        }),
      );
    });
  }

  /* ----------------------------------------------------------
      TAB CONTENT
  -----------------------------------------------------------*/
  List<Widget> _buildTabContents(List<TabPage> visibleTabs, context, formKey) {
      return visibleTabs.asMap().entries.map((entry) {
        final index = entry.key;
        final value = entry.value;
        final currentTab = visibleTabs[index];
        Widget tabContent = ListView(
          children: (currentTab.questions??[]).map((field) {
            final hasVisibilityConditions = field.visibilityConditions != null && field.visibilityConditions!.isNotEmpty;
            if (!hasVisibilityConditions) {
              return _buildReactiveField(field, context, formKey);
            }
            return Obx(() {
              bool visible = field.visibleWhen(controller.formKey, controller.answers);
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, anim) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.2),
                      end: Offset.zero,
                    ).animate(anim),
                    child: FadeTransition(
                      opacity: anim,
                      child: child,
                    ),
                  );
                },
                child: visible ? _buildReactiveField(field, context, formKey) : const SizedBox.shrink(),
              );
            });
          }).toList(),
        );
        return tabContent;
      }).toList();
  }


  //demo code
  Widget _buildCurrentTabContents(List<TabPage> visibleTabs, context, formKey) {
    return Obx(() {
      final tabIndex = controller.currentTab.value;
      final currentTab = visibleTabs[tabIndex];
      return ListView(
        children: (currentTab.questions??[]).map((field) {
          bool visible = field.visibleWhen(controller.formKey, controller.answers);
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, anim) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.2),
                  end: Offset.zero,
                ).animate(anim),
                child: FadeTransition(
                  opacity: anim,
                  child: child,
                ),
              );
            },
            child: visible ? _buildReactiveField(field, context, formKey) : const SizedBox.shrink(),
          );
        }).toList(),
      );
    });
  }

  /* ----------------------------------------------------------
      QUESTION FIELD (Obx)
  -----------------------------------------------------------*/

  /// UI only: grey theme for the answer controls. Question labels are hard-coded
  /// black in ItemLabel, so they are not affected.
  Widget _greyOut(BuildContext context, Widget Function(BuildContext) builder) {
    final base = Theme.of(context);
    final grey = Colors.grey.shade500;
    return GreyOutScope(
      child: Theme(
        data: base.copyWith(
          primaryColor: grey,
          primaryColorLight: Colors.grey.shade200,
          colorScheme: base.colorScheme.copyWith(primary: grey),
          checkboxTheme: CheckboxThemeData(
            fillColor: MaterialStateProperty.all(grey),
          ),
        ),
        child: Builder(builder: builder),
      ),
    );
  }

  Widget _buildReactiveField(Field field, context, formKey){
    return Obx(() {
      final value = controller.answers[field.name];
      if (field.checkboxHouseholdMember && value is List) {
        Future.delayed(Duration.zero, () async {
          controller.answers[field.name!] = "yes";
        });
      }
      //check:default value exist
      if(!controller.answers.containsKey(field.name) && field.defaultValue!=null){
        final defVal = (field.checkboxHouseholdMember && field.defaultValue is List)
            ? "yes"
            : field.defaultValue;
        Future.delayed(Duration.zero, () async {
          if (!controller.answers.containsKey(field.name)) {
            controller.answers[field.name!] = defVal;
          }
        });
      }
      field.defaultValue = value??field.defaultValue;

      if (formKey.currentState?.fields[field.name] != null) {
        final fState = formKey.currentState!.fields[field.name]!;
        final currentFormVal = fState.value?.toString() ?? '';
        final ansVal = value?.toString() ?? '';
        if (currentFormVal != ansVal && (value != null || controller.answers.containsKey(field.name))) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            fState.didChange(value ?? '');
          });
        }
      }

      void onFieldChanged(String name, dynamic val) {
        if (val == null || val == '') {
          controller.answers[field.name!] = '';
        } else {
          controller.answers[field.name!] = val;
        }
        controller.answers.refresh();
      }

      Widget fieldWidget(BuildContext ctx) =>
          _buildFieldWidget(field, ctx, formKey, onChanged: onFieldChanged);

      return IgnorePointer(
        ignoring: field.ignore??false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: greyOutFields ? _greyOut(context, fieldWidget) : fieldWidget(context),
        ),
      );
    });
  }

  /* ----------------------------------------------------------
      NAVIGATION
  -----------------------------------------------------------*/

  Widget buildBottomNavigation(List<TabPage> visibleTabs) {
    return Obx(() {
      final index = controller.currentTab.value;
      final isLast = index == visibleTabs.length - 1;
      RLog.error(index);
      RLog.error(visibleTabs.length);

      return Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            if (index > 0)
              Expanded(
                child: Container(
                  height: 50,
                  child: FrElevatedButton(
                    onPressed: () => controller.prevTab(visibleTabs),
                    name: "Back".tr,
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(Get.context!).primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20), // Rounded corners
                      ),
                      textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),

           SizedBox(width: 12,),

            Expanded(
              child: Container(
                height: 50,
                child: FrElevatedButton(
                  onPressed: () async{
                    if (isLast) {
                      controller.formSubmit(controller.selectedSurveys.first);
                    } else {
                      if(beforeNext == null){
                        controller.nextTab(visibleTabs);
                      } else {
                        final result = await beforeNext!.call(Map<String, dynamic>.from(controller.answers));
                        if (result) {
                          controller.nextTab(visibleTabs);
                        } else {
                          RLog.warning("${result} return from beforeNext method");
                        }
                      }
                    }
                  },
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(Get.context!).primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20), // Rounded corners
                    ),
                    textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  name: isLast ? "Finish".tr : "Next".tr,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
