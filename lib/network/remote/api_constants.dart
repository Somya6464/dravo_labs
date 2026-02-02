class ApiConstants {
  static const String _apiVersion = '/v1/';
  // ignore: unused_field
  static const String _uat = 'https://gradkouat.24livehost.com/wp-json/jwr$_apiVersion';
  // ignore: unused_field
  static const String _dev = 'https://gradkodev.24livehost.com/wp-json/jwr$_apiVersion';
  // ignore: unused_field
  static const String _live = 'https://app.gradko.com/wp-json/jwr$_apiVersion';
  static const String baseUrl = _uat;

/*   static const String privacyPolicyUrl =
      //'https://gradkouat.24livehost.com/app-privacy-policy/';
      'https://app.gradko.com/app-privacy-policy/';
  static const String termsAndConditionsUrl =
      //  'https://gradkouat.24livehost.com/app-terms-and-conditions/';
      'https://app.gradko.com/app-terms-and-conditions/';
  static const String aboutUrl =
      //'https://gradkouat.24livehost.com/app-about/';
      'https://app.gradko.com/app-about/'; */
  static String samplingInstructionsUrl = 'https://www.gradko.com/environmental-resources/technical-resources/';

  static const String loginApi = 'login';
  static const String changePasswordApi = 'change-password';
  static const String forgotPasswordApi = 'forgot-password';
  static const String updateProfileApi = 'update-profile';
  static const String userDetailsApi = 'get-user-details';
  static const String deleteAccountApi = 'delete-account';

  static const String getUserDetailsApi = 'get-user-details';
  static const String getBatchesApi = 'project/get-batches';
  static const String getLocationsApi = 'project/get-locations';
  static const String getTubesApi = 'project/get-tubes';
  static const String addProjectApi = 'project/add';
  static const String getProjectsApi = 'get-projects';
  static const String addBatchApi = 'project/add-batch';
  static const String addLocationApi = 'project/add-location';
  static const String updateLocationApi = 'project/edit-location';
  static const String addTubeApi = 'project/add-tube';
  static const String updateTubeApi = 'project/update-tube';
  static const String editTubeApi = 'project/edit-tube';
  static const String editLocationApi = 'project/edit-location';
  static const String editBatchApi = 'project/edit-batch';
  static const String editProjectApi = 'project/edit';
  static const String deleteEntity = 'delete-project-entities';
  static const String checkTubeStatusApi = 'project/check-tube';
  static const String syncProjectsApi = 'sync-projects-offline';
  static const String generateSubmissionReportApi = 'project/generate-submission-report';
  static const String shareReportApi = 'project/share-report';
  static const String getSelectLocationApi = 'project/barcode-missing';

  static const int successCode = 200;

  //Key constants

  static const String email = 'email';
  static const String password = 'password';
  static const String emailForQueries = "emailForQueries";
  static const String emailForReports = "emailForReports";
  static const String contactName = "contactName";
  static const String name = "name";
  static const String projectName = "projectName";
  static const String projectId = "projectId";
  static const String sorNumber = "sorNumber";
  static const String jobNumber = "jobNumber";
  static const String status = "status";
  static const String tubeNumber = "tubeNumber";
  static const String dateOn = "dateOn";
  static const String timeOn = "timeOn";
  static const String dateOff = "dateOff";
  static const String timeOff = "timeOff";
  static const String tubeType = "tubeType";
  static const String onNotes = "onNotes";
  static const String offNotes = "offNotes";
  static const String locationName = "locationName";
  static const String locationStatus = "locationStatus";
  static const String batchName = "batchName";
  static const String batchId = "batchId";
  static const String createdAt = "createdAt";
  static const String locationId = "locationId";
  static const String tubeStatus = "tubeStatus";
  static const String missingNotes = "missingNotes";
  static const String currentPassword = 'currentPassword';
  static const String newPassword = 'newPassword';
  static const String confirmPassword = 'confirmPassword';
  static const String additionalEmails = 'additionalEmails';
  static const String userEmail = 'userEmail';
  static const String tubeId = 'tubeId';
  static const String accessId = "accessId";
  static const String entityName = "EntityName";
  static const String isDeleted = "isDeleted";
  static const String isEdited = "isEdited";
}
