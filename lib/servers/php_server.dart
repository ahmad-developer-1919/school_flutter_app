import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

class AuthService {
  static Future<Map<String, dynamic>> registerUser(
    Map<String, dynamic> userData,
  ) async {
    String url = "http://pykalierschool.atwebpages.com/MySchoolServer/auth.php";

    userData['action'] = "register";
    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {
          "User-Agent":
              "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36",
          "Accept": "application/json",
          "Access-Control-Allow-Origin": "*",
        },
        body: jsonEncode(userData),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return {"status": "error from server"};
    } catch (e) {
      return {"status": "$e"};
    }
  }

  static Future<Map<String, dynamic>> loginUser(
    String email,
    String pass,
  ) async {
    String url = "http://pykalierschool.atwebpages.com/MySchoolServer/auth.php";

    try {
      var response = await http.post(
        headers: {
          "User-Agent":
              "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36",
          "Accept": "application/json",
          "Access-Control-Allow-Origin": "*",
        },
        Uri.parse(url),
        body: jsonEncode({"action": "login", "email": email, "password": pass}),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return {"status": "error from server"};
    } catch (e) {
      return {"status": "$e"};
    }
  }

  static Future<Map<String, dynamic>> checkStatus(int id, String action) async {
    DateTime dateTime = DateTime.now();
    String url =
        "http://pykalierschool.atwebpages.com/MySchoolServer/status_visit.php";

    try {
      var response = await http.post(
        headers: {
          "User-Agent":
              "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36",
          "Accept": "application/json",
          "Access-Control-Allow-Origin": "*",
        },
        Uri.parse(url),
        body: jsonEncode({
          "action": "$action",
          "id": id,
          "visit_date": dateTime.toIso8601String(),
        }),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return {"status": "error from server"};
    } catch (e) {
      return {"status": "$e"};
    }
  }

  static Future<bool> hasRealInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');

      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } on SocketException catch (_) {
      return false;
    }
    return false;
  }

  static Future<int> sendEmail(String userEmail) async {
    final url = Uri.parse(
      'http://pykalierschool.atwebpages.com/MySchoolServer/send_email.php',
    );

    try {
      final auth = "A101@pykalier";
      var response = await http
          .get(
            headers: {
              "User-Agent":
                  "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36",
              "Accept": "application/json",
              "Access-Control-Allow-Origin": "*",
              "X-Auth-Key": base64.encode(utf8.encode(auth)),
            },
            url,
          )
          .timeout(const Duration(seconds: 2));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        String decodedEmail = utf8.decode(base64.decode(data['key_u']));
        String decodedPass = utf8.decode(base64.decode(data['key_p']));

        final smtpServer = gmail(decodedEmail, decodedPass);
        String verificationCode = (Random().nextInt(900000) + 100000)
            .toString();
        final message = Message()
          ..from = Address(decodedEmail, 'Pykalier')
          ..recipients.add(userEmail)
          ..subject = 'Code: $verificationCode'
          ..text = 'Hello your code is $verificationCode';
        await send(message, smtpServer);
        decodedEmail = '';
        decodedPass = '';
        return int.parse(verificationCode);
      }
    } catch (e) {
      return 0;
    }
    return 0;
  }

  static Future<Map<String, dynamic>> checkUpdate() async {
    final url = Uri.parse(
      'http://pykalierschool.atwebpages.com/MySchoolServer/status_update.php',
    );
    try {
      var response = await http
          .get(
            headers: {
              "User-Agent":
                  "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36",
              "Accept": "application/json",
              "Access-Control-Allow-Origin": "*",
            },
            url,
          )
          .timeout(const Duration(seconds: 3));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);

        return {"status": "success", "data": data};
      } else {
        return {"status": "error from server"};
      }
    } catch (e) {
      return {"status": "$e"};
    }
  }

  static Future<Map<String, dynamic>> updatePassword({required String newPassword,required String email,required String oldPassword}) async {
    final url = Uri.parse(
      'http://pykalierschool.atwebpages.com/MySchoolServer/update_password.php',
    );
    try {
      var response = await http
          .post(
            headers: {
              "User-Agent":
                  "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36",
              "Accept": "application/json",
              "Access-Control-Allow-Origin": "*",
            },
            url,
            body: jsonEncode({"action": "update_password","email" : email ,"new_password": newPassword,"old_password": oldPassword}),
          )
          .timeout(const Duration(seconds: 3));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        return data;
      } else {
        return {"status": "error_server"};
      }
    } catch (e) {
      return {"status": "$e"};
    }
  }
}
