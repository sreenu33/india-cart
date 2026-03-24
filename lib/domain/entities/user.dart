import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String email;
  final String username;
  final String password;
  final Name name;
  final Address address;
  final String phone;

  const User({
    required this.id,
    required this.email,
    required this.username,
    required this.password,
    required this.name,
    required this.address,
    required this.phone,
  });

  User copyWith({
    int? id,
    String? email,
    String? username,
    String? password,
    Name? name,
    Address? address,
    String? phone,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      username: username ?? this.username,
      password: password ?? this.password,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
    );
  }

  @override
  List<Object?> get props => [
    id,
    email,
    username,
    password,
    name,
    address,
    phone,
  ];
}

class Name extends Equatable {
  final String firstname;
  final String lastname;

  const Name({required this.firstname, required this.lastname});

  Name copyWith({String? firstname, String? lastname}) {
    return Name(
      firstname: firstname ?? this.firstname,
      lastname: lastname ?? this.lastname,
    );
  }

  @override
  List<Object?> get props => [firstname, lastname];
}

class Address extends Equatable {
  final String city;
  final String street;
  final int number;
  final String zipcode;
  final Geolocation geolocation;

  const Address({
    required this.city,
    required this.street,
    required this.number,
    required this.zipcode,
    required this.geolocation,
  });

  Address copyWith({
    String? city,
    String? street,
    int? number,
    String? zipcode,
    Geolocation? geolocation,
  }) {
    return Address(
      city: city ?? this.city,
      street: street ?? this.street,
      number: number ?? this.number,
      zipcode: zipcode ?? this.zipcode,
      geolocation: geolocation ?? this.geolocation,
    );
  }

  @override
  List<Object?> get props => [city, street, number, zipcode, geolocation];
}

class Geolocation extends Equatable {
  final String lat;
  final String long;

  const Geolocation({required this.lat, required this.long});

  Geolocation copyWith({String? lat, String? long}) {
    return Geolocation(lat: lat ?? this.lat, long: long ?? this.long);
  }

  @override
  List<Object?> get props => [lat, long];
}
