// To parse this JSON data, do
//
//     final transportDetailsModel = transportDetailsModelFromJson(jsonString);

import 'dart:convert';

TransportDetailsModel transportDetailsModelFromJson(String str) => TransportDetailsModel.fromJson(json.decode(str));

String transportDetailsModelToJson(TransportDetailsModel data) => json.encode(data.toJson());

class TransportDetailsModel {
    TransportDetails? transportDetails;
    List<PlanStep>? planSteps;

    TransportDetailsModel({
        this.transportDetails,
        this.planSteps,
    });

    factory TransportDetailsModel.fromJson(Map<String, dynamic> json) => TransportDetailsModel(
        transportDetails: json["transportDetails"] == null ? null : TransportDetails.fromJson(json["transportDetails"]),
        planSteps: json["planSteps"] == null ? [] : List<PlanStep>.from(json["planSteps"]!.map((x) => PlanStep.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "transportDetails": transportDetails?.toJson(),
        "planSteps": planSteps == null ? [] : List<dynamic>.from(planSteps!.map((x) => x.toJson())),
    };
}

class PlanStep {
    String? transportPlanStepName;
    bool? isDone;
    TransportPlanStepData? transportPlanStepData;
    Step? step;

    PlanStep({
        this.transportPlanStepName,
        this.isDone,
        this.transportPlanStepData,
        this.step,
    });

    factory PlanStep.fromJson(Map<String, dynamic> json) {
  // Fix transportPlanStepData (sometimes list instead of map)
  dynamic data = json["transportPlanStepData"];
  if (data is List) data = null;

  // Fix step (sometimes list instead of map)
  dynamic stepRaw = json["step"];
  if (stepRaw is List) stepRaw = null;

  return PlanStep(
    transportPlanStepName: json["transportPlanStepName"],
    isDone: json["isDone"],
    transportPlanStepData:
        (data is Map<String, dynamic>) ? TransportPlanStepData.fromJson(data) : null,
    step: (stepRaw is Map<String, dynamic>) ? Step.fromJson(stepRaw) : null,
  );
}


    Map<String, dynamic> toJson() => {
        "transportPlanStepName": transportPlanStepName,
        "isDone": isDone,
        "transportPlanStepData": transportPlanStepData?.toJson(),
        "step": step?.toJson(),
    };
}

class Step {
    bool? canConfigure;
    String? thingId;
    String? transportPlanStepName;
    String? transportPlanStepTypeThingId;
    dynamic isDone;
    dynamic isInProgress;
    dynamic statusName;
    dynamic transportPlanStepData;
    dynamic newNotifications;
    dynamic messageNotifications;

    Step({
        this.canConfigure,
        this.thingId,
        this.transportPlanStepName,
        this.transportPlanStepTypeThingId,
        this.isDone,
        this.isInProgress,
        this.statusName,
        this.transportPlanStepData,
        this.newNotifications,
        this.messageNotifications,
    });

    factory Step.fromJson(Map<String, dynamic> json) => Step(
        canConfigure: json["canConfigure"],
        thingId: json["thingId"],
        transportPlanStepName: json["transportPlanStepName"],
        transportPlanStepTypeThingId: json["transportPlanStepType_ThingId"],
        isDone: json["isDone"],
        isInProgress: json["isInProgress"],
        statusName: json["statusName"],
        transportPlanStepData: json["transportPlanStepData"],
        newNotifications: json["newNotifications"],
        messageNotifications: json["messageNotifications"],
    );

    Map<String, dynamic> toJson() => {
        "canConfigure": canConfigure,
        "thingId": thingId,
        "transportPlanStepName": transportPlanStepName,
        "transportPlanStepType_ThingId": transportPlanStepTypeThingId,
        "isDone": isDone,
        "isInProgress": isInProgress,
        "statusName": statusName,
        "transportPlanStepData": transportPlanStepData,
        "newNotifications": newNotifications,
        "messageNotifications": messageNotifications,
    };
}

class TransportPlanStepData {
    List<MedicalEscort>? medicalEscorts;
    List<MedicalEquipment>? medicalEquipment;

    TransportPlanStepData({
        this.medicalEscorts,
        this.medicalEquipment,
    });

    factory TransportPlanStepData.fromJson(Map<String, dynamic> json) =>
    TransportPlanStepData(
      medicalEscorts: (json["medicalEscorts"] is List)
          ? List<MedicalEscort>.from(
              json["medicalEscorts"].map((x) => MedicalEscort.fromJson(x)))
          : [],
      medicalEquipment: (json["medicalEquipment"] is List)
          ? List<MedicalEquipment>.from(
              json["medicalEquipment"].map((x) => MedicalEquipment.fromJson(x)))
          : [],
    );


    Map<String, dynamic> toJson() => {
        "medicalEscorts": medicalEscorts == null ? [] : List<dynamic>.from(medicalEscorts!.map((x) => x.toJson())),
        "medicalEquipment": medicalEquipment == null ? [] : List<dynamic>.from(medicalEquipment!.map((x) => x.toJson())),
    };
}

class MedicalEquipment {
    String? equipmentName;

    MedicalEquipment({
        this.equipmentName,
    });

    factory MedicalEquipment.fromJson(Map<String, dynamic> json) => MedicalEquipment(
        equipmentName: json["equipmentName"],
    );

    Map<String, dynamic> toJson() => {
        "equipmentName": equipmentName,
    };
}

class MedicalEscort {
    String? occupation;
    List<RequestedEscort>? requestedEscorts;
    int? noOfRequiredEscorts;
    int? noOfRequestedEscorts;

    MedicalEscort({
        this.occupation,
        this.requestedEscorts,
        this.noOfRequiredEscorts,
        this.noOfRequestedEscorts,
    });

    factory MedicalEscort.fromJson(Map<String, dynamic> json) => MedicalEscort(
        occupation: json["occupation"],
        requestedEscorts: json["requestedEscorts"] == null ? [] : List<RequestedEscort>.from(json["requestedEscorts"]!.map((x) => RequestedEscort.fromJson(x))),
        noOfRequiredEscorts: json["noOfRequiredEscorts"],
        noOfRequestedEscorts: json["noOfRequestedEscorts"],
    );

    Map<String, dynamic> toJson() => {
        "occupation": occupation,
        "requestedEscorts": requestedEscorts == null ? [] : List<dynamic>.from(requestedEscorts!.map((x) => x.toJson())),
        "noOfRequiredEscorts": noOfRequiredEscorts,
        "noOfRequestedEscorts": noOfRequestedEscorts,
    };
}

class RequestedEscort {
    String? firstName;
    String? lastName;
    dynamic acceptedOn;
    String? transportEscortStatus;

    RequestedEscort({
        this.firstName,
        this.lastName,
        this.acceptedOn,
        this.transportEscortStatus,
    });

    factory RequestedEscort.fromJson(Map<String, dynamic> json) => RequestedEscort(
        firstName: json["firstName"],
        lastName: json["lastName"],
        acceptedOn: json["acceptedOn"],
        transportEscortStatus: json["transportEscortStatus"],
    );

    Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "acceptedOn": acceptedOn,
        "transportEscortStatus": transportEscortStatus,
    };
}

class TransportDetails {
    String? transportId;
    String? caseReferenceNumber;
    int? age;
    String? transportStatusName;
    String? timeWindow;
    int? height;
    int? weight;
    String? firstName;
    String? lastName;
    String? contactEmail;
    String? contactPhone;
    String? contextualStatus;
    String? stepDefinition;
    String? pickupFrom;
    String? pickupTo;
    dynamic passportNumber;
    dynamic passportIssueDate;
    dynamic passportExpiryDate;
    bool? isTravelerVip;
    bool? familyNeedsRepatriation;
    dynamic pickupInstitutionContactName;
    dynamic pickupInstitutionContactPhone;
    dynamic deliveryInstitutionContactName;
    dynamic deliveryInstitutionContactPhone;
    bool? didPatientReceiveSurgery;
    dynamic surgeryDescription;
    bool? isPatientCoTransportable;
    dynamic patientIdNumber;
    dynamic noOfCheckedLuggage1;
    dynamic noOfCheckedLuggage2;
    dynamic relevantMedicalHistory;
    bool? useImperialUnits;
    dynamic heightFeetImperial;
    dynamic weightImperial;
    dynamic heightInchesImperial;
    dynamic fitToFlyDate;
    dynamic tailNumber;
    List<Note>? notes;
    dynamic icd10Classification;
    String? stepLevel;
    String? sex;
    String? alarmCenter;
    dynamic passportCountry;
    dynamic patientSeverity;
    String? pickupCity;
    String? deliveryCity;
    String? pickupInstitution;
    String? deliveryInstitution;
    DateTime? timeEnd;
    DateTime? timeStart;

    TransportDetails({
        this.transportId,
        this.caseReferenceNumber,
        this.age,
        this.transportStatusName,
        this.timeWindow,
        this.height,
        this.weight,
        this.firstName,
        this.lastName,
        this.contactEmail,
        this.contactPhone,
        this.contextualStatus,
        this.stepDefinition,
        this.pickupFrom,
        this.pickupTo,
        this.passportNumber,
        this.passportIssueDate,
        this.passportExpiryDate,
        this.isTravelerVip,
        this.familyNeedsRepatriation,
        this.pickupInstitutionContactName,
        this.pickupInstitutionContactPhone,
        this.deliveryInstitutionContactName,
        this.deliveryInstitutionContactPhone,
        this.didPatientReceiveSurgery,
        this.surgeryDescription,
        this.isPatientCoTransportable,
        this.patientIdNumber,
        this.noOfCheckedLuggage1,
        this.noOfCheckedLuggage2,
        this.relevantMedicalHistory,
        this.useImperialUnits,
        this.heightFeetImperial,
        this.weightImperial,
        this.heightInchesImperial,
        this.fitToFlyDate,
        this.tailNumber,
        this.notes,
        this.icd10Classification,
        this.stepLevel,
        this.sex,
        this.alarmCenter,
        this.passportCountry,
        this.patientSeverity,
        this.pickupCity,
        this.deliveryCity,
        this.pickupInstitution,
        this.deliveryInstitution,
        this.timeEnd,
        this.timeStart,
    });

    factory TransportDetails.fromJson(Map<String, dynamic> json) => TransportDetails(
        transportId: json["transportId"],
        caseReferenceNumber: json["caseReferenceNumber"],
        age: json["age"],
        transportStatusName: json["transportStatusName"],
        timeWindow: json["timeWindow"],
        height: json["height"],
        weight: json["weight"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        contactEmail: json["contactEmail"],
        contactPhone: json["contactPhone"],
        contextualStatus: json["contextualStatus"],
        stepDefinition: json["stepDefinition"],
        pickupFrom: json["pickupFrom"],
        pickupTo: json["pickupTo"],
        passportNumber: json["passportNumber"],
        passportIssueDate: json["passportIssueDate"],
        passportExpiryDate: json["passportExpiryDate"],
        isTravelerVip: json["isTravelerVip"],
        familyNeedsRepatriation: json["familyNeedsRepatriation"],
        pickupInstitutionContactName: json["pickupInstitutionContactName"],
        pickupInstitutionContactPhone: json["pickupInstitutionContactPhone"],
        deliveryInstitutionContactName: json["deliveryInstitutionContactName"],
        deliveryInstitutionContactPhone: json["deliveryInstitutionContactPhone"],
        didPatientReceiveSurgery: json["didPatientReceiveSurgery"],
        surgeryDescription: json["surgeryDescription"],
        isPatientCoTransportable: json["isPatientCoTransportable"],
        patientIdNumber: json["patientIdNumber"],
        noOfCheckedLuggage1: json["noOfCheckedLuggage1"],
        noOfCheckedLuggage2: json["noOfCheckedLuggage2"],
        relevantMedicalHistory: json["relevantMedicalHistory"],
        useImperialUnits: json["useImperialUnits"],
        heightFeetImperial: json["heightFeetImperial"],
        weightImperial: json["weightImperial"],
        heightInchesImperial: json["heightInchesImperial"],
        fitToFlyDate: json["fitToFlyDate"],
        tailNumber: json["tailNumber"],
        notes: json["notes"] == null ? [] : List<Note>.from(json["notes"]!.map((x) => Note.fromJson(x))),
        icd10Classification: json["icd10Classification"],
        stepLevel: json["stepLevel"],
        sex: json["sex"],
        alarmCenter: json["alarmCenter"],
        passportCountry: json["passportCountry"],
        patientSeverity: json["patientSeverity"],
        pickupCity: json["pickupCity"],
        deliveryCity: json["deliveryCity"],
        pickupInstitution: json["pickupInstitution"],
        deliveryInstitution: json["deliveryInstitution"],
        timeEnd: json["timeEnd"] == null ? null : DateTime.parse(json["timeEnd"]),
        timeStart: json["timeStart"] == null ? null : DateTime.parse(json["timeStart"]),
    );

    Map<String, dynamic> toJson() => {
        "transportId": transportId,
        "caseReferenceNumber": caseReferenceNumber,
        "age": age,
        "transportStatusName": transportStatusName,
        "timeWindow": timeWindow,
        "height": height,
        "weight": weight,
        "firstName": firstName,
        "lastName": lastName,
        "contactEmail": contactEmail,
        "contactPhone": contactPhone,
        "contextualStatus": contextualStatus,
        "stepDefinition": stepDefinition,
        "pickupFrom": pickupFrom,
        "pickupTo": pickupTo,
        "passportNumber": passportNumber,
        "passportIssueDate": passportIssueDate,
        "passportExpiryDate": passportExpiryDate,
        "isTravelerVip": isTravelerVip,
        "familyNeedsRepatriation": familyNeedsRepatriation,
        "pickupInstitutionContactName": pickupInstitutionContactName,
        "pickupInstitutionContactPhone": pickupInstitutionContactPhone,
        "deliveryInstitutionContactName": deliveryInstitutionContactName,
        "deliveryInstitutionContactPhone": deliveryInstitutionContactPhone,
        "didPatientReceiveSurgery": didPatientReceiveSurgery,
        "surgeryDescription": surgeryDescription,
        "isPatientCoTransportable": isPatientCoTransportable,
        "patientIdNumber": patientIdNumber,
        "noOfCheckedLuggage1": noOfCheckedLuggage1,
        "noOfCheckedLuggage2": noOfCheckedLuggage2,
        "relevantMedicalHistory": relevantMedicalHistory,
        "useImperialUnits": useImperialUnits,
        "heightFeetImperial": heightFeetImperial,
        "weightImperial": weightImperial,
        "heightInchesImperial": heightInchesImperial,
        "fitToFlyDate": fitToFlyDate,
        "tailNumber": tailNumber,
        "notes": notes == null ? [] : List<dynamic>.from(notes!.map((x) => x.toJson())),
        "icd10Classification": icd10Classification,
        "stepLevel": stepLevel,
        "sex": sex,
        "alarmCenter": alarmCenter,
        "passportCountry": passportCountry,
        "patientSeverity": patientSeverity,
        "pickupCity": pickupCity,
        "deliveryCity": deliveryCity,
        "pickupInstitution": pickupInstitution,
        "deliveryInstitution": deliveryInstitution,
        "timeEnd": timeEnd?.toIso8601String(),
        "timeStart": timeStart?.toIso8601String(),
    };
}

class Note {
    dynamic attachmentId;
    String? note;
    DateTime? createdOn;
    String? createdBy;
    String? profileImageThingId;

    Note({
        this.attachmentId,
        this.note,
        this.createdOn,
        this.createdBy,
        this.profileImageThingId,
    });

    factory Note.fromJson(Map<String, dynamic> json) => Note(
        attachmentId: json["attachmentId"],
        note: json["note"],
        createdOn: json["createdOn"] == null ? null : DateTime.parse(json["createdOn"]),
        createdBy: json["createdBy"],
        profileImageThingId: json["profileImage_ThingId"],
    );

    Map<String, dynamic> toJson() => {
        "attachmentId": attachmentId,
        "note": note,
        "createdOn": createdOn?.toIso8601String(),
        "createdBy": createdBy,
        "profileImage_ThingId": profileImageThingId,
    };
}