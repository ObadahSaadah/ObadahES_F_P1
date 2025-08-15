import 'package:flutter/material.dart';
// import 'package:collage_project/Models/SignUpForm.dart';

class ProviderService extends ChangeNotifier {
  // bool _isLoggedIn = false;
  // SignUpForm signUpForm = SignUpForm(
  //   name: '',
  //   fatherName: '',
  //   email: '',
  //   password: '',
  // );

  int selectedIndex = 0;

  void setSelectedIndex(int i) {
    if (i != selectedIndex) {
      selectedIndex = i;
      notifyListeners();
    }
  }

  int getSelectedIndex(index) {
    return selectedIndex;
  }

  // int _selectedIndex = 0;

  // void selectedIndexUpdate(newIndex) {
  //   _selectedIndex = newIndex;
  //   notifyListeners();
  // }

//   void login() {
//     _isLoggedIn = true;
//     notifyListeners();
//   }

//   void logout() {
//     _isLoggedIn = false;
//     notifyListeners();
//   }

// /************************************** */
//   // 🟢 إعداد دوال لتحديث القيم في كائن SignUpForm
//   void updateSignUpForm({
//     String? name,
//     String? fatherName,
//     String? email,
//     String? password,
//   }) {
//     if (name != null) signUpForm.name = name;
//     if (fatherName != null) signUpForm.name = fatherName;
//     if (email != null) signUpForm.email = email;
//     if (password != null) signUpForm.password = password;
//     notifyListeners(); // تحديث المستمعين
//   }

// /************************************** */
//   bool get isLoggedIn => _isLoggedIn;
//   String? userId;

//   String token = "";
//   void setToken({required String token}) {
//     this.token = token;
//   }

//   void setuserId({required String userId}) {
//     this.token = token;
//   }
}
