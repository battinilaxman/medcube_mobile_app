// To parse this JSON data, do
//
//     final profile = profileFromJson(jsonString);

import 'dart:convert';

Profile profileFromJson(String str) => Profile.fromJson(json.decode(str));

String profileToJson(Profile data) => json.encode(data.toJson());

class Profile {
    String? firstName;
    String? lastName;
    String? about;
    String? occupation;
    String? city;
    String? country;
    List<Skill>? skills;
    List<Language>? languages;
    bool? isActive;
    dynamic homeAddress;
    dynamic nokFirstName;
    dynamic nokMiddleName;
    dynamic nokLastName;
    dynamic nokRelation;
    dynamic nokPhoneNumber;
    dynamic licenceNo;
    String? escortOwner;
    String? homeCity;
    String? homeCountry;
    String? phoneNumber;
    String? emailAddress;

    Profile({
        this.firstName,
        this.lastName,
        this.about,
        this.occupation,
        this.city,
        this.country,
        this.skills,
        this.languages,
        this.isActive,
        this.homeAddress,
        this.nokFirstName,
        this.nokMiddleName,
        this.nokLastName,
        this.nokRelation,
        this.nokPhoneNumber,
        this.licenceNo,
        this.escortOwner,
        this.homeCity,
        this.homeCountry,
        this.phoneNumber,
        this.emailAddress,
    });

    factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        firstName: json["firstName"],
        lastName: json["lastName"],
        about: json["about"],
        occupation: json["occupation"],
        city: json["city"],
        country: json["country"],
        skills: json["skills"] == null ? [] : List<Skill>.from(json["skills"]!.map((x) => Skill.fromJson(x))),
        languages: json["languages"] == null ? [] : List<Language>.from(json["languages"]!.map((x) => Language.fromJson(x))),
        isActive: json["isActive"],
        homeAddress: json["homeAddress"],
        nokFirstName: json["nokFirstName"],
        nokMiddleName: json["nokMiddleName"],
        nokLastName: json["nokLastName"],
        nokRelation: json["nokRelation"],
        nokPhoneNumber: json["nokPhoneNumber"],
        licenceNo: json["licenceNo"],
        escortOwner: json["escortOwner"],
        homeCity: json["homeCity"],
        homeCountry: json["homeCountry"],
        phoneNumber: json["phoneNumber"],
        emailAddress: json["emailAddress"],
    );

    Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "about": about,
        "occupation": occupation,
        "city": city,
        "country": country,
        "skills": skills == null ? [] : List<dynamic>.from(skills!.map((x) => x.toJson())),
        "languages": languages == null ? [] : List<dynamic>.from(languages!.map((x) => x.toJson())),
        "isActive": isActive,
        "homeAddress": homeAddress,
        "nokFirstName": nokFirstName,
        "nokMiddleName": nokMiddleName,
        "nokLastName": nokLastName,
        "nokRelation": nokRelation,
        "nokPhoneNumber": nokPhoneNumber,
        "licenceNo": licenceNo,
        "escortOwner": escortOwner,
        "homeCity": homeCity,
        "homeCountry": homeCountry,
        "phoneNumber": phoneNumber,
        "emailAddress": emailAddress,
    };
}

class Language {
    String? languageName;

    Language({
        this.languageName,
    });

    factory Language.fromJson(Map<String, dynamic> json) => Language(
        languageName: json["languageName"],
    );

    Map<String, dynamic> toJson() => {
        "languageName": languageName,
    };
}

class Skill {
    String? skillName;

    Skill({
        this.skillName,
    });

    factory Skill.fromJson(Map<String, dynamic> json) => Skill(
        skillName: json["skillName"],
    );

    Map<String, dynamic> toJson() => {
        "skillName": skillName,
    };
}
