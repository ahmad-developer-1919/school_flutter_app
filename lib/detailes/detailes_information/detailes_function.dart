import 'package:get/get_utils/src/extensions/export.dart';

import '../detailes_controller_infor_stu.dart';

class Calculate {
  final DetailesControllerNotice scores;
  Calculate({required this.scores});
  double get fquran => double.tryParse(scores.fquran.text) ?? 0.0;
  double get freligion =>
      double.tryParse(scores.freligiousEducation.text) ?? 0.0;
  double get fdari => double.tryParse(scores.fdari.text) ?? 0.0;
  double get fmath => double.tryParse(scores.fmathematic.text) ?? 0.0;
  double get fscience => double.tryParse(scores.fscience.text) ?? 0.0;
  double get fchemistry => double.tryParse(scores.fchemistry.text) ?? 0.0;
  double get fbiology => double.tryParse(scores.fbiology.text) ?? 0.0;
  double get fphysics => double.tryParse(scores.fphysics.text) ?? 0.0;
  double get fenglish => double.tryParse(scores.fenglish.text) ?? 0.0;
  double get fpashto => double.tryParse(scores.fpashto.text) ?? 0.0;
  double get fhistory => double.tryParse(scores.fhistory.text) ?? 0.0;
  double get fcomputer => double.tryParse(scores.fcomputer.text) ?? 0.0;
  double get fgeography => double.tryParse(scores.fgeography.text) ?? 0.0;
  double get farabic => double.tryParse(scores.farabic.text) ?? 0.0;
  double get fgeology => double.tryParse(scores.fgeology.text) ?? 0.0;
  double get flifeSkills => double.tryParse(scores.flifeSkills.text) ?? 0.0;
  double get fart => double.tryParse(scores.fart.text) ?? 0.0;
  double get fhandwriting =>
      double.tryParse(scores.fgoodHandwriting.text) ?? 0.0;
  double get fsports => double.tryParse(scores.fsports.text) ?? 0.0;
  double get fethics => double.tryParse(scores.fethics.text) ?? 0.0;

  double get squran => double.tryParse(scores.squran.text) ?? 0.0;
  double get sreligion =>
      double.tryParse(scores.sreligiousEducation.text) ?? 0.0;
  double get sdari => double.tryParse(scores.sdari.text) ?? 0.0;
  double get smath => double.tryParse(scores.smathematic.text) ?? 0.0;
  double get sscience => double.tryParse(scores.sscience.text) ?? 0.0;
  double get schemistry => double.tryParse(scores.schemistry.text) ?? 0.0;
  double get sbiology => double.tryParse(scores.sbiology.text) ?? 0.0;
  double get sphysics => double.tryParse(scores.sphysics.text) ?? 0.0;
  double get senglish => double.tryParse(scores.senglish.text) ?? 0.0;
  double get spashto => double.tryParse(scores.spashto.text) ?? 0.0;
  double get shistory => double.tryParse(scores.shistory.text) ?? 0.0;
  double get scomputer => double.tryParse(scores.scomputer.text) ?? 0.0;
  double get sgeography => double.tryParse(scores.sgeography.text) ?? 0.0;
  double get sarabic => double.tryParse(scores.sarabic.text) ?? 0.0;
  double get sgeology => double.tryParse(scores.sgeology.text) ?? 0.0;
  double get slifeSkills => double.tryParse(scores.slifeSkills.text) ?? 0.0;
  double get sart => double.tryParse(scores.sart.text) ?? 0.0;
  double get shandwriting =>
      double.tryParse(scores.sgoodHandwriting.text) ?? 0.0;
  double get ssports => double.tryParse(scores.ssports.text) ?? 0.0;
  double get sethics => double.tryParse(scores.sethics.text) ?? 0.0;

  List<double> get fScores => [
    fquran,
    freligion,
    fdari,
    fmath,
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
    fhandwriting,
    fsports,
    fethics,
  ];

  List<double> get sScores => [
    squran,
    sreligion,
    sdari,
    smath,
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
    shandwriting,
    ssports,
    sethics,
  ];

  Map<String, int> get total => {
    'quran': calculateOFtotal(fquran.toString(), squran.toString()),
    'religion': calculateOFtotal(freligion.toString(), sreligion.toString()),
    'dari': calculateOFtotal(fdari.toString(), sdari.toString()),
    'math': calculateOFtotal(fmath.toString(), smath.toString()),
    'science': calculateOFtotal(fscience.toString(), sscience.toString()),
    'chemistry': calculateOFtotal(fchemistry.toString(), schemistry.toString()),
    'biology': calculateOFtotal(fbiology.toString(), sbiology.toString()),
    'physics': calculateOFtotal(fphysics.toString(), sphysics.toString()),
    'english': calculateOFtotal(fenglish.toString(), senglish.toString()),
    'pashto': calculateOFtotal(fpashto.toString(), spashto.toString()),
    'history': calculateOFtotal(fhistory.toString(), shistory.toString()),
    'computer': calculateOFtotal(fcomputer.toString(), scomputer.toString()),
    'geography': calculateOFtotal(fgeography.toString(), sgeography.toString()),
    'arabic': calculateOFtotal(farabic.toString(), sarabic.toString()),
    'geology': calculateOFtotal(fgeology.toString(), sgeology.toString()),
    'lifeSkills': calculateOFtotal(
      flifeSkills.toString(),
      slifeSkills.toString(),
    ),
    'art': calculateOFtotal(fart.toString(), sart.toString()),
    'handwriting': calculateOFtotal(
      fhandwriting.toString(),
      shandwriting.toString(),
    ),
    'sports': calculateOFtotal(fsports.toString(), ssports.toString()),
    'ethics': calculateOFtotal(fethics.toString(), sethics.toString()),
  };

  int calculateOFtotal(String firsthalfyear, String secondhalfyear) {
    final first = double.tryParse(firsthalfyear) ?? 0.0;
    final second = double.tryParse(secondhalfyear) ?? 0.0;
    double total = first + second;
    return total.round();
  }

  double firstTotal() {
    double ftotal = fScores.fold(0.0, (a, b) => a + b);
    scores.ftotal = ftotal;
    return ftotal;
  }

  double secondTotal() {
    double stotal = sScores.fold(0.0, (a, b) => a + b);
    scores.stotal = stotal;
    return stotal;
  }

  double fandsTotal() {
    double total = firstTotal() + secondTotal();
    scores.total = total.round();
    return total;
  }

  double fPercentage() {
    final flength = fScores.where((score) => score > 0).toList();
    if (flength.isEmpty) return 0.0;
    double percentage = (firstTotal() / ((flength.length) * 40)) * 40;
    double fpercentage = double.parse(percentage.toStringAsFixed(6));
    scores.fpercentage = fpercentage;
    return fpercentage;
  }

  double sPercentage() {
    final slength = sScores.where((score) => score > 0).toList();
    if (slength.isEmpty) return 0.0;
    double percentage = (secondTotal() / ((slength.length) * 60)) * 60;
    double spercentage = double.parse(percentage.toStringAsFixed(6));
    scores.spercentage = spercentage;
    return spercentage;
  }

  double fandsPercentage() {
    double percentage = double.parse(
      (fPercentage() + sPercentage()).toStringAsFixed(6),
    );
    scores.tpercentage = percentage;
    return percentage;
  }

  String calculationFResult() {
    final fresult = fScores.where((test) => test < 16 && test > 0).toList();
    final fresult1 = fScores.where((test) => test >= 16).toList();
    String result;
    if (fresult.isNotEmpty) {
      result = 'more_effort'.tr;
    } else if (fresult1.isNotEmpty) {
      result = 'successful'.tr;
    } else {
      result = 'more_effort'.tr;
    }
    scores.fresult = result;
    return result;
  }

  String calculationSResult() {
    final values = total.values.toList();
    final sresult = values.where((test) => test < 40 && test > 0).toList();
    final sresult1 = values.where((test) => test >= 40).toList();
    String result;
    if (sresult.length == 4 || sresult.length > 4) {
      result = 'repeating_class'.tr;
    } else if (sresult.length <= 3 && sresult.isNotEmpty) {
      result = 'more_effort'.tr;
    } else if (sresult1.isNotEmpty) {
      result = 'successful'.tr;
    } else {
      result = 'repeating_class'.tr;
    }
    scores.sresult = result;
    return result;
  }

  String calculationFDegree() {
    final flength = fScores.where((score) => score > 0).toList();
    double fpercentage = (firstTotal() / ((flength.length) * 40)) * 100;
    String result;
    if (fpercentage >= 90) {
      result = 'a'.tr;
    } else if (fpercentage >= 75) {
      result = 'b'.tr;
    } else if (fpercentage >= 50) {
      result = 'c'.tr;
    } else {
      result = 'd'.tr;
    }
    scores.fdegree = result;
    return result;
  }

  String calculationfandSDegree() {
    final double presentage = fandsPercentage();
    String result;
    if (presentage >= 90) {
      result = 'a'.tr;
    } else if (presentage >= 75) {
      result = 'b'.tr;
    } else if (presentage >= 50) {
      result = 'c'.tr;
    } else {
      result = 'd'.tr;
    }
    scores.sdegree = result;
    return result;
  }

  void totalFromThreeYears() {
    final t = total;
    scores.tquran = t['quran'] ?? 0;
    scores.treligion = t['religion'] ?? 0;
    scores.tdari = t['dari'] ?? 0;
    scores.tmath = t['math'] ?? 0;
    scores.tchemistry = t['chemistry'] ?? 0;
    scores.tbiology = t['biology'] ?? 0;
    scores.tphysics = t['physics'] ?? 0;
    scores.tenglish = t['english'] ?? 0;
    scores.tpashto = t['pashto'] ?? 0;
    scores.thistory = t['history'] ?? 0;
    scores.tcomputer = t['computer'] ?? 0;
    scores.tgeography = t['geography'] ?? 0;
    scores.tgeology = t['geology'] ?? 0;
    scores.tsport = t['sports'] ?? 0;
    scores.tethics = t['ethics'] ?? 0;
    scores.tscience = t['science'] ?? 0;
    scores.tarabic = t['arabic'] ?? 0;
    scores.tlifeskills = t['lifeSkills'] ?? 0;
    scores.tart = t['art'] ?? 0;
    scores.tgoodwrite = t['goodWrite'] ?? 0;
  }
}
