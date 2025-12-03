class URLS {
  static String baseUrl = "https://hlflhhqkl5.execute-api.eu-north-1.amazonaws.com/";

  static String login = "QA/api/v1/login";
  static String refresh = "QA/api/v1/refresh";
  static String forgetpassword = "QA/api/v1/forgetPassword";
  static String resetPassword = "QA/api/v1/resetPassword";
  static String transports = "QA/api/v1/transports"; // NEW
  static String profile = "QA/api/v1/users"; // NEW
  static String transportDetails(String? id) => "QA/api/v1/transports/$id"; // NEW
  static String logout = "QA/api/v1/logout";

  // static String notificationToken = "/notifications/register-device/";
  // static String verify_otp = "/accounts/verify-otp/";
  // static String tokenRefresh = "/accounts/refresh/";
  // static String resend_otp = "/accounts/resend-otp/";
  // static String schedule_list(DateTime? date) {
  //   final formattedDate = date != null 
  //       ? "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}"
  //       : DateTime.now().toString().split(' ')[0];
  //   return "schedules/schedules/?date=$formattedDate";
  // }
  // // static String serviceRequest(String? id) => "/services/service-request/?service_request_id=${id}";
  //  static String serviceRequest(String? id) => "/schedules/schedule_details/?schedule_id=${id}";
  // // static String updateStatus = "services/service-request/";
  // static const String serviceRequestStatus = "/services/service-request/";
  // // static String createRequest = "/services/create_service_request/";
  // // static String updateFarm(int? farmEditId) => "farms/update_farm/$farmEditId/";
  // // static String updateFarm(int? farmEditId) => "farms/update_farm/$farmEditId/";
  // // // static String farmDetails(int? farmId) => "/farms/get-farm-details/$farmId/";
  // // static String farmDetails(int? farmId) => "/farms/farm/?farm_id=${farmId}";
  // // static String profile = "/accounts/get-profile/";




  // static String profile = "accounts/profile/";
  // // static String profile = "accounts/profile/";

  // // home page

  // static String courseList = "/api/courses/?name=";
  // static String subscribedCourseList = "/api/user_courses/";
  // static String addCourse = "/api/subscribe/";
  // // static String deleteCourse = "/api/unsubscribe/8/";

  // static String deleteCourse(int? courseId) =>
  //     "/api/unsubscribe/$courseId/";

  // // settings
  // static String userSettings = "/api/user_settings/";
  // static String userSettingsUpdate = "/api/user_settings/";

  // static String examFilters ="/api/start_exam/";
  // static String examFiltersUpdate ="/api/get_user_counters/";
  // static String prepareExam = "/api/start_exam/";

  // // profile pages

  // static String userProfile = "/api/profile_details/";
  // static String userProfileUpdate = "/api/profile_details/";


  // static String parseImage(String? url) {
  //   if (url == null) return "";
  //   // return  url;
  //   return baseUrl + url;
  // }

}