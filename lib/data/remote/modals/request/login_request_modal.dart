class LoginRequestModel {
  final int clientId;
  final int agentId;
  final String password;

  LoginRequestModel({
    required this.clientId,
    required this.agentId,
    required this.password,
  });

  // Convert JSON to Model
  factory LoginRequestModel.fromJson(Map<String, dynamic> json) {
    return LoginRequestModel(
      clientId: json['ClientID'],
      agentId: json['AgentID'],
      password: json['Password'],
    );
  }

  // Convert Model to JSON
  Map<String, dynamic> toJson() {
    return {
      'ClientID': clientId,
      'AgentID': agentId,
      'Password': password,
    };
  }
}
