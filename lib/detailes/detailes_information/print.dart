import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:get/state_manager.dart';
import 'package:path_provider/path_provider.dart';
import '/detailes/detailes_controller_infor_stu.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';
import 'package:path/path.dart' as p;

class PrintNoticeHelper {
  static Future<void> generateAndPrint(
    DetailesControllerNotice notice,
    BuildContext context,
  ) async {
    bool isLtr = Get.locale?.languageCode == 'en';
    String direction = isLtr ? 'ltr' : 'rtl';
    String textAlign = isLtr ? 'left' : 'right';

    final String subjectRows = _buildAllSubjectRows(notice);

    final String htmlContent =
        '''
<!DOCTYPE html>
<html dir="$direction">
<head>
  <meta charset="UTF-8">
  <style>
    
    * { 
      box-sizing: border-box; 
      -webkit-print-color-adjust: exact; 
    }

    @page { size: A4; margin: 0; }
    
    body { 
      margin: 0; 
      padding: 0; 
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
      background-color: #fff;
    }

    
    .main-frame {
      margin: 0 auto;
      padding: 5mm;
      overflow: hidden; 
    }
    
    .border-container {
      border: 3px double #1a237e; 
      padding: 5mm;
      height: 100%;
      display: flex;
      flex-direction: column;
    }

    .header {
      text-align: center;
      margin-bottom: 5px;
      border-bottom: 2px solid #1a237e;
      padding-bottom: 5px;
    }

    .info-grid {
      display: flex;
      justify-content: space-between;
      margin-bottom: 10px;
      background-color: #e8eaf6;
      padding: 6px 10px;
      border-radius: 8px;
      border: 1px solid #c5cae9;
    }

    
    .content-wrapper {
      display: flex;
      flex-direction: row;
      gap: 15px;
      margin-bottom: 20px;
      width: 100%;
      flex-grow: 1;
    }

    .grades-section { 
      flex: 6; 
      min-width: 0; 
    } 

    .office-section { 
      flex: 4; 
      min-width: 0;
      border: 1px solid #1a237e;
      border-radius: 8px;
      padding: 8px;
      background-color: #fafafa;
      display: flex;
      flex-direction: column;
    }

   table { 
      width: 100%; 
      border-collapse: collapse; 
      table-layout: fixed; 
      word-wrap: break-word;
    }

   th, td { 
      border: 1px solid #9fa8da; 
      padding: 3px 2px;  
      text-align: center;
      font-size: 9pt;
      overflow: hidden;
      line-height: 1.5; 
    }

    th { background-color: #1a237e; color: white; }
    
    .subject-col { 
      text-align: $textAlign; 
      padding-left: 5px; 
      padding-right: 5px;
      font-weight: bold; 
      width: 40%; 
    }

 .office-text {
      font-size: 9pt;
      line-height: 1.4;
      text-align: justify;
      white-space: pre-wrap;
      word-break: break-all; 
    }

   .footer-section {
      display: flex;
      gap: 15px;
      margin-top: 5px; /* کاهش فاصله */
      height: auto;
    }

    .attendance-box { flex: 6; }
    .quote-box { 
      flex: 4; 
      border: 1px dashed #999; 
      padding: 5px;
      font-style: italic; 
      font-size: 9pt;
      display: flex;
      align-items: center;
      justify-content: center;
    }
</style>
</head>
<body>
  <div class="main-frame">
    <div class="border-container">
      
      <div class="header">
       <div class="header">
  <h1>${'student_report_card'.tr}</h1>
  </div>
<div class="info-grid">
        <div class="info-item"><span class="info-label">${'first_name'.tr}:</span>${notice.firstName}</div>
        <div class="info-item"><span class="info-label">${'father_name'.tr}:</span>${notice.fatherName}</div>
        <div class="info-item"><span class="info-label">${'class'.tr}:</span>${notice.className}</div>
        <div class="info-item"><span class="info-label">${'year'.tr}:</span>${notice.year}</div>
      </div>

      <div class="content-wrapper">
        <div class="grades-section">
          <table>
            <thead>
              <tr>
                <th style="width: 40%">${'subjects'.tr}</th>
                <th style="width: 20%">${'first_semester'.tr}</th>
                <th style="width: 20%">${'second_semester'.tr}</th>
                <th style="width: 20%">${'total'.tr}</th>
              </tr>
            </thead>
<tbody>
  $subjectRows

  <tr class="total-row">
    <td class="subject-col">${'total_score'.tr}</td>
    <td>${notice.ftotal ?? 0}</td>
    <td>${notice.stotal ?? 0}</td>
    <td>${notice.total ?? 0}</td>
  </tr>

  <tr style="background-color: #e8f5e9;">
    <td class="subject-col">${'percentage'.tr}</td>
    <td>${notice.fpercentage ?? 0}%</td>
    <td>${notice.spercentage ?? 0}%</td>
    <td>${notice.tpercentage ?? 0}%</td>
  </tr>

  <tr style="background-color: #fff3e0;">
    <td class="subject-col">${'result'.tr}</td>
    <td style="font-size: 8pt; white-space: nowrap; padding: 2px;">
    ${notice.fresult ?? '-'}</td> 
    <td colspan="2">${notice.sresult ?? '-'}</td> 
  </tr>

  <tr style="background-color: #fce4ec;">
    <td class="subject-col">${'degree'.tr}</td>
    <td>${notice.fdegree ?? '-'}</td>
    <td colspan="2" style="font-weight:bold; color:#d84315;">${notice.sdegree ?? '-'}</td>
  </tr>
</tbody>
          </table>
        </div>

        <div class="office-section">
          <div class="office-title">${'office_note'.tr}</div>
          <div class="office-text">
            ${notice.officeNote.text}
          </div>
        </div>
      </div>

      <div class="footer-section">
        <div class="attendance-box">
          <table>
            <tr><th colspan="4" style="background-color: #5c6bc0;">${'attendance_records'.tr}</th></tr>
            <tr>
              <td style="background-color: #e8eaf6; font-weight:bold;">${'type'.tr}</td>
              <td style="background-color: #e8eaf6; font-weight:bold;">${'first_semester'.tr}</td>
              <td style="background-color: #e8eaf6; font-weight:bold;">${'second_semester'.tr}</td>
              <td style="background-color: #e8eaf6; font-weight:bold;">${'total'.tr}</td>
            </tr>
            <tr>
              <td style="text-align:left; padding-left:10px;">${'present'.tr}</td>
              <td>${notice.firstHalfPresent.text}</td>
              <td>${notice.secondHalfPresent.text}</td>
              <td>${notice.tpresent ?? 0}</td>
            </tr>
            <tr>
              <td style="text-align:left; padding-left:10px;">${'absent'.tr}</td>
              <td>${notice.firstHalfAbsent.text}</td>
              <td>${notice.secondHalfAbsent.text}</td>
              <td>${notice.tabsent ?? 0}</td>
            </tr>
            <tr>
              <td style="text-align:left; padding-left:10px;">${'patient'.tr}</td>
              <td>${notice.firstHalfPatient.text}</td>
              <td>${notice.secondHalfPatient.text}</td>
              <td>${notice.tpatient ?? 0}</td>
            </tr>
            <tr>
              <td style="text-align:left; padding-left:10px;">${'permission'.tr}</td>
              <td>${notice.firstHalfPermission.text}</td>
              <td>${notice.secondHalfPermission.text}</td>
              <td>${notice.tpermission ?? 0}</td>
            </tr>
          </table>
        </div>

        <div class="quote-box">
          ${'advice'.tr}
        </div>
      </div>

    </div>
  </div>
  <script>window.onload = function() { window.print(); }</script>
</body>
</html>
''';
    try {
      String safeName = notice.firstName.replaceAll(
        RegExp(r'[<>:"/\\|?*]'),
        '',
      );
      final String fullpath = p.join(
        Directory.systemTemp.path,
        'Report_$safeName.html',
      );
      final tempFile = File(fullpath);
      await tempFile.writeAsString(htmlContent);
      final Uri fileUri = Uri.file(tempFile.path);

      if (await canLaunchUrl(fileUri)) {
        await launchUrl(fileUri);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open the print dialog.')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error generating report: $e')));
    }
  }

  static String _buildAllSubjectRows(DetailesControllerNotice n) {
    final List<Map<String, dynamic>> subjects = [
      {'n': 'quran'.tr, 'f': n.fquran, 's': n.squran, 't': n.tquran},
      {
        'n': 'religion'.tr,
        'f': n.freligiousEducation,
        's': n.sreligiousEducation,
        't': n.treligion,
      },
      {'n': 'dari'.tr, 'f': n.fdari, 's': n.sdari, 't': n.tdari},
      {'n': 'math'.tr, 'f': n.fmathematic, 's': n.smathematic, 't': n.tmath},
      {'n': 'science'.tr, 'f': n.fscience, 's': n.sscience, 't': n.tscience},
      {
        'n': 'chemistry'.tr,
        'f': n.fchemistry,
        's': n.schemistry,
        't': n.tchemistry,
      },
      {'n': 'biology'.tr, 'f': n.fbiology, 's': n.sbiology, 't': n.tbiology},
      {'n': 'physics'.tr, 'f': n.fphysics, 's': n.sphysics, 't': n.tphysics},
      {
        'n': 'english_subject'.tr,
        'f': n.fenglish,
        's': n.senglish,
        't': n.tenglish,
      },
      {
        'n': 'computer'.tr,
        'f': n.fcomputer,
        's': n.scomputer,
        't': n.tcomputer,
      },
      {'n': 'history'.tr, 'f': n.fhistory, 's': n.shistory, 't': n.thistory},
      {
        'n': 'geography'.tr,
        'f': n.fgeography,
        's': n.sgeography,
        't': n.tgeography,
      },
      {'n': 'arabic'.tr, 'f': n.farabic, 's': n.sarabic, 't': n.tarabic},
      {'n': 'pashto'.tr, 'f': n.fpashto, 's': n.spashto, 't': n.tpashto},
      {'n': 'geology'.tr, 'f': n.fgeology, 's': n.sgeology, 't': n.tgeology},
      {
        'n': 'life_skills'.tr,
        'f': n.flifeSkills,
        's': n.slifeSkills,
        't': n.tlifeskills,
      },
      {'n': 'art'.tr, 'f': n.fart, 's': n.sart, 't': n.tart},
      {
        'n': 'calligraphy'.tr,
        'f': n.fgoodHandwriting,
        's': n.sgoodHandwriting,
        't': n.tgoodwrite,
      },
      {'n': 'sport'.tr, 'f': n.fsports, 's': n.ssports, 't': n.tsport},
      {'n': 'ethics'.tr, 'f': n.fethics, 's': n.sethics, 't': n.tethics},
    ];

    return subjects.map((s) {
      return '''
      <tr>
        <td class="subject-col">${s['n']}</td>
        <td>${s['f'].text}</td>
        <td>${s['s'].text}</td>
        <td>${s['t'] ?? 0}</td>
      </tr>
      ''';
    }).join();
  }
}

class ThreeYearsScoresPrintHelper {
  static Future<String> generateThreeYearsScoresHtml(
    DetailesControllerStudents student,
    DetailesControllerInforStu inforStu,
    Map<String, dynamic>? tenClass,
    Map<String, dynamic>? elevenClass,
    Map<String, dynamic>? twelveClass,
  ) async {
    bool isLtr = Get.locale?.languageCode == 'en';
    String direction = isLtr ? 'ltr' : 'rtl';
    String textAlign = isLtr ? 'left' : 'right';
    return '''
<!DOCTYPE html>
<html dir="$direction">
<head>
  <meta charset="UTF-8">
  <style>
    
    * { 
      box-sizing: border-box; 
      -webkit-print-color-adjust: exact; 
    }

    @page { size: A4; margin: 0; }
    
    body { 
      margin: 0; 
      padding: 0; 
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
      background-color: #fff;
    }

    
    .main-frame {
      margin: 0 auto;
      padding: 10mm;
      overflow: hidden; /* جلوگیری از هرگونه بیرون زدگی */
    }
    
    .border-container {
      border: 3px double #1a237e; 
      padding: 5mm;
      height: 100%;
    }

    .header {
      text-align: center;
      margin-bottom: 15px;
      border-bottom: 2px solid #1a237e;
      padding-bottom: 10px;
    }

    .info-grid {
      display: flex;
      justify-content: space-between;
      margin-bottom: 15px;
      background-color: #e8eaf6;
      padding: 10px;
      border-radius: 8px;
      border: 1px solid #c5cae9;
    }

    /* ۳. مدیریت بخش محتوا (جدول + نوت) */
    .content-wrapper {
      display: flex;
      flex-direction: row;
      gap: 15px;
      margin-bottom: 15px;
      width: 100%;
      align-items: stretch; /* هم‌تراز کردن ارتفاع دو بخش */
    }

    .grades-section { 
      flex: 7; 
      min-width: 0; /* حیاتی برای جلوگیری از فشار فلکس */
    } 

    .office-section { 
      flex: 3; 
      min-width: 0;
      border: 1px solid #1a237e;
      border-radius: 8px;
      padding: 10px;
      background-color: #fafafa;
      display: flex;
      flex-direction: column;
    }

    /* ۴. استایل واحد و نهایی جدول - فقط یکبار تعریف شود */
    table { 
      width: 100%; 
      border-collapse: collapse; 
      table-layout: fixed; /* اجبار به رعایت عرض ستون‌ها */
      word-wrap: break-word;
    }

    th, td { 
      border: 1px solid #9fa8da; 
      padding: 6px 3px; 
      text-align: center;
      font-size: 9pt;
      overflow: hidden;
    }

    th { background-color: #1a237e; color: white; }
    
    .subject-col { 
      text-align: $textAlign; 
      padding-left: 5px; 
      padding-right: 5px;
      font-weight: bold; 
      width: 40%; /* عرض ثابت برای ستون درس */
    }

    .office-text {
      font-size: 9pt;
      line-height: 1.6;
      text-align: justify;
      white-space: pre-wrap;
      word-break: break-all; /* شکستن کلمات خیلی طولانی */
    }

    .footer-section {
      display: flex;
      gap: 15px;
      margin-top: 10px;
    }

    .attendance-box { flex: 6; }
    .quote-box { 
      flex: 4; 
      border: 1px dashed #999; 
      padding: 10px; 
      font-style: italic; 
      font-size: 9pt;
      display: flex;
      align-items: center;
      justify-content: center;
    }
</style>
 
</head>
<body>
  <div class="main-frame">
    
    <div class="header">
      <h1>${'three_years_academic_report'.tr}</h1>
      <div style="height: 10px;"></div> 
    </div>

    <div class="student-info">
      <div class="info-item"><span class="info-label">${'first_name'.tr}:</span>${student.firstName}</div>
      <div class="info-item"><span class="info-label">${'father_name'.tr}:</span>${inforStu.fatherName.text}</div>
      <div class="info-item"><span class="info-label">${'base_number'.tr}:</span>${student.baseNumber}</div>
    </div>

    <table>
      <thead>
        <tr>
          <th style="width: 25%">${'subjects'.tr}</th>
          <th style="width: 25%">${'class'.tr} 10</th>
          <th style="width: 25%">${'class'.tr} 11</th>
          <th style="width: 25%">${'class'.tr} 12</th>
        </tr>
      </thead>
      <tbody>
        <tr class="year-row">
          <td class="subject-col">${'academic_year'.tr}</td>
          <td>${tenClass?['year'] ?? '-'}</td>
          <td>${elevenClass?['year'] ?? '-'}</td>
          <td>${twelveClass?['year'] ?? '-'}</td>
        </tr>
        
        <tr><td class="subject-col">${'quran'.tr}</td><td>${tenClass?['tquran'] ?? 0}</td><td>${elevenClass?['tquran'] ?? 0}</td><td>${twelveClass?['tquran'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'religion'.tr}</td><td>${tenClass?['treligion'] ?? 0}</td><td>${elevenClass?['treligion'] ?? 0}</td><td>${twelveClass?['treligion'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'dari'.tr}</td><td>${tenClass?['tdari'] ?? 0}</td><td>${elevenClass?['tdari'] ?? 0}</td><td>${twelveClass?['tdari'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'math'.tr}</td><td>${tenClass?['tmath'] ?? 0}</td><td>${elevenClass?['tmath'] ?? 0}</td><td>${twelveClass?['tmath'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'science'.tr}</td><td>${tenClass?['tscience'] ?? 0}</td><td>${elevenClass?['tscience'] ?? 0}</td><td>${twelveClass?['tscience'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'chemistry'.tr}</td><td>${tenClass?['tchemistry'] ?? 0}</td><td>${elevenClass?['tchemistry'] ?? 0}</td><td>${twelveClass?['tchemistry'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'biology'.tr}</td><td>${tenClass?['tbiology'] ?? 0}</td><td>${elevenClass?['tbiology'] ?? 0}</td><td>${twelveClass?['tbiology'] ?? 0}</ td></tr>
        <tr><td class="subject-col">${'physics'.tr}</td><td>${tenClass?['tphysics'] ?? 0}</td><td>${elevenClass?['tphysics'] ?? 0}</td><td>${twelveClass?['tphysics'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'english_subject'.tr}</td><td>${tenClass?['tenglish'] ?? 0}</td><td>${elevenClass?['tenglish'] ?? 0}</td><td>${twelveClass?['tenglish'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'computer'.tr}</td><td>${tenClass?['tcomputer'] ?? 0}</td><td>${elevenClass?['tcomputer'] ?? 0}</td><td>${twelveClass?['tcomputer'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'history'.tr}</td><td>${tenClass?['thistory'] ?? 0}</td><td>${elevenClass?['thistory'] ?? 0}</td><td>${twelveClass?['thistory'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'geography'.tr}</td><td>${tenClass?['tgeography'] ?? 0}</td><td>${elevenClass?['tgeography'] ?? 0}</td><td>${twelveClass?['tgeography'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'pashto'.tr}</td><td>${tenClass?['tpashto'] ?? 0}</td><td>${elevenClass?['tpashto'] ?? 0}</td><td>${twelveClass?['tpashto'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'sport'.tr}</td><td>${tenClass?['tsport'] ?? 0}</td><td>${elevenClass?['tsport'] ?? 0}</td><td>${twelveClass?['tsport'] ?? 0}</td></tr>
        <tr><td class="subject-col">${'ethics'.tr}</td><td>${tenClass?['tethics'] ?? 0}</td><td>${elevenClass?['tethics'] ?? 0}</td><td>${twelveClass?['tethics'] ?? 0}</td></tr>
        
        <tr class="total-row">
          <td class="subject-col">${'total_score'.tr}</td>
          <td>${tenClass?['total'] ?? 0}</td>
          <td>${elevenClass?['total'] ?? 0}</td>
          <td>${twelveClass?['total'] ?? 0}</td>
        </tr>
      </tbody>
    </table>

    <div class="footer">
      ${'advice2'.tr}
    </div>

  </div>
  <script>window.onload = function() { window.print(); }</script>
</body>
</html>
    ''';
  }

  static Future<void> generateAndPrint({
    required DetailesControllerStudents student,
    required DetailesControllerInforStu inforStu,
    Map<String, dynamic>? tenClass,
    Map<String, dynamic>? elevenClass,
    Map<String, dynamic>? twelveClass,
  }) async {
    final htmlContent = await generateThreeYearsScoresHtml(
      student,
      inforStu,
      tenClass,
      elevenClass,
      twelveClass,
    );

    try {
      String safeName = student.firstName.replaceAll(
        RegExp(r'[<>:"/\\|?*]'),
        '',
      );
      final String fullpath = p.join(
        Directory.systemTemp.path,
        'ThreeYears_$safeName.html',
      );
      final tempFile = File(fullpath);
      await tempFile.writeAsString(htmlContent);
      final Uri fileUri = Uri.file(tempFile.path);

      if (await canLaunchUrl(fileUri)) {
        await launchUrl(fileUri);
      } else {
        throw Exception('Could not launch browser');
      }
    } catch (e) {
      throw Exception('Error generating three years report: $e');
    }
  }
}

class ProfilePrintHelper {
  static Future<String> getFullPath(String? dbPath) async {
    String documentPath = (await getApplicationDocumentsDirectory()).path;
    return p.join(documentPath, dbPath);
  }

  static Future<String> generateProfileHtml(
    DetailesControllerInforStu info,
  ) async {
    bool isLtr = Get.locale?.languageCode == 'en';
    String direction = isLtr ? 'ltr' : 'rtl';
    String textAlign = isLtr ? 'left' : 'right';

    String img1Html = await _imageToBase64(await getFullPath(info.image1));
    String img2Html = await _imageToBase64(await getFullPath(info.image2));
    String img3Html = await _imageToBase64(await getFullPath(info.image3));

    return '''
<!DOCTYPE html>
<html dir="$direction">
<head>
    <meta charset="UTF-8">
    <style>

        @page { size: A4; margin: 0; }
        
        body {
            font-family: Tahoma, 'Segoe UI', sans-serif;
            background-color: #fff;
            color: #333;
            margin: 0;
            padding: 10mm; /* فاصله ایمن از لبه کاغذ */
            font-size: 10pt;
            /* اجبار مرورگر به چاپ رنگ‌ها و پس‌زمینه */
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
        }

        .container {
            width: 185mm; /* عرض بهینه برای جلوگیری از بریدگی بردر */
            margin: 0 auto;
            border: 1.5pt solid #3f51b5;
            padding: 15px;
            box-sizing: border-box;
            border-radius: 8px;
        }
        
        .header {
            text-align: center;
            border-bottom: 2pt solid #3f51b5;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .header h1 { margin: 0; color: #1a237e; font-size: 18pt; }

        .section-title {
            background-color: #e8eaf6 !important; /* رنگ پس‌زمینه در چاپ */
            color: #1a237e;
            padding: 6px 10px;
            font-weight: bold;
            font-size: 11pt;
            border-${isLtr ? 'left' : 'right'}: 4pt solid #3f51b5;
            margin-top: 15px;
            margin-bottom: 10px;
            border-radius: 3px;
        }

        .info-table {
            width: 100%;
            border-collapse: collapse;
        }
        .info-table td {
            padding: 7px 8px;
            border-bottom: 1px solid #eee;
            vertical-align: middle;
        }
        .label {
            font-weight: bold;
            color: #444;
            width: 35%;
            background-color: #f5f5f5 !important;
            font-size: 8.5pt;
            text-align: $textAlign;
            white-space: nowrap;
        }
        .value {
            color: #000;
            text-align: $textAlign;
            padding-${isLtr ? 'left' : 'right'}: 10px;
        }

        .note-box {
            border: 1pt dashed #1a237e;
            background-color: #fffde7 !important;
            padding: 12px;
            border-radius: 5px;
            margin-top: 5px; /* جلوگیری از چسبیدن و بریدگی کادر بالا */
            min-height: 60px;
            line-height: 1.6;
            text-align: justify;
            font-size: 9.5pt;
            clear: both; /* اطمینان از قرارگیری در خط جدید */
        }

        .gallery {
            display: flex;
            justify-content: space-around;
            gap: 10px;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #ddd;
        }
        .photo-frame {
            width: 110px;
            height: 140px;
            border: 1pt solid #3f51b5;
            padding: 2px;
            background: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .photo-frame img {
            max-width: 100%;
            max-height: 100%;
            object-fit: cover;
        }

        .row { display: flex; flex-wrap: wrap; width: 100%; }
        .col-6 { width: 50%; box-sizing: border-box; }
        
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>${'student_information'.tr}</h1>
        </div>

        <div class="section-title">${'personal_information'.tr}</div>
        <div class="row">
            <div class="col-6">
                <table class="info-table">
                    <tr><td class="label">${'student_id'.tr}:</td><td class="value"><b>${info.baseNumber.text}</b></td></tr>
                    <tr><td class="label">${'first_name'.tr}:</td><td class="value">${info.firstName.text}</td></tr>
                    <tr><td class="label">${'last_name'.tr}:</td><td class="value">${info.lastName.text}</td></tr>
                </table>
            </div>
            <div class="col-6">
                <table class="info-table">
                    <tr><td class="label">${'gender'.tr}:</td><td class="value">${info.gender.text}</td></tr>
                    <tr><td class="label">${'age'.tr}:</td><td class="value">${info.age.text}</td></tr>
                    <tr><td class="label">${'phone'.tr}:</td><td class="value">${info.studentPhone.text}</td></tr>
                </table>
            </div>
        </div>

        <div class="section-title">${'family_information'.tr}</div>
        <div class="row">
            <div class="col-6">
                <table class="info-table">
                    <tr><td class="label">${'father_name'.tr}:</td><td class="value">${info.fatherName.text}</td></tr>
                    <tr><td class="label">${'grandfather'.tr}:</td><td class="value">${info.grandFather.text}</td></tr>
                    <tr><td class="label">${'relative_phone'.tr}:</td><td class="value">${info.relativePhone.text}</td></tr>
                </table>
            </div>
            <div class="col-6">
                <table class="info-table">
                    <tr><td class="label">${'uncle_name'.tr}:</td><td class="value">${info.uncleName.text}</td></tr>
                    <tr><td class="label">${'cousin_name'.tr}:</td><td class="value">${info.cousinName.text}</td></tr>
                    <tr><td class="label">${'address'.tr}:</td><td class="value">${info.address.text}</td></tr>
                </table>
            </div>
        </div>

        <div class="section-title">${'notes_and_considerations'.tr}</div>
        <div class="note-box">
            ${info.note.text.isEmpty ? '...' : info.note.text}
        </div>

        <div class="section-title">${'image'.tr}</div>
        <div class="gallery">
            <div class="photo-frame">$img1Html</div>
            <div class="photo-frame">$img2Html</div>
            <div class="photo-frame">$img3Html</div>
        </div>
    </div>
</body>
</html>
''';
  }

  static Future<String> _imageToBase64(String? path) async {
    if (path == null || path.isEmpty || path == 'null') {
      return '<div class="empty-photo">?</div>';
    }

    final file = File(path);
    if (!await file.exists()) {
      return '<div class="empty-photo">?</div>';
    }

    try {
      final bytes = await file.readAsBytes();
      final base64String = base64Encode(bytes);

      String mimeType = 'image/jpeg';
      if (path.toLowerCase().endsWith('.png')) {
        mimeType = 'image/png';
      }
      return '<img src="data:$mimeType;base64,$base64String" alt="Image" />';
    } catch (e) {
      return '<div class="empty-photo">?</div>';
    }
  }

  static Future<void> generateAndPrint(DetailesControllerInforStu info) async {
    final htmlContent = await generateProfileHtml(info);

    try {
      String safeName = info.firstName.text.replaceAll(
        RegExp(r'[<>:"/\\|?*]'),
        '',
      );

      final String fullpath = p.join(
        Directory.systemTemp.path,
        'Profile_$safeName.html',
      );
      final tempFile = File(fullpath);
      await tempFile.writeAsString(htmlContent);

      String htmlWithPrint = htmlContent.replaceFirst(
        '</body>',
        '<script>window.onload = function() { window.print(); }</script></body>',
      );
      await tempFile.writeAsString(htmlWithPrint);

      final Uri fileUri = Uri.file(tempFile.path);

      if (await canLaunchUrl(fileUri)) {
        await launchUrl(fileUri);
      } else {
        throw Exception('Could not launch browser');
      }
    } catch (e) {
      throw Exception('Error generating profile: $e');
    }
  }
}
