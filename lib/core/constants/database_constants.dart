class DatabaseConstants {
  // Database Configuration
  static const String databaseName = 'pharmacy_assistant.db';
  static const int databaseVersion = 1;
  
  // Table Names
  static const String usersTable = 'users';
  static const String chatMessagesTable = 'chat_messages';
  static const String chatSessionsTable = 'chat_sessions';
  static const String examsTable = 'exams';
  static const String examResultsTable = 'exam_results';
  static const String questionsTable = 'questions';
  static const String drugInfoTable = 'drug_info';
  static const String userSettingsTable = 'user_settings';
  static const String appSettingsTable = 'app_settings';
  static const String cacheTable = 'cache';
  static const String logsTable = 'logs';
  
  // User Table Columns
  static const String userIdColumn = 'id';
  static const String userEmailColumn = 'email';
  static const String userNameColumn = 'name';
  static const String userRoleColumn = 'role';
  static const String userCreatedAtColumn = 'created_at';
  static const String userUpdatedAtColumn = 'updated_at';
  static const String userLastLoginColumn = 'last_login';
  static const String userIsActiveColumn = 'is_active';
  
  // Chat Messages Table Columns
  static const String messageIdColumn = 'id';
  static const String messageSessionIdColumn = 'session_id';
  static const String messageContentColumn = 'content';
  static const String messageRoleColumn = 'role';
  static const String messageTimestampColumn = 'timestamp';
  static const String messageIsReadColumn = 'is_read';
  static const String messageIsDeletedColumn = 'is_deleted';
  
  // Chat Sessions Table Columns
  static const String sessionIdColumn = 'id';
  static const String sessionUserIdColumn = 'user_id';
  static const String sessionTitleColumn = 'title';
  static const String sessionModuleColumn = 'module';
  static const String sessionCreatedAtColumn = 'created_at';
  static const String sessionUpdatedAtColumn = 'updated_at';
  static const String sessionIsArchivedColumn = 'is_archived';
  
  // Exams Table Columns
  static const String examIdColumn = 'id';
  static const String examUserIdColumn = 'user_id';
  static const String examTitleColumn = 'title';
  static const String examTypeColumn = 'type';
  static const String examDifficultyColumn = 'difficulty';
  static const String examDurationColumn = 'duration';
  static const String examCreatedAtColumn = 'created_at';
  static const String examIsCompletedColumn = 'is_completed';
  
  // Exam Results Table Columns
  static const String resultIdColumn = 'id';
  static const String resultExamIdColumn = 'exam_id';
  static const String resultUserIdColumn = 'user_id';
  static const String resultScoreColumn = 'score';
  static const String resultTotalQuestionsColumn = 'total_questions';
  static const String resultCorrectAnswersColumn = 'correct_answers';
  static const String resultTimeTakenColumn = 'time_taken';
  static const String resultSubmittedAtColumn = 'submitted_at';
  
  // Questions Table Columns
  static const String questionIdColumn = 'id';
  static const String questionExamIdColumn = 'exam_id';
  static const String questionTextColumn = 'question_text';
  static const String questionOptionsColumn = 'options';
  static const String questionCorrectAnswerColumn = 'correct_answer';
  static const String questionExplanationColumn = 'explanation';
  static const String questionCategoryColumn = 'category';
  static const String questionDifficultyColumn = 'difficulty';
  
  // Drug Info Table Columns
  static const String drugIdColumn = 'id';
  static const String drugNameColumn = 'name';
  static const String drugGenericNameColumn = 'generic_name';
  static const String drugBrandNameColumn = 'brand_name';
  static const String drugDosageColumn = 'dosage';
  static const String drugFormColumn = 'form';
  static const String drugIndicationsColumn = 'indications';
  static const String drugContraindicationsColumn = 'contraindications';
  static const String drugSideEffectsColumn = 'side_effects';
  static const String drugInteractionsColumn = 'interactions';
  static const String drugDosageInstructionsColumn = 'dosage_instructions';
  static const String drugStorageColumn = 'storage';
  static const String drugCategoryColumn = 'category';
  static const String drugClassColumn = 'class';
  static const String drugUpdatedAtColumn = 'updated_at';
  
  // User Settings Table Columns
  static const String settingsIdColumn = 'id';
  static const String settingsUserIdColumn = 'user_id';
  static const String settingsThemeColumn = 'theme';
  static const String settingsLanguageColumn = 'language';
  static const String settingsNotificationsColumn = 'notifications';
  static const String settingsBiometricColumn = 'biometric';
  static const String settingsOfflineModeColumn = 'offline_mode';
  static const String settingsUpdatedAtColumn = 'updated_at';
  
  // Cache Table Columns
  static const String cacheKeyColumn = 'key';
  static const String cacheValueColumn = 'value';
  static const String cacheExpiryColumn = 'expiry';
  static const String cacheCreatedAtColumn = 'created_at';
  
  // Logs Table Columns
  static const String logIdColumn = 'id';
  static const String logLevelColumn = 'level';
  static const String logMessageColumn = 'message';
  static const String logStackTraceColumn = 'stack_trace';
  static const String logTimestampColumn = 'timestamp';
  static const String logUserIdColumn = 'user_id';
  
  // Indexes
  static const String userEmailIndex = 'idx_users_email';
  static const String messageSessionIndex = 'idx_messages_session';
  static const String sessionUserIndex = 'idx_sessions_user';
  static const String examUserIndex = 'idx_exams_user';
  static const String resultExamIndex = 'idx_results_exam';
  static const String questionExamIndex = 'idx_questions_exam';
  static const String drugNameIndex = 'idx_drugs_name';
  static const String cacheKeyIndex = 'idx_cache_key';
  static const String logTimestampIndex = 'idx_logs_timestamp';
  
  // Foreign Key Constraints
  static const String fkMessagesSession = 'fk_messages_session';
  static const String fkSessionsUser = 'fk_sessions_user';
  static const String fkExamsUser = 'fk_exams_user';
  static const String fkResultsExam = 'fk_results_exam';
  static const String fkResultsUser = 'fk_results_user';
  static const String fkQuestionsExam = 'fk_questions_exam';
  static const String fkSettingsUser = 'fk_settings_user';
  
  // Database Queries
  static const String createUsersTable = '''
    CREATE TABLE $usersTable (
      $userIdColumn TEXT PRIMARY KEY,
      $userEmailColumn TEXT UNIQUE NOT NULL,
      $userNameColumn TEXT NOT NULL,
      $userRoleColumn TEXT NOT NULL,
      $userCreatedAtColumn INTEGER NOT NULL,
      $userUpdatedAtColumn INTEGER NOT NULL,
      $userLastLoginColumn INTEGER,
      $userIsActiveColumn INTEGER NOT NULL DEFAULT 1
    )
  ''';
  
  static const String createChatSessionsTable = '''
    CREATE TABLE $chatSessionsTable (
      $sessionIdColumn TEXT PRIMARY KEY,
      $sessionUserIdColumn TEXT NOT NULL,
      $sessionTitleColumn TEXT NOT NULL,
      $sessionModuleColumn TEXT NOT NULL,
      $sessionCreatedAtColumn INTEGER NOT NULL,
      $sessionUpdatedAtColumn INTEGER NOT NULL,
      $sessionIsArchivedColumn INTEGER NOT NULL DEFAULT 0,
      FOREIGN KEY ($sessionUserIdColumn) REFERENCES $usersTable($userIdColumn)
    )
  ''';
  
  static const String createChatMessagesTable = '''
    CREATE TABLE $chatMessagesTable (
      $messageIdColumn TEXT PRIMARY KEY,
      $messageSessionIdColumn TEXT NOT NULL,
      $messageContentColumn TEXT NOT NULL,
      $messageRoleColumn TEXT NOT NULL,
      $messageTimestampColumn INTEGER NOT NULL,
      $messageIsReadColumn INTEGER NOT NULL DEFAULT 0,
      $messageIsDeletedColumn INTEGER NOT NULL DEFAULT 0,
      FOREIGN KEY ($messageSessionIdColumn) REFERENCES $chatSessionsTable($sessionIdColumn)
    )
  ''';
  
  // Migration Queries
  static const List<String> migrationQueries = [
    createUsersTable,
    createChatSessionsTable,
    createChatMessagesTable,
  ];
}


