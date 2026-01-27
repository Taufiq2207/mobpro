class Contact {
  final String name;
  final String phone;
  Contact(this.name, this.phone);
  String display() => '$name • $phone';
}

class PersonalContact extends Contact {
  final DateTime? birthDate;
  PersonalContact(String name, String phone, {this.birthDate})
    : super(name, phone);
  @override
  String display() {
    final base = '[Personal] ${super.display()}';
    if (birthDate == null) return base;
    final ymd = birthDate!.toIso8601String().split('T').first;
    return '$base • DOB: $ymd';
  }
}

class BusinessContact extends Contact {
  final String company;
  BusinessContact(String name, String phone, this.company) : super(name, phone);
  @override
  String display() => '[Business] ${name} • ${phone} • ${company}';
}

void main() {
  print('Nama : Zidan Syarif Hidayat');
  print('NIM  : 32602300066\n');

  // variable bertipe Contact
  late Contact contact;

  // 1) Contact biasa
  contact = Contact('Zidan', '081234567890');
  print(contact.display());

  // 2) PersonalContact dengan birthDate
  contact = PersonalContact(
    'Budi',
    '08111111111',
    birthDate: DateTime(2000, 5, 10),
  );
  print(contact.display());

  // 3) BusinessContact dengan company
  contact = BusinessContact('Citra', '089876543210', 'PT Sinar Jaya');
  print(contact.display());
}
