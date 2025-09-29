class ApiConfig {
  // Base URLs
  static const String baseUrl = 'http://localhost:5000/api';
  static const String socketUrl = 'http://localhost:5000';

  // For production, use your actual domain:
  // static const String baseUrl = 'https://api.md-herbs.com/api';
  // static const String socketUrl = 'https://api.md-herbs.com';

  // API endpoints
  static const String auth = '$baseUrl/auth';
  static const String users = '$baseUrl/users';
  static const String herbs = '$baseUrl/herbs';
  static const String articles = '$baseUrl/articles';
  static const String appointments = '$baseUrl/appointments';
  static const String products = '$baseUrl/products';
  static const String orders = '$baseUrl/orders';
  static const String chat = '$baseUrl/chat';
  static const String reviews = '$baseUrl/reviews';

  // Auth endpoints
  static const String login = '$auth/login';
  static const String register = '$auth/register';
  static const String registerDoctor = '$auth/register/doctor';
  static const String refreshToken = '$auth/refresh-token';
  static const String forgotPassword = '$auth/forgot-password';
  static const String resetPassword = '$auth/reset-password';
  static const String verifyEmail = '$auth/verify-email';
  static const String resendVerification = '$auth/resend-verification';

  // User endpoints
  static const String profile = '$users/profile';
  static const String updateProfile = '$users/profile';
  static const String changePassword = '$users/change-password';
  static const String uploadProfileImage = '$users/profile/image';
  static const String doctors = '$users/doctors';
  static const String deactivateAccount = '$users/deactivate';

  // Herbs endpoints
  static const String allHerbs = herbs;
  static const String searchHerbs = '$herbs/search';
  static const String herbCategories = '$herbs/categories';
  static String herbById(String id) => '$herbs/$id';

  // Articles endpoints
  static const String allArticles = articles;
  static const String searchArticles = '$articles/search';
  static const String articleCategories = '$articles/categories';
  static const String featuredArticles = '$articles/featured';
  static String articleById(String id) => '$articles/$id';

  // Appointments endpoints
  static const String allAppointments = appointments;
  static const String bookAppointment = appointments;
  static String appointmentById(String id) => '$appointments/$id';
  static String cancelAppointment(String id) => '$appointments/$id/cancel';
  static String rescheduleAppointment(String id) =>
      '$appointments/$id/reschedule';
  static String doctorAppointments = '$appointments/doctor';
  static String patientAppointments = '$appointments/patient';

  // Products endpoints
  static const String allProducts = products;
  static const String searchProducts = '$products/search';
  static const String productCategories = '$products/categories';
  static const String featuredProducts = '$products/featured';
  static String productById(String id) => '$products/$id';

  // Orders endpoints
  static const String allOrders = orders;
  static const String createOrder = orders;
  static String orderById(String id) => '$orders/$id';
  static String cancelOrder(String id) => '$orders/$id/cancel';
  static String trackOrder(String id) => '$orders/$id/track';

  // Chat endpoints
  static const String allChats = chat;
  static String chatById(String id) => '$chat/$id';
  static String sendMessage(String chatId) => '$chat/$chatId/messages';
  static String markAsRead(String chatId) => '$chat/$chatId/read';

  // Reviews endpoints
  static const String allReviews = reviews;
  static const String createReview = reviews;
  static String reviewById(String id) => '$reviews/$id';
  static String reviewsByTarget(String targetType, String targetId) =>
      '$reviews/$targetType/$targetId';

  // HTTP headers
  static Map<String, String> get defaultHeaders => {
        'Content-Type': 'application/json',
        'Accept': '*/*',
      };

  static Map<String, String> getAuthHeaders(String token) => {
        ...defaultHeaders,
        'Authorization': 'Bearer $token',
      };

  static Map<String, String> get multipartHeaders => {
        'Accept': 'application/json',
      };

  static Map<String, String> getAuthMultipartHeaders(String token) => {
        ...multipartHeaders,
        'Authorization': 'Bearer $token',
      };

  // Request timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Pagination defaults
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // File upload limits
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int maxDocumentSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedImageTypes = [
    'image/jpeg',
    'image/png',
    'image/gif',
    'image/webp'
  ];

  static const List<String> allowedDocumentTypes = [
    'application/pdf',
    'application/msword',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  ];

  // Cache durations
  static const Duration shortCacheDuration = Duration(minutes: 5);
  static const Duration mediumCacheDuration = Duration(minutes: 30);
  static const Duration longCacheDuration = Duration(hours: 24);

  // Socket events
  static const String socketConnect = 'connect';
  static const String socketDisconnect = 'disconnect';
  static const String socketError = 'error';
  static const String joinRoom = 'join_room';
  static const String leaveRoom = 'leave_room';
  static const String newMessage = 'new_message';
  static const String messageRead = 'message_read';
  static const String userOnline = 'user_online';
  static const String userOffline = 'user_offline';
  static const String appointmentUpdate = 'appointment_update';
  static const String orderUpdate = 'order_update';

  // Error codes
  static const String errorNetworkUnavailable = 'NETWORK_UNAVAILABLE';
  static const String errorTimeout = 'TIMEOUT';
  static const String errorUnauthorized = 'UNAUTHORIZED';
  static const String errorForbidden = 'FORBIDDEN';
  static const String errorNotFound = 'NOT_FOUND';
  static const String errorValidation = 'VALIDATION_ERROR';
  static const String errorServerError = 'SERVER_ERROR';
  static const String errorUnknown = 'UNKNOWN_ERROR';

  // Status codes
  static const int statusSuccess = 200;
  static const int statusCreated = 201;
  static const int statusBadRequest = 400;
  static const int statusUnauthorized = 401;
  static const int statusForbidden = 403;
  static const int statusNotFound = 404;
  static const int statusValidationError = 422;
  static const int statusServerError = 500;

  // Helper methods
  static bool isSuccessStatusCode(int statusCode) {
    return statusCode >= 200 && statusCode < 300;
  }

  static bool isClientError(int statusCode) {
    return statusCode >= 400 && statusCode < 500;
  }

  static bool isServerError(int statusCode) {
    return statusCode >= 500 && statusCode < 600;
  }

  static String getErrorCode(int statusCode) {
    switch (statusCode) {
      case 401:
        return errorUnauthorized;
      case 403:
        return errorForbidden;
      case 404:
        return errorNotFound;
      case 422:
        return errorValidation;
      case 500:
        return errorServerError;
      default:
        return errorUnknown;
    }
  }
}
