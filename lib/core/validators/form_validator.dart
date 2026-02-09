class FormValidator {
  static String? validateEmail(String? text) {
    if (text == null || text.trim().isEmpty) {
      return 'please enter email';
    }
    bool emailValid = RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(text);
    if (!emailValid) {
      return 'please enter valid email';
    }
    return null;
  }

  static String? validatePassword(String? text) {
    if (text == null || text.trim().isEmpty) {
      return 'please enter password';
    }
    if (text.length < 5) {
      return 'weak password';
    }
    return null;
  }

  static String? validateName(String? text) {
    if (text == null || text.trim().isEmpty) {
      return 'please enter your name';
    }
    return null;
  }

  static String? validateConfirmPassword(String? text, String password) {
    if (text == null || text.trim().isEmpty) {
      return 'please enter password';
    }
    if (text != password) {
      return "Dosn't match";
    }
    return null;
  }
}
