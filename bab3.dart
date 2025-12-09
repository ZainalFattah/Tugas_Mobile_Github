class Contact {
  String name;
  String phone;
  Contact(this.name, this.phone);
  String display() {
    return "$name • $phone";
  }
}

class PersonalContact extends Contact {
  DateTime? birthDate;
  PersonalContact(String name, String phone, {this.birthDate})
      : super(name, phone);

  @override
  String display() {
    if (birthDate != null) {
      String dob =
          "${birthDate!.year}-${birthDate!.month.toString().padLeft(2, '0')}-${birthDate!.day.toString().padLeft(2, '0')}";
      return "[Personal] $name • $phone • DOB: $dob";
    }
    return "[Personal] $name • $phone";
  }
}

class BusinessContact extends Contact {
  String company;

  BusinessContact(String name, String phone, this.company) : super(name, phone);

  @override
  String display() {
    return "[Business] $name • $phone • $company";
  }
}

void main() {
  print("+===================+");
  print("|NAMA: Zainal Fattah|");
  print("|NIM : 32602300013  |");
  print("+===================+\n");

  Contact c;

  // a) Objek Contact biasa
  c = Contact("Rama", "08123456789");
  print(c.display());

  // b) Objek PersonalContact dengan birthDate
  c = PersonalContact(
    "Sinta",
    "08987654321",
    birthDate: DateTime(2003, 12, 17),
  );
  print(c.display());

  // c) Objek BusinessContact dengan company
  c = BusinessContact(
    "Dewi",
    "0811112222",
    "Tech Nusantara Corp",
  );
  print(c.display());
}
