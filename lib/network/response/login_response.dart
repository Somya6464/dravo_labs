
import 'dart:convert';

LoginResponse loginResponseFromJson(String str) => LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

class LoginResponse {
    LoginResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data data;
    String message;
    int status;

    factory LoginResponse.fromJson(Map<dynamic, dynamic> json) => LoginResponse(
        data: Data.fromJson(json["data"]),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": data.toJson(),
        "message": message,
        "status": status,
    };
}

class Data {
    Data({
        required this.userEmail,
        required this.userAccountStatus,
        required this.roles,
        required this.userRegistered,
        required this.lastName,
        required this.displayName,
        required this.token,
        required this.userLogin,
        required this.userUrl,
        required this.userNicename,
        required this.id,
        required this.userActivationKey,
        required this.firstName,
    });

    String userEmail;
    String userAccountStatus;
    List<String> roles;
    DateTime userRegistered;
    String lastName;
    String displayName;
    String token;
    String userLogin;
    String userUrl;
    String userNicename;
    String id;
    String userActivationKey;
    String firstName;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        userEmail: json["user_email"],
        userAccountStatus: json["user_account_status"],
        roles: List<String>.from(json["roles"].map((x) => x)),
        userRegistered: DateTime.parse(json["user_registered"]),
        lastName: json["last_name"],
        displayName: json["display_name"],
        token: json["token"],
        userLogin: json["user_login"],
        userUrl: json["user_url"],
        userNicename: json["user_nicename"],
        id: json["id"],
        userActivationKey: json["user_activation_key"],
        firstName: json["first_name"],
    );

    Map<dynamic, dynamic> toJson() => {
        "user_email": userEmail,
        "user_account_status": userAccountStatus,
        "roles": List<dynamic>.from(roles.map((x) => x)),
        "user_registered": userRegistered.toIso8601String(),
        "last_name": lastName,
        "display_name": displayName,
        "token": token,
        "user_login": userLogin,
        "user_url": userUrl,
        "user_nicename": userNicename,
        "id": id,
        "user_activation_key": userActivationKey,
        "first_name": firstName,
    };
}
