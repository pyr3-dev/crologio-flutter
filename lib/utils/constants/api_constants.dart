class ApiConstants {
  //Base Endpoints
  static const String baseUrl = 'https://crologio.de/api';

  // Authentication Endpoints
  static const String loginApiEndPoint = '/auth/login';
  static const String registerApiEndPoint = '/auth/register';

  // Coach Schedule Endpoints
  static const String getSchedules = '/coach/getSchedules';
  static const String addSchedule = '/coach/addSchedule';
  static const String addSchedules = '/coach/addSchedules';
  static const String deleteSchedule = '/coach/deleteSchedule';

  // Coach Vacation Endpoints
  static const String getVacations = '/coach/getVacations';

  // Coach Student Endpoints
  static const String getStudents = '/coach/getStudents';
  static const String getStudentsData = '/coach/getStudentsData';
  static const String deleteStudent = '/coach/students';

  // Coach Group Endpoints
  static const String getGroups = '/coach/getGroups';
  static const String deleteGroupSessions = '/coach/deleteGroupSessions';
  static const String updateColorOfGroup = '/coach/updateColorOfGroup';

  // Coach Summary Endpoints
  static const String getSummary = '/coach/getSummary';

  // Invoice Endpoints
  static const String createInvoiceForScheduleId =
      '/invoice/createInvoiceForScheduleId';
  static const String markAsPaid = '/invoice/markAsPaid';
  static const String sendEmail = '/coach/sendEmail';

  // Freetime Slots Endpoints
  static const String freetimeSlots = '/freetime-slots';
  static const String freetimeSlotsMonth = '/freetime-slots/month';

  // QR Code Endpoints
  static const String generateQRCodeBase = '/coach/generateQRCode';
  static const String qrLifetimeWithConfirm =
      '$generateQRCodeBase/lifetime-with-confirm';
  static const String qr1MonthNoConfirm =
      '$generateQRCodeBase/1-month-no-confirm';
  static const String qr1WeekNoConfirm =
      '$generateQRCodeBase/1-week-no-confirm';
  static const String qr1DayNoConfirm = '$generateQRCodeBase/1-day-no-confirm';
  static const String sendInviteLink = '/coach/sendInviteLink';

  // Notification Endpoints
  static const String fetchNotifications = '/notifications';
  static const String unreadNotificationCount = '/notifications/unreadCount';
  static const String markNotificationAsRead = '/notifications/markAsRead';
  static const String markAllNotificationsAsRead =
      '/notifications/markAllAsRead';
  static const String deleteNotifications = '/notifications/deleteNotifs';
  static const String createProfileChangeRequest =
      '/notifications/createProfileChangeRequest';
  static const String linkRequest = '/notifications/linkRequest';

  // Messages Endpoints
  static const String getConversations = '/messages/getConvos';
  static const String getConversation = '/messages/getConvo';
  static const String getConversationsUnreadMap =
      '/messages/getConvosUnreadMap';
  static const String sendMessage = '/messages/sendMessage';
  static const String createConversation = '/messages/createConvo';
  static const String sendCreateConversationMessage =
      '/messages/sendCreateConvoMessage';
  static const String messagesBase = '/messages';
  static const String conversationUnread = '/messages/unread';

  // User Endpoints
  static const String getStudentCoaches = '/user/getStudentCoaches';

  // Club Endpoints
  static const String fetchAllClubs = '/club/fetchAllClubs';

  // Invoice Endpoints
  static const String fetchInvoicesByCoachId = '/coach/invoices';
  static const String fetchUserById = '/user';
  static const String invoiceLogoUpload = '/s3/invoiceLogo';
  static const String sendInvoiceEmail = '/coach/sendEmail';
  static const String markInvoiceAsPaid = '/invoice/markAsPaid';
}
