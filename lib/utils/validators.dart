class Validators {
  static String? emptyFieldValidator(String? value, String type) {
    if (value == null || value.isEmpty) {
      return "Please enter a $type";
    } else {
      return null;
    }
  }

  static String? emailValidator(String? value) {
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (value == null || value.isEmpty) {
      return 'Please enter an email address';
    } else if (!emailRegex.hasMatch(value)) {
      return "Please enter a valid email address";
    }
    return null;
  }

  static bool isValidEmail(String value) {
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value)) {
      return false;
    } else {
      return true;
    }
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter password";
    } else if (value.length < 8) {
      return "Password length should 8 characters or more";
    }
    return null;
  }

  static String? newPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter new password";
    } else if (value.length < 8) {
      return "New password length should 8 characters or more";
    }
    return null;
  }

  static String? confirmPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter confirm password";
    } else if (value.length < 8) {
      return "Confirm password length should 8 characters or more";
    }
    return null;
  }
}
