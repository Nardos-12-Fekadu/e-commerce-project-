class User {
  final int id;
  final String email;
  final String username;
  final String password;
  final String firstName;
  final String lastName;
  final String phone;
  final String city;
  final String street;
  final int number;
  final String zipcode;

  User({
    required this.id,
    required this.email,
    required this.username,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.city,
    required this.street,
    required this.number,
    required this.zipcode,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final address = json['address'];

    return User(
      id: json['id'],
      email: json['email'],
      username: json['username'],
      password: json['password'],
      firstName: json['name']['firstname'],
      lastName: json['name']['lastname'],
      phone: json['phone'],
      city: address['city'],
      street: address['street'],
      number: address['number'],
      zipcode: address['zipcode'],
    );
  }
}