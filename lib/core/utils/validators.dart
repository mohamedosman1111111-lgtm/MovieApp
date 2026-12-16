class AppValidators {
  static String? validateName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Name is required';
    if (v.length < 3) return 'Name is too short';
    return null;
  }

  static String? validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required';
    if (!RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,}$').hasMatch(v)) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password is required';
    if (v.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(v)) {
      return 'Must contain at least one uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(v)) {
      return 'Must contain at least one lowercase letter';
    }
    if (!RegExp(r'\d').hasMatch(v)) {
      return 'Must contain at least one number';
    }
    if (!RegExp(r'[@.#$!%*?&]').hasMatch(v)) {
      return 'Must contain at least one special character (@.#\$!%*?&)';
    }
    return null;
  }

  static String? validateLoginPassword(String? value) {
    if ((value ?? '').isEmpty) return 'Password is required';
    return null;
  }

  static String? validatePhone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Phone is required';
    if (!RegExp(r'^01[0125][0-9]{8}$').hasMatch(v)) {
      return 'Enter a valid Egyptian phone number';
    }
    return null;
  }
}
