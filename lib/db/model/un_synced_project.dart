import 'package:gradko_app/db/model/batch_model.dart';
import 'package:gradko_app/db/model/location_model.dart';
import 'package:gradko_app/db/model/tube_model.dart';

class UnSyncedProject {
  final String? projectName;
  final String? contactName;
  final String? emailForReports;
  final String? emailForQueries;
  final String? projectId;
  final String? createdAt;
  final bool? isEdited;
  final bool? isDeleted;
  final List<Batch> batches;
  final List<Location> locations;
  final List<TubeModel> tubes;

  UnSyncedProject(
      {required this.projectName,
      required this.contactName,
      required this.emailForReports,
      required this.emailForQueries,
      required this.projectId,
      required this.createdAt,
      required this.batches,
      required this.locations,
      this.isDeleted = false,
      this.isEdited = false,
      required this.tubes});

  Map<String, dynamic> toMap() {
    return {
      'projectName': projectName,
      'contactName': contactName,
      'emailForReports': emailForReports,
      'emailForQueries': emailForQueries,
      'projectId': projectId,
      'createdAt': createdAt,
      'isDeleted': isDeleted,
      'isEdited': isEdited,
      'batches': batches.map((batch) => batch.toJson()).toList(),
      'locations': locations.map((location) => location.toJson()).toList(),
      'tubes': tubes.map((tube) => tube.toMap()).toList(),
    };
  }

  factory UnSyncedProject.fromMap(Map<String, dynamic> map) {
    return UnSyncedProject(
      projectName: map['projectName'] as String,
      contactName: map['contactName'] as String,
      emailForReports: map['emailForReports'] as String,
      emailForQueries: map['emailForQueries'] as String,
      isEdited: map['isEdited'] as bool,
      isDeleted: map['isDelted'] as bool,
      projectId: map['projectId'] as String,
      createdAt:  map['createdAt'] as String?,
      batches: map['batches'] as List<Batch>,
      locations: map['locations'] as List<Location>,
      tubes: map['tubes'] as List<TubeModel>,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UnSyncedProject &&
          runtimeType == other.runtimeType &&
          projectName == other.projectName &&
          contactName == other.contactName &&
          projectId == other.projectId &&
          isEdited == other.isEdited &&
          isDeleted == other.isDeleted &&
          emailForReports == other.emailForReports &&
          emailForQueries == other.emailForQueries &&
          createdAt == other.createdAt &&
          batches == other.batches &&
          locations == other.locations &&
          tubes == other.tubes;

  @override
  int get hashCode =>
      projectName.hashCode ^
      contactName.hashCode ^
      emailForReports.hashCode ^
      emailForQueries.hashCode ^
      projectId.hashCode ^
      isEdited.hashCode ^
      isDeleted.hashCode ^
      createdAt.hashCode ^
      batches.hashCode ^
      locations.hashCode ^
      tubes.hashCode;

  @override
  String toString() {
    return 'UnSyncedProject{projectName: $projectName, contactName: $contactName, emailForReports: $emailForReports, emailForQueries: $emailForQueries, projectId : $projectId , isEdited : $isEdited , isDelted : $isDeleted , createdAt: $createdAt, batches: $batches, locations: $locations, tubes: $tubes}';
  }
}
