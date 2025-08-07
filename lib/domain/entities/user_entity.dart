/// User entity - represents the business object in the domain layer
class UserEntity {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final AddressEntity address;
  final CompanyEntity company;

  const UserEntity({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.address,
    required this.company,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserEntity &&
        other.id == id &&
        other.name == name &&
        other.username == username &&
        other.email == email &&
        other.phone == phone &&
        other.website == website &&
        other.address == address &&
        other.company == company;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        username.hashCode ^
        email.hashCode ^
        phone.hashCode ^
        website.hashCode ^
        address.hashCode ^
        company.hashCode;
  }

  @override
  String toString() {
    return 'UserEntity(id: $id, name: $name, username: $username, email: $email)';
  }
}

class AddressEntity {
  final String street;
  final String suite;
  final String city;
  final String zipcode;
  final GeoEntity geo;

  const AddressEntity({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
    required this.geo,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AddressEntity &&
        other.street == street &&
        other.suite == suite &&
        other.city == city &&
        other.zipcode == zipcode &&
        other.geo == geo;
  }

  @override
  int get hashCode {
    return street.hashCode ^
        suite.hashCode ^
        city.hashCode ^
        zipcode.hashCode ^
        geo.hashCode;
  }

  @override
  String toString() {
    return 'AddressEntity(street: $street, suite: $suite, city: $city, zipcode: $zipcode)';
  }
}

class GeoEntity {
  final String lat;
  final String lng;

  const GeoEntity({
    required this.lat,
    required this.lng,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GeoEntity && other.lat == lat && other.lng == lng;
  }

  @override
  int get hashCode => lat.hashCode ^ lng.hashCode;

  @override
  String toString() => 'GeoEntity(lat: $lat, lng: $lng)';
}

class CompanyEntity {
  final String name;
  final String catchPhrase;
  final String bs;

  const CompanyEntity({
    required this.name,
    required this.catchPhrase,
    required this.bs,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CompanyEntity &&
        other.name == name &&
        other.catchPhrase == catchPhrase &&
        other.bs == bs;
  }

  @override
  int get hashCode => name.hashCode ^ catchPhrase.hashCode ^ bs.hashCode;

  @override
  String toString() {
    return 'CompanyEntity(name: $name, catchPhrase: $catchPhrase, bs: $bs)';
  }
} 