// To parse this JSON data, do
//
//     final transportmodel = transportmodelFromJson(jsonString);

import 'dart:convert';

List<Transportmodel> transportmodelFromJson(String str) => List<Transportmodel>.from(json.decode(str).map((x) => Transportmodel.fromJson(x)));

String transportmodelToJson(List<Transportmodel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Transportmodel {
    String? transportId;
    String? caseReference;
    String? stepLevel;
    int? age;
    String? from;
    String? to;
    String? alarmCenter;
    DateTime? timeStart;
    DateTime? timeEnd;
    String? timeWindow;
    String? contextualStatus;

    Transportmodel({
        this.transportId,
        this.caseReference,
        this.stepLevel,
        this.age,
        this.from,
        this.to,
        this.alarmCenter,
        this.timeStart,
        this.timeEnd,
        this.timeWindow,
        this.contextualStatus,
    });

    factory Transportmodel.fromJson(Map<String, dynamic> json) => Transportmodel(
        transportId: json["transportId"],
        caseReference: json["caseReference"],
        stepLevel: json["stepLevel"],
        age: json["age"],
        from: json["from"],
        to: json["to"],
        alarmCenter: json["alarmCenter"],
        timeStart: json["timeStart"] == null ? null : DateTime.parse(json["timeStart"]),
        timeEnd: json["timeEnd"] == null ? null : DateTime.parse(json["timeEnd"]),
        timeWindow: json["timeWindow"],
        contextualStatus: json["contextualStatus"],
    );

    Map<String, dynamic> toJson() => {
        "transportId": transportId,
        "caseReference": caseReference,
        "stepLevel": stepLevel,
        "age": age,
        "from": from,
        "to": to,
        "alarmCenter": alarmCenter,
        "timeStart": timeStart?.toIso8601String(),
        "timeEnd": timeEnd?.toIso8601String(),
        "timeWindow": timeWindow,
        "contextualStatus": contextualStatus,
    };
}
