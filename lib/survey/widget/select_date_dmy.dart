import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../../common/helper/utils.dart';
import '../dto/field_dto.dart';
import '../survey_manager_logic.dart';
import 'item_label.dart';

Widget SelectDateDMY({
  Key? key,
  required Field field,
  required BuildContext context,
  required GlobalKey<FormBuilderState> formKey,
  double elevation = 0,
  double padding = 0,
  Function? onChanged,
}) {
  return SelectDateDMYWidget(
    key: key ?? ValueKey('select_date_dmy_${field.name}'),
    field: field,
    formKey: formKey,
    elevation: elevation,
    padding: padding,
    onChanged: onChanged,
  );
}

class SelectDateDMYWidget extends StatefulWidget {
  final Field field;
  final GlobalKey<FormBuilderState> formKey;
  final double elevation;
  final double padding;
  final Function? onChanged;

  const SelectDateDMYWidget({
    super.key,
    required this.field,
    required this.formKey,
    this.elevation = 0,
    this.padding = 0,
    this.onChanged,
  });

  @override
  State<SelectDateDMYWidget> createState() => _SelectDateDMYWidgetState();
}

class _SelectDateDMYWidgetState extends State<SelectDateDMYWidget> {
  final TextEditingController _textController = TextEditingController();
  String _selectedUnit = 'd';
  String? _currentValue;

  @override
  void initState() {
    super.initState();
    _initFromDefault();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _syncDmyAnswer();
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  String _normalizeUnit(dynamic rawUnit) {
    final u = rawUnit?.toString().trim().toLowerCase() ?? '';
    if (u.startsWith('y')) return 'y';
    if (u.startsWith('m')) return 'm';
    return 'd';
  }

  String _unitOutputLabel(String unit) {
    switch (unit) {
      case 'y':
        return 'Years';
      case 'm':
        return 'Months';
      case 'd':
      default:
        return 'Days';
    }
  }

  String? _formatOutput(int? value, String unit) {
    if (value == null) return null;
    return '$value ${_unitOutputLabel(unit)}';
  }

  void _syncDmyAnswer() {
    final name = widget.field.name;
    if (name == null) return;
    final dmyField = widget.field.fields?.firstOrNull;
    if (dmyField != null) {
      dmyField.defaultValue = _selectedUnit;
    }
    final dmyKey = (dmyField?.name != null && dmyField!.name!.isNotEmpty)
        ? dmyField.name!
        : '${name}_dmy';
    if (Get.isRegistered<SurveyManagerLogic>()) {
      Get.find<SurveyManagerLogic>().answers[dmyKey] = _selectedUnit;
    }
  }

  void _initFromDefault() {
    final dmyDefault = widget.field.fields?.firstOrNull?.defaultValue;
    final hasExplicitUnit = dmyDefault != null && dmyDefault.toString().trim().isNotEmpty;
    if (hasExplicitUnit) {
      _selectedUnit = _normalizeUnit(dmyDefault);
    }

    final defaultVal = widget.field.defaultValue;
    if (defaultVal == null) return;

    int? epoch;
    if (defaultVal is int) {
      if (defaultVal >= 0 && defaultVal < 100000) {
        _currentValue = _formatOutput(defaultVal, _selectedUnit);
        _textController.text = '$defaultVal';
        return;
      }
      epoch = defaultVal;
    } else if (defaultVal is num) {
      final intVal = defaultVal.toInt();
      if (intVal >= 0 && intVal < 100000) {
        _currentValue = _formatOutput(intVal, _selectedUnit);
        _textController.text = '$intVal';
        return;
      }
      epoch = intVal;
    } else if (defaultVal is DateTime) {
      epoch = defaultVal.millisecondsSinceEpoch;
    } else {
      final str = defaultVal.toString().trim();
      if (str.isEmpty) return;

      final parts = str.split(RegExp(r'\s+'));
      if (parts.length >= 2) {
        final numVal = int.tryParse(parts[0]);
        if (numVal != null) {
          _textController.text = '$numVal';
          if (!hasExplicitUnit) {
            _selectedUnit = _normalizeUnit(parts[1]);
          }
          _currentValue = _formatOutput(numVal, _selectedUnit);
          return;
        }
      }

      final directInt = int.tryParse(str);
      if (directInt != null && directInt >= 0 && directInt < 100000) {
        _currentValue = _formatOutput(directInt, _selectedUnit);
        _textController.text = '$directInt';
        return;
      }

      epoch = directInt ?? DateTime.tryParse(str)?.millisecondsSinceEpoch;
    }

    if (epoch != null) {
      final dt = DateTime.fromMillisecondsSinceEpoch(epoch);
      final diffDays = DateTime.now().difference(dt).inDays.abs();
      if (!hasExplicitUnit) {
        if (diffDays >= 365) {
          _selectedUnit = 'y';
        } else if (diffDays >= 30) {
          _selectedUnit = 'm';
        } else {
          _selectedUnit = 'd';
        }
      }
      final int computedVal;
      if (_selectedUnit == 'y') {
        computedVal = (diffDays / 365).floor();
      } else if (_selectedUnit == 'm') {
        computedVal = (diffDays / 30).floor();
      } else {
        computedVal = diffDays;
      }
      _currentValue = _formatOutput(computedVal, _selectedUnit);
      _textController.text = '$computedVal';
    }
  }

  void _emitValue(FormFieldState<dynamic> fieldState) {
    _syncDmyAnswer();
    final raw = _textController.text.trim();
    final parsed = int.tryParse(raw);
    _currentValue = _formatOutput(parsed, _selectedUnit);
    fieldState.didChange(_currentValue);
  }

  Widget _buildUnitButton({
    required String label,
    required String unit,
    required double leftPadding,
    required FormFieldState<dynamic> fieldState,
  }) {
    final isSelected = _selectedUnit == unit;
    final primaryColor = Theme.of(context).primaryColor;
    final isReadOnly = widget.field.readOnly ?? false;

    return Padding(
      padding: EdgeInsets.only(left: leftPadding, bottom: 12),
      child: InkWell(
        onTap: isReadOnly
            ? null
            : () {
                setState(() {
                  _selectedUnit = unit;
                });
                _emitValue(fieldState);
              },
        child: Container(
          width: 60,
          height: 42,
          decoration: BoxDecoration(
            color: isSelected ? primaryColor : Colors.white,
            border: Border.all(color: primaryColor),
            borderRadius: const BorderRadius.all(Radius.circular(4)),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final field = widget.field;
    final isReadOnly = field.readOnly ?? false;

    return Card(
      elevation: widget.elevation,
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(widget.padding),
        child: Column(
          children: [
            if (field.label != null) ItemLabel(field),
            FormBuilderField<dynamic>(
              name: field.name!,
              initialValue: _currentValue,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: FormBuilderValidators.compose([
                ValidationWrapper(
                  FormBuilderValidators.required(),
                  isRequired: field.required,
                ),
              ]),
              onChanged: (val) {
                widget.onChanged?.call(val);
              },
              builder: (FormFieldState<dynamic> fieldState) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            height: 42,
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColorLight,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: TextField(
                              controller: _textController,
                              readOnly: isReadOnly,
                              keyboardType: const TextInputType.numberWithOptions(
                                decimal: false,
                                signed: false,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(2),
                              ],
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                                hintText: (field.hint != null && field.hint!.isNotEmpty)
                                    ? field.hint!
                                    : (field.label ?? ''),
                                hintStyle: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              onChanged: (value) {
                                final trimmed = value.replaceFirst(RegExp(r'^0+(?=.)'), '');
                                if (trimmed != value) {
                                  _textController.value = TextEditingValue(
                                    text: trimmed,
                                    selection: TextSelection.collapsed(
                                      offset: trimmed.length,
                                    ),
                                  );
                                }
                                _emitValue(fieldState);
                              },
                            ),
                          ),
                        ),
                        _buildUnitButton(
                          label: 'label_dd'.tr,
                          unit: 'd',
                          leftPadding: 8.0,
                          fieldState: fieldState,
                        ),
                        _buildUnitButton(
                          label: 'label_mm'.tr,
                          unit: 'm',
                          leftPadding: 4.0,
                          fieldState: fieldState,
                        ),
                        _buildUnitButton(
                          label: 'label_yy'.tr,
                          unit: 'y',
                          leftPadding: 4.0,
                          fieldState: fieldState,
                        ),
                      ],
                    ),
                    if (fieldState.errorText != null)
                      Padding(
                        padding: const EdgeInsets.only(left: 2, top: 4),
                        child: Text(
                          fieldState.errorText!,
                          style: const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ),
                  ],
                );
              },
            ),
            if ((field.description?.isNotEmpty ?? false) && !isReadOnly)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  field.description!,
                  textAlign: TextAlign.left,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
