class Validators {
  // Email validation
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }
  
  // Password validation
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character';
    }
    
    return null;
  }
  
  // Confirm password validation
  static String? confirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    
    if (value != password) {
      return 'Passwords do not match';
    }
    
    return null;
  }
  
  // Required field validation
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    return null;
  }
  
  // Minimum length validation
  static String? minLength(String? value, int minLength, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    
    if (value.length < minLength) {
      return '${fieldName ?? 'This field'} must be at least $minLength characters long';
    }
    
    return null;
  }
  
  // Maximum length validation
  static String? maxLength(String? value, int maxLength, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return null; // Allow empty values for max length validation
    }
    
    if (value.length > maxLength) {
      return '${fieldName ?? 'This field'} must be no more than $maxLength characters long';
    }
    
    return null;
  }
  
  // Phone number validation
  static String? phoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    
    // Remove all non-digit characters
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');
    
    if (digitsOnly.length < 10) {
      return 'Please enter a valid phone number';
    }
    
    if (digitsOnly.length > 15) {
      return 'Phone number is too long';
    }
    
    return null;
  }
  
  // Name validation
  static String? name(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Name'} is required';
    }
    
    if (value.length < 2) {
      return '${fieldName ?? 'Name'} must be at least 2 characters long';
    }
    
    if (value.length > 50) {
      return '${fieldName ?? 'Name'} must be no more than 50 characters long';
    }
    
    // Check for valid characters (letters, spaces, hyphens, apostrophes)
    if (!RegExp(r"^[a-zA-Z\s\-']+$").hasMatch(value)) {
      return '${fieldName ?? 'Name'} can only contain letters, spaces, hyphens, and apostrophes';
    }
    
    return null;
  }
  
  // Age validation
  static String? age(String? value) {
    if (value == null || value.isEmpty) {
      return 'Age is required';
    }
    
    final age = int.tryParse(value);
    if (age == null) {
      return 'Please enter a valid age';
    }
    
    if (age < 0) {
      return 'Age cannot be negative';
    }
    
    if (age > 150) {
      return 'Please enter a realistic age';
    }
    
    return null;
  }
  
  // Date validation
  static String? date(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Date'} is required';
    }
    
    try {
      DateTime.parse(value);
      return null;
    } catch (e) {
      return 'Please enter a valid date';
    }
  }
  
  // URL validation
  static String? url(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Allow empty URLs
    }
    
    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$'
    );
    
    if (!urlRegex.hasMatch(value)) {
      return 'Please enter a valid URL';
    }
    
    return null;
  }
  
  // Numeric validation
  static String? numeric(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    
    if (double.tryParse(value) == null) {
      return '${fieldName ?? 'This field'} must be a valid number';
    }
    
    return null;
  }
  
  // Integer validation
  static String? integer(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    
    if (int.tryParse(value) == null) {
      return '${fieldName ?? 'This field'} must be a valid integer';
    }
    
    return null;
  }
  
  // Positive number validation
  static String? positiveNumber(String? value, {String? fieldName}) {
    final numericError = numeric(value, fieldName: fieldName);
    if (numericError != null) return numericError;
    
    final number = double.parse(value!);
    if (number <= 0) {
      return '${fieldName ?? 'This field'} must be greater than 0';
    }
    
    return null;
  }
  
  // Range validation
  static String? range(String? value, double min, double max, {String? fieldName}) {
    final numericError = numeric(value, fieldName: fieldName);
    if (numericError != null) return numericError;
    
    final number = double.parse(value!);
    if (number < min || number > max) {
      return '${fieldName ?? 'This field'} must be between $min and $max';
    }
    
    return null;
  }
  
  // Drug name validation
  static String? drugName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Drug name is required';
    }
    
    if (value.length < 2) {
      return 'Drug name must be at least 2 characters long';
    }
    
    if (value.length > 100) {
      return 'Drug name must be no more than 100 characters long';
    }
    
    return null;
  }
  
  // NDC (National Drug Code) validation
  static String? ndc(String? value) {
    if (value == null || value.isEmpty) {
      return 'NDC is required';
    }
    
    // Remove all non-digit characters
    final digitsOnly = value.replaceAll(RegExp(r'[^\d]'), '');
    
    if (digitsOnly.length != 10 && digitsOnly.length != 11) {
      return 'NDC must be 10 or 11 digits long';
    }
    
    return null;
  }
  
  // DEA number validation
  static String? deaNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'DEA number is required';
    }
    
    // DEA number format: 2 letters + 7 digits
    final deaRegex = RegExp(r'^[A-Z]{2}\d{7}$');
    
    if (!deaRegex.hasMatch(value.toUpperCase())) {
      return 'DEA number must be 2 letters followed by 7 digits';
    }
    
    return null;
  }
  
  // License number validation
  static String? licenseNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'License number is required';
    }
    
    if (value.length < 5) {
      return 'License number must be at least 5 characters long';
    }
    
    if (value.length > 20) {
      return 'License number must be no more than 20 characters long';
    }
    
    return null;
  }
  
  // Chat message validation
  static String? chatMessage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Message cannot be empty';
    }
    
    if (value.length > 2000) {
      return 'Message must be no more than 2000 characters long';
    }
    
    return null;
  }
  
  // Exam answer validation
  static String? examAnswer(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select an answer';
    }
    
    return null;
  }
  
  // Search query validation
  static String? searchQuery(String? value) {
    if (value == null || value.isEmpty) {
      return 'Search query is required';
    }
    
    if (value.length < 2) {
      return 'Search query must be at least 2 characters long';
    }
    
    if (value.length > 100) {
      return 'Search query must be no more than 100 characters long';
    }
    
    return null;
  }
  
  // Custom validation with function
  static String? custom(String? value, String? Function(String?) validator) {
    return validator(value);
  }
  
  // Combine multiple validators
  static String? combine(List<String? Function(String?)> validators, String? value) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) {
        return result;
      }
    }
    return null;
  }
}


