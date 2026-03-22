class AppValidators {
  static String? isEmpty(String value) {
    if (value.isEmpty) {
      return 'This field should not be empty';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    const pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

    if (!RegExp(pattern).hasMatch(value)) {
      return 'Invalid email format';
    }

    return null;
  }

  static String? url(String? value) {
    if (value == null || value.isEmpty) {
      return 'URL is required';
    }

    final uri = Uri.tryParse(value);

    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      return 'Invalid URL';
    }

    return null;
  }

  /// Validate Number (integer or double)
  static String? number(String? value) {
    if (value == null || value.isEmpty) {
      return 'Number is required';
    }

    final number = num.tryParse(value);

    if (number == null) {
      return 'Invalid number';
    }

    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    const pattern = r'^\+?[0-9]{7,15}$';

    if (!RegExp(pattern).hasMatch(value)) {
      return 'Invalid phone number';
    }

    return null;
  }

  static String? passWord(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    return null;
  }

  static String? confirmPassWord(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  static String? userName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }

    return null;
  }
}
