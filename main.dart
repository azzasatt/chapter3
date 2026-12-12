class Robot {
  String name = 'Робот';
  int batteryLevel = 100;
}

class Smartphone {
  String brand = '';
  String model = '';
  int memoryGb = 128;
  bool isOn = false;
}

class Book {
  String title = '';
  String author = '';
  int year = 2000;
  bool isAviable = true;
}

class GameCharacter {
  String name = '';
  int health = 100;
  int level = 1;
}

class Computer {
  String model = '';
  int ramGb = 8;
  bool isOn = false;
}

class Client {
  String fullName = '';
  String phone = '';
}

class BankAccount {
  String number = '';
  double balance = 0.0;
  String currency = '';
  String ownerName = '';
}

void runTask21() {
  Robot robot = Robot();
  robot.name = 'R2';
  robot.batteryLevel = 100;
  robot.batteryLevel -= 15;

  print('Робот ${robot.name}: заряд ${robot.batteryLevel}%.');
}

void runTask22() {
  Smartphone phone1 = Smartphone();
  phone1.brand = 'Samsung';
  phone1.model = 'Xiomi 16B';
  phone1.memoryGb = 256;
  phone1.isOn = false;

  Smartphone phone2 = Smartphone();
  phone2.brand = 'Apple';
  phone2.model = 'Apple 18 Pro Max v malinovom qvete';
  phone2.memoryGb = 128;
  phone2.isOn = false;

  phone1.isOn = true;

  print('Телефон 1: ${phone1.brand} ${phone1.model}, ${phone1.memoryGb} ГБ, включен: ${phone1.isOn}');
  print('Телефон 2: ${phone2.brand} ${phone2.model}, ${phone2.memoryGb} ГБ, включен: ${phone2.isOn}');
}

void runTask24() {
  Book b1 = Book();
  b1.title = 'Грозовой перевал';
  b1.author = 'Эмили Бронте';
  b1.year = 2005;
  b1.isAviable = true;

  Book b2 = Book();
  b2.title = 'Чупча';
  b2.author = 'Лев Толстой';
  b2.year = 1877;
  b2.isAviable = false;

  Book b3 = Book();
  b3.title = 'Черный кофе';
  b3.author = 'Агата Кристи';
  b3.year = 1995;
  b3.isAviable = true;

  Book b4 = Book();
  b4.title = 'Смерть на поле для гольфа';
  b4.author = 'Агата Кристи';
  b4.year = 1967;
  b4.isAviable = false;

  Book b5 = Book();
  b5.title = 'Сумерки';
  b5.author = 'Стефани Майерс';
  b5.year = 2005;
  b5.isAviable = true;

  List<Book> catalog = [b1, b2, b3, b4, b5];
  int availableCount = 0;

  for (Book book in catalog) {
    if (book.isAviable) {
      print('${book.title} - ${book.author} (${book.year})');
      availableCount++;
    }
  }

  print('Количество доступных книг: $availableCount');
}

void runTask25() {
  GameCharacter c1 = GameCharacter();
  c1.name = 'Альбедо';
  c1.health = 6767;
  c1.level = 9;

  GameCharacter c2 = GameCharacter();
  c2.name = 'БлокБастер';
  c2.health = 666;
  c2.level = 2;

  GameCharacter c3 = GameCharacter();
  c3.name = 'Матвей Будяк';
  c3.health = 5200;
  c3.level = 20;

  List<GameCharacter> party = [c1, c2, c3];

  GameCharacter strongest = party[0];

  for (GameCharacter character in party) {
    if (character.level > strongest.level) {
      strongest = character;
    }
  }

  print('Самый опытный и крутой перс: ${strongest.name} (уровень ${strongest.level})');
}

void runTask26() {
  Computer a = Computer();
  a.model = 'ASUS Macdonalds';
  a.ramGb = 16;

  Computer b = Computer();
  b.ramGb = 32;

  print('a.ramGb = ${a.ramGb}, b.ramGb = ${b.ramGb}');

  Computer c = Computer();
  c.model = 'Hipper pooper';
  c.ramGb = b.ramGb;

  

  print('a.ramGb = ${a.ramGb}, c.ramGb = ${c.ramGb}');

}

void runTask27() {
  Client client1 = Client();
  client1.fullName = 'Смирнов';
  client1.phone = '+7 701 111 22 33';

  Client client2 = Client();
  client2.fullName = 'Ким';
  client2.phone = '+7 702 444 55 66';

  BankAccount acc1 = BankAccount();
  acc1.number = '1001';
  acc1.balance = 5400.50;
  acc1.currency = 'RUB';
  acc1.ownerName = client1.fullName;

  BankAccount acc2 = BankAccount();
  acc2.number = '1002';
  acc2.balance = 120.00;
  acc2.currency = 'USD';
  acc2.ownerName = client2.fullName;

  BankAccount acc3 = BankAccount();
  acc3.number = '1003';
  acc3.balance = 0.0;
  acc3.currency = 'KZT';
  acc3.ownerName = client1.fullName;

  List<BankAccount> accounts = [acc1, acc2, acc3];

  for (BankAccount acc in accounts) {
    print('${acc.ownerName} — ${acc.number} — ${acc.balance} ${acc.currency}');
  }
}

void runTask28() {
  Computer pc1 = Computer();
  pc1.model = 'Dell OptiPlex';
  pc1.ramGb = 16;
  pc1.isOn = true;

  Computer pc2 = Computer();
  pc2.model = 'HP ProDesk';
  pc2.ramGb = 8;
  pc2.isOn = false;

  Computer pc3 = Computer();
  pc3.model = 'Apple Mac mini';
  pc3.ramGb = 32;
  pc3.isOn = true;

  List<Computer> computers = [pc1, pc2, pc3];

  Smartphone phone1 = Smartphone();
  phone1.brand = 'Google';
  phone1.memoryGb = 128;
  phone1.isOn = true;

  Smartphone phone2 = Smartphone();
  phone2.brand = 'Xiaomi';
  phone2.memoryGb = 256;
  phone2.isOn = false;

  Smartphone phone3 = Smartphone();
  phone3.brand = 'Samsung';
  phone3.memoryGb = 512;
  phone3.isOn = true;

  List<Smartphone> phones = [phone1, phone2, phone3];

  int totalMemoryGb = 0;

  print('Отчёт по компьютерам:');

  for (Computer pc in computers) {
    print('  ${pc.model}: ${pc.ramGb} ГБ, включён: ${pc.isOn}');
    totalMemoryGb += pc.ramGb;
  }

  print('Отчёт по смартфонам:');

  for (Smartphone phone in phones) {
    print('  ${phone.brand}: ${phone.memoryGb} ГБ, включён: ${phone.isOn}');
    totalMemoryGb += phone.memoryGb;
  }

  print('Общий объём памяти всей техники: $totalMemoryGb ГБ');
}

void main() {
  runTask21();
  runTask22();
  runTask24();
  runTask25();
  runTask26();
  runTask27();
  runTask28();
}