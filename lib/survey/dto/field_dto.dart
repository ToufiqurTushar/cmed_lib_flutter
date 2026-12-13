import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_rapid/flutter_rapid.dart' hide Condition;

import '../enum/enum.dart';
import 'Condition.dart';
import 'SkipRule.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import '../../page/rgp/dto/HouseholdSurevyMember.dart';

class Field {
  Field({
    this.label,
    this.serial,
    this.images,
    this.description,
    this.hint,
    this.inputType,
    this.required,
    this.readOnly,
    this.ignore,
    this.name,
    this.min,
    this.max,
    this.options,
    this.defaultValue,
    this.visibilityConditions,
    this.requiredConditions,
    this.skipRule,
    this.members,
    this.preselectedMembers,
    this.fields,
    this.isHidden = false,
    this.resetValueOnHide = true,
  });

  Field.fromJson(dynamic json) {
    label = json['label'];
    serial = json['serial'];
    if (json['images'] != null) {
      images = [];
      json['images'].forEach((v) {
        images?.add(Images.fromJson(v));
      });
    }
    description = json['description'];
    ignore = json['ignore'];
    hint = json['hint'];
    min = json['min'];
    max = json['max'];
    inputType = json['input_type'];
    required = json['required'];
    readOnly = json['read_only'];
    isHidden = json['is_hidden'];
    resetValueOnHide = json['reset_value_on_hide'] ?? json['resetValueOnHide'] ?? true;
    name = json['name'];
    if (json['options'] != null) {
      options = [];
      json['options'].forEach((v) {
        options?.add(FieldOption.fromJson(v));
      });
    }
    defaultValue = json['default_value'];

    if (json['visibility_conditions'] != null) {
      visibilityConditions = [];
      json['visibility_conditions'].forEach((v) {
        visibilityConditions?.add(FieldCondition.fromJson(v));
      });
    }
    if (json['required_conditions'] != null) {
      requiredConditions = [];
      json['required_conditions'].forEach((v) {
        requiredConditions?.add(FieldCondition.fromJson(v));
      });
    }
    skipRule = json['skip_rule'] != null ? SkipRule.fromJson(json['skip_rule']) : null;
    if (json['members'] != null) {
      members = [];
      json['members'].forEach((v) {
        if (v is HouseholdSurevyMember) {
          members?.add(v);
        } else {
          members?.add(HouseholdSurevyMember.fromJson(v));
        }
      });
    }
    if (json['fields'] != null) {
      fields = [];
      json['fields'].forEach((v) {
        if (v is Field) {
          fields?.add(v);
        } else {
          fields?.add(Field.fromJson(v));
        }
      });
    }
  }
  String? serial;
  String? label;
  List<Images>? images;
  String? description;
  String? hint;
  String? name;
  String? inputType;
  bool? required;
  bool? readOnly;
  bool? ignore;
  bool? isHidden;
  bool resetValueOnHide = true;
  num? min;
  num? max;
  List<FieldOption>? options;
  dynamic defaultValue;
  List<FieldCondition>? visibilityConditions;
  List<FieldCondition>? requiredConditions;
  SkipRule? skipRule;
  List<HouseholdSurevyMember>? members;
  List<HouseholdSurevyMember>? preselectedMembers;
  List<Field>? fields;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['label'] = label;
    map['serial'] = serial;
    if (images != null) {
      map['images'] = images?.map((v) => v.toJson()).toList();
    }
    map['description'] = description;
    map['hint'] = hint;
    map['ignore'] = ignore;
    map['min'] = min;
    map['max'] = max;
    map['input_type'] = inputType;
    map['required'] = required;
    map['read_only'] = readOnly;
    map['is_hidden'] = isHidden;
    map['reset_value_on_hide'] = resetValueOnHide;
    map['name'] = name;
    if (options != null) {
      map['options'] = options?.map((v) => v.toJson()).toList();
    }
    map['default_value'] = defaultValue;
    if (visibilityConditions != null) {
      map['visibility_conditions'] = visibilityConditions?.map((v) => v.toJson()).toList();
    }
    if (requiredConditions != null) {
      map['required_conditions'] = requiredConditions?.map((v) => v.toJson()).toList();
    }
    if (skipRule != null) {
      map['skip_rule'] = skipRule?.toJson();
    }
    if (members != null) {
      map['members'] = members?.map((v) => v.toJson()).toList();
    }
    if (fields != null) {
      map['fields'] = fields?.map((v) => v.toJson()).toList();
    }
    
    
    return map;
  }

  static fromJsonList(list) => List<Field>.from(list.map((x) => Field.fromJson(x)));

  get switchButton => inputType == 'switchButton';
  get dropdown => inputType == 'dropdown';
  get radio => inputType == 'radio';
  get number => inputType == 'number';
  get intNumber => inputType == 'intNumber';
  get text => inputType == 'text';
  get date => inputType == 'date';//exact date time
  get dateDmy => inputType == 'dateDmy';
  get dateStart => inputType == 'dateStart';
  get dateEnd => inputType == 'dateEnd';
  get dateTime => inputType == 'dateTime';
  get decimal => inputType == 'decimal';
  get multiSelect => inputType == 'multiSelect';
  get checkboxHouseholdMember => inputType == 'checkboxHouseholdMember';
  get checkboxSingle => inputType == 'checkboxSingle';
  get checkbox => inputType == 'checkbox';
  get hidden => inputType == 'hidden';

  bool visibleWhen(GlobalKey<FormBuilderState> formKey, Map<String, dynamic> answers) {
    final results = <bool>[];

    // if(visibilityConditions?.isNotEmpty??false) {
    //   RLog.info(visibilityConditions!.first.toJson());
    // } else {
    //   RLog.info('no visibilityConditions found');
    // }

    for (final FieldCondition condition in visibilityConditions??[]) {
      final dynamic inputValue = condition.sourceField==null?null:answers[condition.sourceField];
      final dynamic expectedValue = condition.expectedValue==null?null:condition.expectedValue?.first;
      //final dynamic expectedValue = 'yes';

      bool r = false;
      // RLog.info('sourceField: ${condition.sourceField}\n'
      //     'inputValue: $inputValue\n'
      //     'expectedValue:$expectedValue\n'
      //     'logic:${condition.logic}\n'
      //     'operator: ${condition.operator}\n'
      //     'effectType: ${condition.effectType}\n'
      // );

      switch (FBConditionType.fromString(condition.operator)) {
        case FBConditionType.equals:
          //RLog.info('${answers}');
          //RLog.info('${inputValue} ${expectedValue}');
          r = inputValue == expectedValue;
          //RLog.error("equals: sourceField:${condition.sourceField} selected:${inputValue} expectedValue:${condition.expectedValue} visibility: $r");
          break;
        case FBConditionType.notEquals:
          r = inputValue != expectedValue;
          break;
        case FBConditionType.contains:
          if(inputValue != null && condition.expectedValue != null){
            if (condition.expectedValue!.any((item) => inputValue!.contains(item))) {
              r = true;
            } else {
              r = false;
            }
          }
          //RLog.error("contains: sourceField:${condition.sourceField} selected:${inputValue} expectedValue:${condition.expectedValue} visibility: $r");
          break;
        case FBConditionType.notInList:
          r = !(condition.expectedValue?.contains(inputValue)??false);
          break;
        case FBConditionType.lessThan:
          try {
            r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(expectedValue) < 0);
          } catch (_) {
            r = false;
          }
          break;
        case FBConditionType.greaterThan:
          try {
            r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(expectedValue) > 0);
          } catch (_) {
            r = false;
          }
          break;
        case FBConditionType.lessOrEqual:
          try {
            r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(expectedValue) <= 0);
          } catch (_) {
            r = false;
          }
          break;
        case FBConditionType.greaterOrEqual:
          try {
            r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(expectedValue) >= 0);
          } catch (_) {
            r = false;
          }
          break;
        case FBConditionType.between:
        // expect Map {'min': x, 'max': y} or List [min, max]
          try {
            final min = condition.expectedValue?[0]??null;
            final max = condition.expectedValue?[1]??null;
            if (min == null || max == null) {
              r = false;
            } else {
              r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(min) >= 0 && inputValue.compareTo(max) <= 0);
            }
          } catch (_) {
            r = false;
          }
          break;
        case FBConditionType.notBetween:
          try {
            final min = condition.expectedValue?[0]??null;
            final max = condition.expectedValue?[1]??null;
            if (min == null || max == null) {
              r = false;
            } else {
              r = inputValue == null ||
                  !(inputValue is Comparable) ||
                  !(inputValue.compareTo(min) >= 0 && inputValue.compareTo(max) <= 0);
            }
          } catch (_) {
            r = false;
          }
          break;
        case FBConditionType.isEmpty:
          r = inputValue == '' ||
              (inputValue is Iterable && inputValue.isEmpty) ||
              (inputValue is Map && inputValue.isEmpty) ||
              (inputValue == null);
          break;
        case FBConditionType.isNotEmpty:
          r = !(inputValue == '' ||
              (inputValue is Iterable && inputValue.isEmpty) ||
              (inputValue is Map && inputValue.isEmpty) ||
              (inputValue == null));
          break;
        case FBConditionType.isNull:
          r = inputValue == null;
          break;
        case FBConditionType.isNotNull:
          r = inputValue != null;
          break;
        case FBConditionType.isHidden:
          //RLog.error('check isHidden operator');
          r = !(condition.hide??false);
          break;
      }

      results.add(r);
    }
    // for (final Condition condition in skipRule?.conditions??[]) {
    //   final dynamic inputValue = answers[condition.sourceField];
    //   final dynamic expectedValue = condition.expectedValue?.first;
    //   //final dynamic expectedValue = 'yes';
    //
    //   bool r = false;
    //
    //   switch (fbConditionFromString(condition.operator)) {
    //     case FBConditionType.EQUALS:
    //     //RLog.info('${answers}');
    //     //RLog.info('${inputValue} ${expectedValue}');
    //       r = inputValue == expectedValue;
    //       break;
    //     case FBConditionType.notEquals:
    //       r = inputValue != expectedValue;
    //       break;
    //     case FBConditionType.inList:
    //       r = condition.expectedValue?.contains(inputValue)??false;
    //       break;
    //     case FBConditionType.notInList:
    //       r = !(condition.expectedValue?.contains(inputValue)??false);
    //       break;
    //     case FBConditionType.lessThan:
    //       try {
    //         r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(expectedValue) < 0);
    //       } catch (_) {
    //         r = false;
    //       }
    //       break;
    //     case FBConditionType.greaterThan:
    //       try {
    //         r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(expectedValue) > 0);
    //       } catch (_) {
    //         r = false;
    //       }
    //       break;
    //     case FBConditionType.lessOrEqual:
    //       try {
    //         r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(expectedValue) <= 0);
    //       } catch (_) {
    //         r = false;
    //       }
    //       break;
    //     case FBConditionType.greaterOrEqual:
    //       try {
    //         r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(expectedValue) >= 0);
    //       } catch (_) {
    //         r = false;
    //       }
    //       break;
    //     case FBConditionType.between:
    //     // expect Map {'min': x, 'max': y} or List [min, max]
    //       try {
    //         final min = condition.expectedValue?[0]??null;
    //         final max = condition.expectedValue?[1]??null;
    //         if (min == null || max == null) {
    //           r = false;
    //         } else {
    //           r = inputValue != null && (inputValue is Comparable) && (inputValue.compareTo(min) >= 0 && inputValue.compareTo(max) <= 0);
    //         }
    //       } catch (_) {
    //         r = false;
    //       }
    //       break;
    //     case FBConditionType.notBetween:
    //       try {
    //         final min = condition.expectedValue?[0]??null;
    //         final max = condition.expectedValue?[1]??null;
    //         if (min == null || max == null) {
    //           r = false;
    //         } else {
    //           r = inputValue == null ||
    //               !(inputValue is Comparable) ||
    //               !(inputValue.compareTo(min) >= 0 && inputValue.compareTo(max) <= 0);
    //         }
    //       } catch (_) {
    //         r = false;
    //       }
    //       break;
    //     case FBConditionType.isEmpty:
    //       r = inputValue == '' ||
    //           (inputValue is Iterable && inputValue.isEmpty) ||
    //           (inputValue is Map && inputValue.isEmpty) ||
    //           (inputValue == null);
    //       break;
    //     case FBConditionType.isNotEmpty:
    //       r = !(inputValue == '' ||
    //           (inputValue is Iterable && inputValue.isEmpty) ||
    //           (inputValue is Map && inputValue.isEmpty) ||
    //           (inputValue == null));
    //       break;
    //     case FBConditionType.isNull:
    //       r = inputValue == null;
    //       break;
    //     case FBConditionType.isNotNull:
    //       r = inputValue != null;
    //       break;
    //   }
    //
    //   results.add(r);
    // }
    if(results.isNotEmpty) {
      // if(results.length ==2) {
      //   RLog.info(results.toString());
      // }

      var isVisible = visibilityConditions?.first.logic == FBConditionLogic.AND.name ? results.every((e) => e) : results.any((e) => e);
      if (!isVisible && resetValueOnHide) {
        if (answers.containsKey(name) || (name != null && formKey.currentState?.fields[name]?.value != null)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (name != null && answers.containsKey(name)) {
              answers.remove(name);
            }
            if (name != null) {
              final fieldState = formKey.currentState?.fields[name];
              if (fieldState != null && fieldState.value != null) {
                fieldState.didChange(null);
                print('$name is null');
              }
            }
          });
        }
      }
      return isVisible;
    } else {
      return true;
    }
  }

}

class Images {
  Images({
    this.name,
    this.url,});

  Images.fromJson(dynamic json) {
    name = json['name'];
    url = json['url'];
  }
  String? name;
  String? url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['url'] = url;
    return map;
  }

}

class FieldOption {
  FieldOption({
    this.title,
    this.name,
    this.value,
    this.weight,
    this.icon,});

  FieldOption.fromJson(dynamic json) {
    title = json['title'];
    name = json['name'];
    value = json['value'];
    weight = json['weight'];
    icon = json['icon'];
  }
  String? title;
  String? name;
  String? value;
  int? weight;
  String? icon;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['name'] = name;
    map['value'] = value;
    map['weight'] = weight;
    map['icon'] = icon;
    return map;
  }
  static fromJsonList(list) => List<FieldOption>.from(list.map((x) => FieldOption.fromJson(x)));

}
