/// Entidade de usuário do domínio
class User {
  final String id;
  final String email;
  final String? name;
  final String? token;

  const User({
    required this.id,
    required this.email,
    this.name,
    this.token,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.email == email &&
        other.name == name &&
        other.token == token;
  }

  @override
  int get hashCode => id.hashCode ^ email.hashCode ^ name.hashCode ^ token.hashCode;
}

