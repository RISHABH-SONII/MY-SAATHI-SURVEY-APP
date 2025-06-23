import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPref {
  static const _tokenKey = 'auth_token';
  Future setSliderValue(double value) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('sliderValue', value);
  }
  Future getSliderValue() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.getDouble('sliderValue');
    return writeData;
  }
  Future saveUserMood(String mood) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedMood', mood);
  }
  Future getUserMood() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.getString('selectedMood');
    return writeData;
  }
  Future saveUserMoodDate() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    await prefs.setString('moodDate', todayDate);
  }
  Future getUserMoodDate() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.getString('moodDate');
    return writeData;
  }
  // Future saveSelectedAnswers(Map<String, String> selectedAnswers) async{
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   for (var entry in selectedAnswers.entries) {
  //     await prefs.setString(entry.key, entry.value);
  //   }
  // }


  Future saveUserName(String userName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("userName", userName);
    return writeData;
  }

  Future<String?> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.getString("userName");
    return writeData ?? "";
  }

  Future saveNickName(String? nickName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if(nickName != null){
      var writeData = await prefs.setString("nickName", nickName);
      return writeData;
    }
    var writeData = "";
    return writeData;
  }

  Future<String?> getNickName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.getString("nickName");
    return writeData ?? "";
  }

  Future setUserEmail(String userID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("userEmail", userID);
    return writeData;
  }

  Future getUserEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getString("userEmail");
    return writeData ?? "";
  }

  Future setUserPassword(String userID) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setString("userPassword", userID);
    return writeData;
  }

  Future getUserPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getString("userPassword");
    return writeData ?? "";
  }

  Future setRememberMe(bool rememberMe) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = await prefs.setBool("rememberMe", rememberMe);
    return writeData;
  }

  Future getRememberMe() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var writeData = prefs.getBool("rememberMe");
    return writeData ?? false;
  }

  Future deleteUserDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var status = await prefs.clear();
    print('User Preferences Deleted :  $status');
    return status;
  }

  Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  Future<void> saveLastVisitedRoute(String route) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lastVisitedRoute', route);
  }

  Future<String?> getLastVisitedRoute() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('lastVisitedRoute');
  }

  Future<void> setPrompt(String prompt) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('daily_prompt', prompt);
  }

  Future<void> setPromptDate(String date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('prompt_date', date);
  }

  Future<String?> getPrompt() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('daily_prompt');
  }

  Future<String?> getPromptDate() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('prompt_date');
  }
}

// Future saveUserId(String userID) async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   var writeData = await prefs.setString("userID", userID);
//   return writeData;
// }
//
// Future getUserID() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   var writeData = prefs.getString("userID");
//   return writeData ?? "";
// }
//
// Future setUserEmail(String userID) async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   var writeData = await prefs.setString("userEmail", userID);
//   return writeData;
// }
//
// Future getUserEmail() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   var writeData = prefs.getString("userEmail");
//   return writeData ?? "";
// }
//
// Future setUserPass(String userID) async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   var writeData = await prefs.setString("userPass", userID);
//   return writeData;
// }
//
// Future getUserPass() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   var writeData = prefs.getString("userPass");
//   return writeData ?? "";
// }
//

//
// Future setToken(String userID) async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   var writeData = await prefs.setString("token", userID);
//   return writeData;
// }
//
// Future getToken() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   var writeData = prefs.getString("token");
//   return writeData ?? "";
// }
