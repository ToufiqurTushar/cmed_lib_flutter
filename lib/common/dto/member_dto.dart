import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:cmed_lib_flutter/common/helper/CalanderUtil.dart';
import 'package:cmed_lib_flutter/common/helper/digit_converter.dart';
import 'package:cmed_lib_flutter/common/helper/utils.dart';
import 'package:uuid/validation.dart';
import 'additional_information.dart';
import 'package:cmed_lib_flutter/common/dto/customer_dto.dart';

class MemberDTO {
  String? localId;
  String? username;
  String? photo;
  int? parentUserId;
  String? parentUserPhone;
  String? parentUsername;
  int? serverId;
  int? userId;
  int? createdById;
  String? userUuid;
  String? nidNumber;
  String? householdLocalId;
  int? householdServerId;
  int? gender;
  bool isHouseholdHead;
  bool isFamilyMember;
  String? email;
  int? birthday;
  String? memberId;
  String? firstNameEn;
  String? firstNameBn;
  String? lastNameBn;
  String? lastNameEn;
  int? relationWithHouseHolder;
  String? relationTitleBn;
  String? relationTitleEn;
  int? primaryOccupation;
  String? phone;
  bool? isGovtOfficial;
  bool? isPoor;
  bool? isFreedomFighter;
  bool? hasHighBloodPressure;
  bool? isDiabetic;
  bool? hasAsthma;
  bool? hasCOPD;
  bool? hasKidneyDisease;
  bool? hasHeartDisease;
  bool? hasStroke;
  bool? hasCancer;
  bool? hasDisability;
  List<DisabilitiesDTO>? disabilities;
  bool? hasAnemia;
  int? bloodGroup;
  String? bloodGroupString;
  int? educationQualification;
  int? companyId;
  int? age;
  RelationWithHouseholdHeadObj? relationWithHouseholdHeadObj;
  String? religion;
  String? religionBranch;
  String? education;
  String? occupation;
  double? income;
  AdditionalInformation? additionalInformation;
  String? maritalStatus;
  bool? doesEarn;
  bool? doesStudy;
  String? educationInstitutionLevel;
  String get livingStatus => (dead == true || (dateOfDeath != null && dateOfDeath! > 0)) ? 'DEAD' : 'ALIVE';
  set livingStatus(dynamic value) {
    dead = (value == true || value?.toString().toUpperCase() == 'DEAD' || value?.toString().toUpperCase() == 'DEATH');
  }
  bool? dead;
  int? dateOfDeath;
  String? birthCertificateNumber;
  double? height;
  double? weight;


  MemberDTO({
    this.username,
    this.photo,
    this.localId,
    this.parentUserId,
    this.parentUserPhone,
    this.parentUsername,
    this.companyId,
    this.serverId,
    this.userId,
    this.createdById,
    this.userUuid,
    this.nidNumber,
    this.householdLocalId,
    this.householdServerId,
    this.gender,
    this.isHouseholdHead = false,
    this.isFamilyMember = false,
    this.email,
    this.birthday,
    this.memberId,
    this.firstNameEn,
    this.firstNameBn,
    this.lastNameBn,
    this.lastNameEn,
    this.relationWithHouseHolder,
    this.relationTitleBn,
    this.relationTitleEn,
    this.primaryOccupation,
    this.phone,
    this.isGovtOfficial,
    this.isPoor,
    this.isFreedomFighter,
    this.hasHighBloodPressure,
    this.isDiabetic,
    this.hasAsthma,
    this.hasCOPD,
    this.hasKidneyDisease,
    this.hasHeartDisease,
    this.hasStroke,
    this.hasCancer,
    this.hasDisability,
    this.disabilities,
    this.hasAnemia,
    this.bloodGroup,
    this.bloodGroupString,
    this.educationQualification,
    this.relationWithHouseholdHeadObj,
    this.religion,
    this.religionBranch,
    this.education,
    this.occupation,
    this.income,
    this.maritalStatus,
    this.additionalInformation,
    this.doesEarn,
    this.doesStudy,
    this.educationInstitutionLevel,
    this.height,
    this.weight,
    dynamic livingStatus,
    bool? dead,
    this.dateOfDeath,
    this.birthCertificateNumber,
  }) : dead = dead ?? (livingStatus != null ? (livingStatus == true || livingStatus?.toString().toUpperCase() == 'DEAD' || livingStatus?.toString().toUpperCase() == 'DEATH') : null);

  // Generate a random UUID
  // static String _generateUUID() {
  //   return Uuid().v4();
  // }

  // Convert JSON to Member
  factory MemberDTO.fromJson(Map<String, dynamic> json) {
    return MemberDTO(
      username: json['username'],
      photo: json['photo'],
      localId: json['uuid'],
      parentUserId: json['parent_user_id'],
      parentUserPhone: json['parent_user_phone'],
      parentUsername: json['parent_username'],
      companyId: json['company_id'],
      serverId: json['id'],
      userId: json['user_id'],
      createdById: json['created_by_id'],
      userUuid: json['user_uuid'] ,
      nidNumber: json['nid_number'],
      householdLocalId: json['household_uuid'],
      householdServerId: json['household_id'],
      gender: json['gender'],
      isHouseholdHead: json['household_head'] ?? false,
      isFamilyMember: json['is_family_member'] ?? false,
      email: json['email'],
      birthday: json['birthday'],
      memberId: json['member_id'],
      firstNameBn: json['first_name_bn'],
      firstNameEn: json['first_name_en'],
      lastNameBn: json['last_name_bn'],
      lastNameEn: json['last_name_en'],
      relationWithHouseHolder: json['relation_with_household_head'],
      relationTitleBn: json['relation_title_bn'],
      relationTitleEn: json['relation_title_en'],
      primaryOccupation: json['primary_occupation'] ?? 1,
      phone: json['phone'],
      isGovtOfficial: json['is_govt_official'],
      isPoor: json['is_poor'],
      isFreedomFighter: json['freedom_fighter'],
      hasHighBloodPressure: json['hypertensive'],
      isDiabetic: json['diabetic'],
      hasAsthma: json['has_asthma'],
      hasCOPD: json['has_copd'],
      hasKidneyDisease: json['has_kidney_disease'],
      hasHeartDisease: json['has_cardiovascular_disease'],
      hasStroke: json['had_stroke'],
      hasCancer: json['has_cancer'],
      hasDisability: json['disable'],
      disabilities: (json['disabilities'] as List?)
          ?.map((d) => DisabilitiesDTO.fromJson(d))
          .toList(),
      hasAnemia: json['has_anemia'],
      bloodGroup: json['blood_group'],
      bloodGroupString: null, // Assuming you will set this separately
      educationQualification: json['educational_qualification'] ?? 1,
      relationWithHouseholdHeadObj: json['relation_with_household_head_obj'] != null
          ? RelationWithHouseholdHeadObj.fromJson(json['relation_with_household_head_obj'])
          : null,
      religion: json['religion'],
      education: json['education'],
      occupation: json['occupation'],
      maritalStatus: json['marital_status'],
      religionBranch: json['religion_branch'],
      additionalInformation: json['additional_information'] != null ? AdditionalInformation.fromJson(json['additional_information']) : null,
      income: json['income'],
      doesEarn: json['does_earn'],
      doesStudy: json['does_study'],
      height: json['height'],
      weight: json['weight'],
      educationInstitutionLevel: json['education_institution_level'],
      dead: (json['dead'] == true || json['living_status'] == false || json['living_status']?.toString().toUpperCase() == 'DEAD' || json['living_status']?.toString().toUpperCase() == 'DEATH' || (json['date_of_death'] != null && json['date_of_death'] > 0)),
      dateOfDeath: (json['dead'] == true || json['living_status'] == false || json['living_status']?.toString().toUpperCase() == 'DEAD' || json['living_status']?.toString().toUpperCase() == 'DEATH' || (json['date_of_death'] != null && json['date_of_death'] > 0)) ? json['date_of_death'] : null,
      birthCertificateNumber: json['birth_certificate_number'],
    );
  }

  // Convert Member to JSON
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'photo': photo,
      'uuid': localId,
      'parent_user_id': parentUserId,
      'parent_user_phone': parentUserPhone,
      'parent_username': parentUsername,
      'company_id': companyId,
      'id': serverId,
      'user_id': userId,
      'created_by_id': createdById,
      'user_uuid': userUuid,
      'nid_number': nidNumber,
      'household_uuid': householdLocalId,
      'household_id': householdServerId,
      'gender': gender,
      'household_head': isHouseholdHead,
      'is_family_member': isFamilyMember,
      'email': email,
      'birthday': birthday,
      'member_id': memberId,
      'first_name_bn': firstNameBn,
      'first_name_en': firstNameEn,
      'last_name_bn': lastNameBn,
      'last_name_en': lastNameEn,
      'relation_with_household_head': relationWithHouseHolder,
      'relation_title_bn': relationTitleBn,
      'relation_title_en': relationTitleEn,
      'primary_occupation': primaryOccupation,
      'phone': phone,
      'is_govt_official': isGovtOfficial,
      'is_poor': isPoor,
      'freedom_fighter': isFreedomFighter,
      'hypertensive': hasHighBloodPressure,
      'diabetic': isDiabetic,
      'has_asthma': hasAsthma,
      'has_copd': hasCOPD,
      'has_kidney_disease': hasKidneyDisease,
      'has_cardiovascular_disease': hasHeartDisease,
      'had_stroke': hasStroke,
      'has_cancer': hasCancer,
      'disable': hasDisability,
      'disabilities': disabilities?.map((e) => e.toJson()).toList(),
      'has_anemia': hasAnemia,
      'blood_group': bloodGroup,
      'educational_qualification': educationQualification,
      'relation_with_household_head_obj': relationWithHouseholdHeadObj?.toJson(),
      'religion': religion,
      'occupation': occupation,
      'education': education,
      'marital_status': maritalStatus,
      'income': income,
      'religion_branch': religionBranch,
      'additional_information': additionalInformation?.toJson(),
      'does_earn': doesEarn,
      'does_study': doesStudy,
      'height': height,
      'weight': weight,
      'education_institution_level': educationInstitutionLevel,
      'dead': (dead == true || (dateOfDeath != null && dateOfDeath! > 0)),
      'date_of_death': (dead == true || (dateOfDeath != null && dateOfDeath! > 0)) ? dateOfDeath : null,
      'birth_certificate_number': birthCertificateNumber,
    };
  }



  CustomerDTO toCustomer() {
    return CustomerDTO(
      username: username,
      photo: photo,
      imageUrl: photo,
      userId: userId,
      firstName: firstNameEn,
      firstNameBn: firstNameBn,
      lastName: lastNameEn,
      lastNameBn: lastNameBn,
      gender: gender,
      bloodGroup: bloodGroup,
      birthDate: birthday,
      age: age,
      isDiabetic: isDiabetic,
      isHypertensive: hasHighBloodPressure,
      hasAsthma: hasAsthma,
      hasCOPD: hasCOPD,
      hasKidneyDisease: hasKidneyDisease,
      hasHeartDisease: hasHeartDisease,
      hasStroke: hasStroke,
      hasCancer: hasCancer,
      hasDisability: hasDisability,
      disabilities: disabilities,
      hasAnemia: hasAnemia,
      phone: phone,
      // TODO: ADD IT LATER.:
      //   agentId : pref.agentServerId().get()?.toInt(),
      //   companyId : pref.companyId().get(),
      memberId: serverId,
      isFreedomFighter: isFreedomFighter,
      isPoor: isPoor,
      isGovtOfficial: isGovtOfficial,
      isFamilyMember: isHouseholdHead == false,
      householdId: householdServerId,
      householdUuid: householdLocalId,
      companyId: companyId,
      parentUserId: parentUserId,
      parentUserPhone: parentUserPhone,
      parentUsername: parentUsername,
      religion: religion,
      occupation: occupation,
      education: education,
      maritalStatus: maritalStatus,
      income: income,
      religionBranch: religionBranch,
      additionalInformation: additionalInformation,
      email: email,
      isHouseholdHead: isHouseholdHead,
      doesEarn: doesEarn,
      doesStudy: doesStudy,
      educationInstitutionLevel: educationInstitutionLevel,
      dead: dead,
      dateOfDeath: dateOfDeath,
      birthCertificateNumber: birthCertificateNumber,
      relationWithHouseHolder: relationWithHouseHolder,
      relationWithHouseholdHeadObj: relationWithHouseholdHeadObj,
      heightCentimeter: height,
      weight: weight
    );
  }

  String getFullName() {
    String nameEn = "${firstNameEn ?? ""} ${lastNameEn ?? ""}".trim();
    String nameBn = "${firstNameBn ?? ""} ${lastNameBn ?? ""}".trim();

    if (Utils.isLocaleBn()) {
      if (nameBn.isNotEmpty) return nameBn;
      return nameEn;
    } else {
      if (nameEn.isNotEmpty) return nameEn;
      return nameBn;
    }
  }

  String getAgeString() {
    if (birthday != null && birthday != 0) {
      DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(birthday!);
      String ageStr = CalendarUtil.instance.getFullAgeString(dateTime);
      if (ageStr.isNotEmpty) {
        if (Utils.isLocaleBn()) {
          ageStr = DigitConverter.convertToLocalizedNumbers(ageStr);
          ageStr = ageStr.replaceAll('Y', ' বছর').replaceAll('M', ' মাস').replaceAll('D', ' দিন');
        }
        return "($ageStr)";
      }
    }
    if (age != null && age! > 0) {
      if (Utils.isLocaleBn()) {
        return "(${DigitConverter.convertIntToLocalizedNumber(age!)} বছর)";
      }
      return "(${age}Y)";
    }
    return "";
  }

  // String getPhoneNumber() {
  //   final phone = this.phone ?? '';
  //
  //   return Language.isEnglishSelected
  //       ? phone
  //       : LanguageUtil.getDigitBanglaFromEnglish(phone);
  // }

  String getValidUsername() {
    bool isValid = UuidValidation.isValidUUID(fromString: username??"");
    if (isValid) {
      return parentUsername??username??'';
    } else {
      return username??"";
    }
  }

  String getGenderString() {
    switch (gender) {
      case 1:
        return 'Male'; // Replace with localized string
      case 2:
        return 'Female'; // Replace with localized string
      default:
        return 'Other'; // Replace with localized string
    }
  }

  String genderSvgIcon() {
    return gender == 1
        ? 'assets/images/ic_male.svg'
        : gender == 2
        ? 'assets/images/ic_female.svg'
        : 'assets/images/ic_transgender.svg';
    }
}



class RelationWithHouseholdHeadObj {
   String? labelBn;
  String? labelEn;
  int? type;
  int? id;

  RelationWithHouseholdHeadObj({
    required this.labelBn,
    required this.labelEn,
    required this.type,
    required this.id,
  });

  factory RelationWithHouseholdHeadObj.fromJson(Map<String, dynamic> json) {
    return RelationWithHouseholdHeadObj(
      labelBn: json['labelBn'] ?? json['label_bn'] ?? '',
      labelEn: json['labelEn'] ?? json['label_en'] ?? '',
      type: json['type'] ?? 0,
      id: json['id'] ?? json['value'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'labelBn': labelBn,
      'labelEn': labelEn,
      'type': type,
      'id': id,
    };
  }
}
