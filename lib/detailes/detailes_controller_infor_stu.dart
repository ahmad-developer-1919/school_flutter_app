import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailesControllerStudents {
  int? id;
  final int classid;
  final int year;
  final int className;
  bool isEditing = false;
  String firstName = '';
  String baseNumber = '';
  DetailesControllerStudents({
    required this.year,
    required this.className,
    required this.classid,
  });

  DetailesControllerStudents.fromMap(Map<String, dynamic> m)
    : id = m['id'] as int,
      classid = m['classid'],
      year = m['year'],
      className = m['className'],
      firstName = m['firstName'].toString(),
      baseNumber = m['baseNumber'].toString();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'classid': classid,
      'year': year,
      'className': className,
      'firstName': firstName,
      'baseNumber': baseNumber,
    };
  }
}

class DetailesControllerUsers {
  int? id;
  int? status;
  String? date;
  String? warning;
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController locationSchool = TextEditingController();
  final TextEditingController schoolName = TextEditingController();
  final TextEditingController managerName = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController email = TextEditingController();

  void fromMap(Map<String, dynamic> m) {
    id = int.tryParse(m['id']);
    username.text = m['user_name'].toString();
    password.text = m['password'].toString();
    locationSchool.text = m['location_school'].toString();
    schoolName.text = m['school_name'].toString();
    managerName.text = m['manager_name'].toString();
    phoneNumber.text = m['phone_number'].toString();
    email.text = m['email'].toString();
    status = int.tryParse(m['user_status']);
    date = m['time'].toString();
    warning = m['warning'];
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_name': username.text,
      'password': password.text,
      'email': email.text,
      'school_name': schoolName.text,
      'location_school': locationSchool.text,
      'manager_name': managerName.text,
      'phone_number': phoneNumber.text,
      'user_status': status,
      'time': date,
      'warning': warning,
    };
  }
}

class DetailesControllerInforStu {
  int? id;
  String? oldBaseNumber;
  String? image1;
  String? image2;
  String? image3;
  final TextEditingController firstName;
  final TextEditingController baseNumber;
  final TextEditingController lastName;
  final TextEditingController gender;
  final TextEditingController age;
  final TextEditingController studentPhone;
  final TextEditingController fatherName;
  final TextEditingController grandFather;
  final TextEditingController uncleName;
  final TextEditingController cousinName;
  final TextEditingController relativePhone;
  final TextEditingController address;
  final TextEditingController note;
  bool isEditing = false;
  DetailesControllerInforStu({this.id, TextEditingController? baseNumber})
    : firstName = TextEditingController(text: "${'first_name'.tr}"),
      baseNumber = baseNumber ?? TextEditingController(text: "${'base_number'.tr}"),
      lastName = TextEditingController(text: ""),
      gender = TextEditingController(text: ""),
      age = TextEditingController(text: ""),
      studentPhone = TextEditingController(text: ""),
      fatherName = TextEditingController(text: ""),
      grandFather = TextEditingController(text: ""),
      uncleName = TextEditingController(text: ""),
      cousinName = TextEditingController(text: ""),
      relativePhone = TextEditingController(text: ""),
      address = TextEditingController(text: ""),
      note = TextEditingController(text: "");

  void fromMap(Map<String, dynamic> m) {
    id = m['id'] as int;
    image1 = m['image1'].toString();
    image2 = m['image2'].toString();
    image3 = m['image3'].toString();
    firstName.text = m['firstName'].toString();
    baseNumber.text = m['baseNumber'].toString();
    lastName.text = m['lastName'].toString();
    gender.text = m['gender'].toString();
    age.text = m['age'].toString();
    studentPhone.text = m['studentPhone'].toString();
    fatherName.text = m['fatherName'].toString();
    grandFather.text = m['grandFather'].toString();
    uncleName.text = m['uncleName'].toString();
    cousinName.text = m['cousinName'].toString();
    relativePhone.text = m['relativePhone'].toString();
    address.text = m['address'].toString();
    note.text = m['note'].toString();
  }

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName.text,
      'baseNumber': baseNumber.text,
      'lastName': lastName.text,
      'gender': gender.text,
      'age': age.text,
      'studentPhone': studentPhone.text,
      'fatherName': fatherName.text,
      'grandFather': grandFather.text,
      'uncleName': uncleName.text,
      'cousinName': cousinName.text,
      'relativePhone': relativePhone.text,
      'address': address.text,
      'note': note.text,
      'image1': image1,
      'image2': image2,
      'image3': image3,
    };
  }

  void dispose() {
    firstName.dispose();
    baseNumber.dispose();
    lastName.dispose();
    gender.dispose();
    age.dispose();
    studentPhone.dispose();
    fatherName.dispose();
    grandFather.dispose();
    uncleName.dispose();
    cousinName.dispose();
    relativePhone.dispose();
    address.dispose();
    note.dispose();
  }
}

class DetailesControllerNotice {
  int id;
  int year;
  int className;
  String firstName;
  String? fatherName;
  String baseNumber;
  final TextEditingController fquran;
  final TextEditingController freligiousEducation;
  final TextEditingController fdari;
  final TextEditingController fmathematic;
  final TextEditingController fscience;
  final TextEditingController fchemistry;
  final TextEditingController fbiology;
  final TextEditingController fphysics;
  final TextEditingController fenglish;
  final TextEditingController fpashto;
  final TextEditingController fhistory;
  final TextEditingController fcomputer;
  final TextEditingController fgeography;
  final TextEditingController farabic;
  final TextEditingController fgeology;
  final TextEditingController flifeSkills;
  final TextEditingController fart;
  final TextEditingController fgoodHandwriting;
  final TextEditingController fsports;
  final TextEditingController fethics;
  double? ftotal;
  double? fpercentage;
  String? fresult;
  String? fdegree;

  final TextEditingController officeNote;

  final TextEditingController squran;
  final TextEditingController sreligiousEducation;
  final TextEditingController sdari;
  final TextEditingController smathematic;
  final TextEditingController sscience;
  final TextEditingController schemistry;
  final TextEditingController sbiology;
  final TextEditingController sphysics;
  final TextEditingController senglish;
  final TextEditingController spashto;
  final TextEditingController shistory;
  final TextEditingController scomputer;
  final TextEditingController sgeography;
  final TextEditingController sarabic;
  final TextEditingController sgeology;
  final TextEditingController slifeSkills;
  final TextEditingController sart;
  final TextEditingController sgoodHandwriting;
  final TextEditingController ssports;
  final TextEditingController sethics;
  double? stotal;
  double? spercentage;
  String? sresult;
  String? sdegree;

  final TextEditingController firstHalfPresent;
  final TextEditingController firstHalfAbsent;
  final TextEditingController firstHalfPatient;
  final TextEditingController firstHalfPermission;
  final TextEditingController secondHalfPresent;
  final TextEditingController secondHalfAbsent;
  final TextEditingController secondHalfPatient;
  final TextEditingController secondHalfPermission;
  int? tpresent;
  int? tabsent;
  int? tpatient;
  int? tpermission;

  int? total;
  double? tpercentage;
  int? tquran;
  int? treligion;
  int? tdari;
  int? tmath;
  int? tchemistry;
  int? tbiology;
  int? tphysics;
  int? tenglish;
  int? tcomputer;
  int? thistory;
  int? tgeography;
  int? tpashto;
  int? tgeology;
  int? tsport;
  int? tethics;
  int? tscience;
  int? tarabic;
  int? tlifeskills;
  int? tart;
  int? tgoodwrite;

  DetailesControllerNotice({
    required this.id,
    required this.year,
    required this.className,
    required this.firstName,
    required this.baseNumber,
  }) : fquran = TextEditingController(text: ""),
       freligiousEducation = TextEditingController(text: ""),
       fdari = TextEditingController(text: ""),
       fmathematic = TextEditingController(text: ""),
       fscience = TextEditingController(text: ""),
       fchemistry = TextEditingController(text: ""),
       fbiology = TextEditingController(text: ""),
       fphysics = TextEditingController(text: ""),
       fenglish = TextEditingController(text: ""),
       fpashto = TextEditingController(text: ""),
       fhistory = TextEditingController(text: ""),
       fcomputer = TextEditingController(text: ""),
       fgeography = TextEditingController(text: ""),
       farabic = TextEditingController(text: ""),
       fgeology = TextEditingController(text: ""),
       flifeSkills = TextEditingController(text: ""),
       fart = TextEditingController(text: ""),
       fgoodHandwriting = TextEditingController(text: ""),
       fsports = TextEditingController(text: ""),
       fethics = TextEditingController(text: ""),

       officeNote = TextEditingController(text: ""),

       squran = TextEditingController(text: ""),
       sreligiousEducation = TextEditingController(text: ""),
       sdari = TextEditingController(text: ""),
       smathematic = TextEditingController(text: ""),
       sscience = TextEditingController(text: ""),
       schemistry = TextEditingController(text: ""),
       sbiology = TextEditingController(text: ""),
       sphysics = TextEditingController(text: ""),
       senglish = TextEditingController(text: ""),
       spashto = TextEditingController(text: ""),
       shistory = TextEditingController(text: ""),
       scomputer = TextEditingController(text: ""),
       sgeography = TextEditingController(text: ""),
       sarabic = TextEditingController(text: ""),
       sgeology = TextEditingController(text: ""),
       slifeSkills = TextEditingController(text: ""),
       sart = TextEditingController(text: ""),
       sgoodHandwriting = TextEditingController(text: ""),
       ssports = TextEditingController(text: ""),
       sethics = TextEditingController(text: ""),

       firstHalfPresent = TextEditingController(text: ""),
       firstHalfAbsent = TextEditingController(text: ""),
       firstHalfPatient = TextEditingController(text: ""),
       firstHalfPermission = TextEditingController(text: ""),
       secondHalfPresent = TextEditingController(text: ""),
       secondHalfAbsent = TextEditingController(text: ""),
       secondHalfPatient = TextEditingController(text: ""),
       secondHalfPermission = TextEditingController(text: "");

  List<Listenable> get listenables => [
    fquran,
    freligiousEducation,
    fdari,
    fmathematic,
    fscience,
    fchemistry,
    fbiology,
    fphysics,
    fenglish,
    fpashto,
    fhistory,
    fcomputer,
    fgeography,
    farabic,
    fgeology,
    flifeSkills,
    fart,
    fgoodHandwriting,
    fsports,
    fethics,
    officeNote,
    squran,
    sreligiousEducation,
    sdari,
    smathematic,
    sscience,
    schemistry,
    sbiology,
    sphysics,
    senglish,
    spashto,
    shistory,
    scomputer,
    sgeography,
    sarabic,
    sgeology,
    slifeSkills,
    sart,
    sgoodHandwriting,
    ssports,
    sethics,
    firstHalfPresent,
    firstHalfAbsent,
    firstHalfPatient,
    firstHalfPermission,
    secondHalfPresent,
    secondHalfAbsent,
    secondHalfPatient,
    secondHalfPermission,
  ];

  void fillfromMap(Map<String, dynamic> m) {
    id = m['studentid'] as int;
    fatherName = m['fatherName'].toString();
    total = m['total'];
    fquran.text = m['fquran'].toString();
    freligiousEducation.text = m['freligion'].toString();
    fdari.text = m['fdari'].toString();
    fmathematic.text = m['fmath'].toString();
    fscience.text = m['fscience'].toString();
    fchemistry.text = m['fchemistry'].toString();
    fbiology.text = m['fbiology'].toString();
    fphysics.text = m['fphysics'].toString();
    fenglish.text = m['fenglish'].toString();
    fcomputer.text = m['fcomputer'].toString();
    fhistory.text = m['fhistory'].toString();
    fgeography.text = m['fgeography'].toString();
    farabic.text = m['farabic'].toString();
    fpashto.text = m['fpashto'].toString();
    fgeology.text = m['fgeology'].toString();
    flifeSkills.text = m['flifeSkills'].toString();
    fart.text = m['fart'].toString();
    fgoodHandwriting.text = m['fgoodwrite'].toString();
    fsports.text = m['fsport'].toString();
    fethics.text = m['fethics'].toString();
    officeNote.text = m['officeNote'].toString();
    squran.text = m['squran'].toString();
    sreligiousEducation.text = m['sreligion'].toString();
    sdari.text = m['sdari'].toString();
    smathematic.text = m['smath'].toString();
    sscience.text = m['sscience'].toString();
    schemistry.text = m['schemistry'].toString();
    sbiology.text = m['sbiology'].toString();
    sphysics.text = m['sphysics'].toString();
    senglish.text = m['senglish'].toString();
    scomputer.text = m['scomputer'].toString();
    shistory.text = m['shistory'].toString();
    sgeography.text = m['sgeography'].toString();
    sarabic.text = m['sarabic'].toString();
    spashto.text = m['spashto'].toString();
    sgeology.text = m['sgeology'].toString();
    slifeSkills.text = m['slifeSkills'].toString();
    sart.text = m['sart'].toString();
    sgoodHandwriting.text = m['sgoodwrite'].toString();
    ssports.text = m['ssport'].toString();
    sethics.text = m['sethics'].toString();
    firstHalfPresent.text = m['firsthalfpresent'].toString();
    firstHalfAbsent.text = m['firsthalfabsent'].toString();
    firstHalfPatient.text = m['firsthalfpatient'].toString();
    firstHalfPermission.text = m['firsthalfpermission'].toString();
    secondHalfPresent.text = m['secondhalfpresent'].toString();
    secondHalfAbsent.text = m['secondhalfabsent'].toString();
    secondHalfPatient.text = m['secondhalfpatient'].toString();
    secondHalfPermission.text = m['secondhalfpermission'].toString();
  }

  Map<String, dynamic> toMap({String? fatherName}) {
    return {
      'studentid': id,
      'year': year,
      'className': className,
      'firstName': firstName,
      'fatherName': fatherName,
      'baseNumber': baseNumber,
      'fquran': fquran.text,
      'freligion': freligiousEducation.text,
      'fdari': fdari.text,
      'fmath': fmathematic.text,
      'fscience': fscience.text,
      'fchemistry': fchemistry.text,
      'fbiology': fbiology.text,
      'fphysics': fphysics.text,
      'fenglish': fenglish.text,
      'fcomputer': fcomputer.text,
      'fhistory': fhistory.text,
      'fgeography': fgeography.text,
      'farabic': farabic.text,
      'fpashto': fpashto.text,
      'fgeology': fgeology.text,
      'flifeSkills': flifeSkills.text,
      'fart': fart.text,
      'fgoodwrite': fgoodHandwriting.text,
      'fsport': fsports.text,
      'fethics': fethics.text,
      'ftotal': ftotal,
      'fpercentage': fpercentage,
      'fresult': fresult,
      'fdegree': fdegree,

      'officeNote': officeNote.text,

      'squran': squran.text,
      'sreligion': sreligiousEducation.text,
      'sdari': sdari.text,
      'smath': smathematic.text,
      'sscience': sscience.text,
      'schemistry': schemistry.text,
      'sbiology': sbiology.text,
      'sphysics': sphysics.text,
      'senglish': senglish.text,
      'scomputer': scomputer.text,
      'shistory': shistory.text,
      'sgeography': sgeography.text,
      'sarabic': sarabic.text,
      'spashto': spashto.text,
      'sgeology': sgeology.text,
      'slifeSkills': slifeSkills.text,
      'sart': sart.text,
      'sgoodwrite': sgoodHandwriting.text,
      'ssport': ssports.text,
      'sethics': sethics.text,
      'stotal': stotal,
      'spercentage': spercentage,
      'sresult': sresult,
      'sdegree': sdegree,
      'firsthalfpresent': firstHalfPresent.text,
      'firsthalfabsent': firstHalfAbsent.text,
      'firsthalfpatient': firstHalfPatient.text,
      'firsthalfpermission': firstHalfPermission.text,
      'secondhalfpresent': secondHalfPresent.text,
      'secondhalfabsent': secondHalfAbsent.text,
      'secondhalfpatient': secondHalfPatient.text,
      'secondhalfpermission': secondHalfPermission.text,
      'tpresent': tpresent,
      'tabsent': tabsent,
      'tpatient': tpatient,
      'tpermission': tpermission,

      'tquran': tquran,
      'treligion': treligion,
      'tdari': tdari,
      'tmath': tmath,
      'tchemistry': tchemistry,
      'tbiology': tbiology,
      'tphysics': tphysics,
      'tenglish': tenglish,
      'tcomputer': tcomputer,
      'thistory': thistory,
      'tgeography': tgeography,
      'tpashto': tpashto,
      'tgeology': tgeology,
      'tsport': tsport,
      'tethics': tethics,
      'tscience': tscience,
      'tarabic': tarabic,
      'tlifeskills': tlifeskills,
      'tart': tart,
      'tgoodwrite': tgoodwrite,
      'total': total,
      'tpercentage': tpercentage,
    };
  }

  void dispose() {
    fquran.dispose();
    freligiousEducation.dispose();
    fdari.dispose();
    fmathematic.dispose();
    fscience.dispose();
    fchemistry.dispose();
    fbiology.dispose();
    fphysics.dispose();
    fenglish.dispose();
    fcomputer.dispose();
    fhistory.dispose();
    fgeography.dispose();
    farabic.dispose();
    fpashto.dispose();
    fgeology.dispose();
    flifeSkills.dispose();
    fart.dispose();
    fgoodHandwriting.dispose();
    fsports.dispose();
    fethics.dispose();

    squran.dispose();
    sreligiousEducation.dispose();
    sdari.dispose();
    smathematic.dispose();
    sscience.dispose();
    schemistry.dispose();
    sbiology.dispose();
    sphysics.dispose();
    senglish.dispose();
    scomputer.dispose();
    shistory.dispose();
    sgeography.dispose();
    sarabic.dispose();
    spashto.dispose();
    sgeology.dispose();
    slifeSkills.dispose();
    sart.dispose();
    sgoodHandwriting.dispose();
    ssports.dispose();
    sethics.dispose();

    firstHalfPresent.dispose();
    firstHalfAbsent.dispose();
    firstHalfPatient.dispose();
    firstHalfPermission.dispose();
    secondHalfPresent.dispose();
    secondHalfAbsent.dispose();
    secondHalfPatient.dispose();
    secondHalfPermission.dispose();
    officeNote.dispose();
  }
}
