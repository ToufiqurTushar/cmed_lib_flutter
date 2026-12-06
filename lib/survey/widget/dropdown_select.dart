import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../dto/field_dto.dart';
import 'item_label.dart';

Widget DropdownSelect({
    required Field field,
    required context,
    required GlobalKey<FormBuilderState> formKey,
    double elevation = 0,
    double padding = 0,
    Function? onChanged
  }) {
  final validValues = field.options?.map((o) => o.value).toSet() ?? const {};
  final initialValue = (field.defaultValue != null && validValues.contains(field.defaultValue))
      ? field.defaultValue
      : null;

  return Card(
    elevation: elevation,
    margin: EdgeInsets.all(0),
    color: Colors.white,
    child: Padding(
      padding: EdgeInsets.all(padding),
      child: ListBody(
          children: [
            if(field.label != null) ItemLabel(field),
            Theme(
              data: Theme.of(context).copyWith(
                radioTheme: Theme.of(context).radioTheme.copyWith(
                  fillColor: MaterialStateProperty.all(Colors.black),
                ),
              ),
              child: Container(
                padding: EdgeInsets.only(left: 12, right: 4),
                color: Theme.of(context).primaryColorLight,
                child: FormBuilderDropdown<dynamic>(
                  //enabled: parentCondition,
                  initialValue: initialValue,
                  name: field.name!,
                  items: field.options!.map((FieldOption option) => DropdownMenuItem(
                    value: option.value,
                    child: Container(padding: const EdgeInsets.symmetric(vertical: 4),width:field.options?.length == 2? Get.width*.3: null, child: Align(alignment: Alignment.centerLeft, child: Text(option.title!, textAlign: TextAlign.left,)),),
                  )).toList(growable: false),
                  //wrapAlignment: WrapAlignment.start,
                  isDense:false,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    fillColor: Theme.of(context).primaryColorLight,
                    filled: true,
                    isDense: true,
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent, width: 0.5),
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent, width: 0.5),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent, width: 0.5),
                    ),
                    focusedErrorBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent, width: 0.5),
                    ),
                  ),
                  hint: Text((field.hint!=null && field.hint!.isNotEmpty)?field.hint!:"Select".tr, style: TextStyle(color: Colors.grey, fontSize: 14),),
                  //activeColor: Theme.of(context).primaryColor,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: (val) {
                    if(onChanged != null) {
                      onChanged(val);
                    }
                  },
                  valueTransformer: null,
                  //controlAffinity: ControlAffinity.leading,
                  validator: field.required!? FormBuilderValidators.compose([
                    FormBuilderValidators.required(errorText: 'Select'.tr)
                  ]) : null,

                ),
              ),
            ),
            if ((field.description?.isNotEmpty ?? false) && !(field.readOnly ?? false)) Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 4),
              child: Text(field.description!, textAlign: TextAlign.left,),
            ),
          ]
      ),
    ),
  );
}
