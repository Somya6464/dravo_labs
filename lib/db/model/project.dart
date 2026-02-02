import 'package:floor/floor.dart';
import 'package:uuid/uuid.dart';

@Entity(tableName: 'project')
class Project {
  @PrimaryKey()
  String? projectId = const Uuid().v4();
  int? userId;
  String? projectName;
  String? contactName;
  String? emailForReports;
  String? emailForQueries;
  String? createdAt;
  String? updatedAt;
  String? projectAccessId;
  bool? isSynced;
  bool? isEdited;
  bool? isDeleted;

  Project(
      {this.projectId,
      required this.userId,
      required this.projectName,
      required this.contactName,
      required this.emailForReports,
      required this.emailForQueries,
      required this.createdAt,
      required this.updatedAt,
      required this.projectAccessId,
      this.isEdited = false,
      this.isDeleted = false,
      this.isSynced = false});


  @override
  String toString() {
    return 'Project{projectId: $projectId, userId: $userId, projectName: $projectName, contactName: $contactName, emailForReports: $emailForReports, emailForQueries: $emailForQueries, createdAt: $createdAt, updatedAt: $updatedAt, projectAccessId: $projectAccessId, isSynced: $isSynced , isEdited $isEdited , isDeleted $isDeleted}';
  } // Convert Project instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'projectId': projectId,
      'userId': userId,
      'projectName': projectName,
      'contactName': contactName,
      'emailForReports': emailForReports,
      'emailForQueries': emailForQueries,
      'isSynced': isSynced,
      'isDeleted' : isDeleted,
      'isEdited' : isEdited,
      'createdAt': createdAt,
      'updatedAt' : updatedAt,
      'projectAccessId':projectAccessId
      // Assuming TubeModel has a toJson method
    };
  }

  // Create a Project instance from JSON
  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
        projectId: json['projectId'],
        userId: json['userId'],
        projectName: json['projectName'],
        contactName: json['contactName'],
        emailForReports: json['emailForReports'],
        emailForQueries: json['emailForQueries'],
        createdAt: json['createdAt'],
        updatedAt: json['updatedAt'],
        isSynced: json['isSynced'],
        isEdited: json['isEdited'],
        isDeleted: json['isDeleted'],
      projectAccessId: json['projectAccessId'],
    );
  }
}
