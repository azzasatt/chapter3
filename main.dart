class Robot {
  String name = 'Робот';
  int batteryLevel = 100;

  void introduce() {
    print('Привет, я робот $name, заряд батареи: $batteryLevel%.');
  }
}

class Counter {
  int _value = 0;

  void increment() {
    _value++;
  }

  void reset() {
    _value = 0;
  }

  void show() {
    print('Счётчик: $_value');
  }
}

class CoffeeMachine {
  int waterMl = 500;
  int beansG = 100;
  int cupsMade = 0;

  void addWater(int ml) {
    if (ml > 0) {
      waterMl += ml;
    }
  }

  void addBeans(int grams) {
    if (grams > 0) {
      beansG += grams;
    }
  }

  bool makeEspresso() {
    if (waterMl < 40 || beansG < 8) {
      return false;
    }
    waterMl -= 40;
    beansG -= 8;
    cupsMade++;
    return true;
  }
}

class BankAccount {
  String number = '';
  double balance = 0.0;

  bool deposit(double amount) {
    if (amount <= 0) {
      return false;
    }
    balance += amount;
    return true;
  }

  bool withdraw(double amount) {
    if (amount <= 0 || amount > balance) {
      return false;
    }
    balance -= amount;
    return true;
  }
}

class GameCharacter {
  String name = 'Герой';
  int health = 100;
  int maxHealth = 100;

  bool isAlive() {
    return health > 0;
  }

  void takeDamage(int damage) {
    if (damage <= 0) {
      return;
    }
    health -= damage;
    if (health < 0) {
      health = 0;
    }
  }

  void heal(int amount) {
    if (!isAlive() || amount <= 0) {
      return;
    }
    health += amount;
    if (health > maxHealth) {
      health = maxHealth;
    }
  }
}

class SmartLamp {
  bool isOn = false;
  int brightness = 0;
  String color = 'белый';

  void turnOn() {
    isOn = true;
  }

  void turnOff() {
    isOn = false;
  }

  void setBrightness(int brightness) {
    if (!isOn) {
      return;
    }
    if (brightness < 0) {
      this.brightness = 0;
    } else if (brightness > 100) {
      this.brightness = 100;
    } else {
      this.brightness = brightness;
    }
  }

  void setColor(String color) {
    this.color = color;
  }

  String describe() {
    String state = isOn ? 'включена' : 'выключена';
    return '$state, яркость $brightness, цвет «$color»';
  }
}

class Student {
  String name = '';
  List<int> grades = [];

  void addGrade(int grade) {
    grades.add(grade);
  }

  double averageGrade() {
    if (grades.isEmpty) {
      return 0.0;
    }
    int sum = 0;
    for (int g in grades) {
      sum += g;
    }
    return sum / grades.length;
  }

  int? bestGrade() {
    if (grades.isEmpty) {
      return null;
    }
    int best = grades[0];
    for (int g in grades) {
      if (g > best) {
        best = g;
      }
    }
    return best;
  }

  bool hasDebt() {
    for (int g in grades) {
      if (g < 3) {
        return true;
      }
    }
    return false;
  }
}

class TemperatureSensor {
  List<double> _measurements = [
    21.0,
    19.5,
    18.0,
    20.5,
    22.0,
    23.5,
    24.0,
    21.5,
    19.0,
    23.2,
  ];
  int _index = 0;
  double lastMeasurement = 0.0;

  double? nextMeasurement() {
    if (_index >= _measurements.length) {
      return null;
    }
    lastMeasurement = _measurements[_index];
    _index++;
    return lastMeasurement;
  }
}

class Heater {
  bool isOn = false;

  void update(double temperature) {
    if (temperature < 20.0) {
      isOn = true;
    } else if (temperature > 23.0) {
      isOn = false;
    }
  }
}

void runTask31() {
  Robot r1 = Robot()
    ..name = 'Атлас'
    ..batteryLevel = 90;
  Robot r2 = Robot()
    ..name = 'Валли'
    ..batteryLevel = 42;
  r1.introduce();
  r2.introduce();
}

void runTask32() {
  Counter counter = Counter();
  counter.increment();
  counter.increment();
  counter.increment();
  counter.show();
  counter.reset();
  counter.show();
}

void runTask33() {
  CoffeeMachine machine = CoffeeMachine()
    ..waterMl = 80
    ..beansG = 16;
    if (machine.makeEspresso()) {
    print('Эспресссссо 1 готов. Чашек: ${machine.cupsMade}, вода: ${machine.waterMl}, зёрна: ${machine.beansG}');
  } else {
    print('Не хватило ресурсов для эспрессо 1');
  }

  if (machine.makeEspresso()) {
    print('Эспрессо 2 готов. Чашек: ${machine.cupsMade}, вода: ${machine.waterMl}, зёрна: ${machine.beansG}');
  } else {
    print('Не хватило ресурсов для эспрессо 2');
  }

  if (machine.makeEspresso()) {
    print('Эспрессо 3 готов.');
  } else {
    print('Не хватило ресурсов для эспрессо 3. Состояние не изменилось: вода ${machine.waterMl}, зёрна ${machine.beansG}');
  }
}

void runTask34() {
  BankAccount account = BankAccount()
    ..number = 'ACC-67'
    ..balance = 1000.0;

  print('Пополнение 500: ${account.deposit(500)}, баланс: ${account.balance}');
  print('Пополнение 0: ${account.deposit(0)}, баланс: ${account.balance}');
  print('Снятие 300: ${account.withdraw(300)}, баланс: ${account.balance}');
  print('Снятие 0: ${account.withdraw(0)}, баланс: ${account.balance}');
  print('Снятие 5000 (больше остатка): ${account.withdraw(5000)}, баланс: ${account.balance}');
}

void runTask35() {
  GameCharacter hero = GameCharacter()
    ..name = 'Кай'
    ..health = 100
    ..maxHealth = 100;

  print('Старт (ожид. 100): ${hero.health}, жив: ${hero.isAlive()}');
  hero.takeDamage(40);
  print('Урон 40 (ожид. 60): ${hero.health}, жив: ${hero.isAlive()}');
  hero.heal(25);
  print('Лечение 25 (ожид. 85): ${hero.health}, жив: ${hero.isAlive()}');
  hero.heal(50);
  print('Лечение 50 сверх max (ожид. 100): ${hero.health}, жив: ${hero.isAlive()}');
  hero.takeDamage(150);
  print('Урон 150 (ожид. 0): ${hero.health}, жив: ${hero.isAlive()}');
  hero.heal(30);
  print('Лечение мёртвого 30 (ожид. 0): ${hero.health}, жив: ${hero.isAlive()}');
}

void runTask36() {
  SmartLamp lamp = SmartLamp();
  print('Начало: ${lamp.describe()}');

  lamp.turnOn();
  print('включить -> ${lamp.describe()}');

  lamp.setBrightness(70);
  print('установить яркость 70 -> ${lamp.describe()}');

  lamp.setColor('жёлтый');
  print('сменить цвет на «жёлтый» -> ${lamp.describe()}');

  lamp.turnOff();
  print('выключить -> ${lamp.describe()}');

  lamp.setBrightness(40);
  print('установить яркость 40 -> ${lamp.describe()}');

  lamp.turnOn();
  print('включить -> ${lamp.describe()}');
}

void runTask37() {
  Student emptyStudent = Student()..name = 'Ламуся';
  print('${emptyStudent.name} (без оценок): среднее = ${emptyStudent.averageGrade()}, лучший = ${emptyStudent.bestGrade()}, долг = ${emptyStudent.hasDebt()}');

  Student student = Student()..name = 'Герцог';
  student.addGrade(4);
  student.addGrade(5);
  student.addGrade(2);
  student.addGrade(5);
  print('${student.name}: среднее = ${student.averageGrade()}, лучший = ${student.bestGrade()}, долг = ${student.hasDebt()}');
}

void runTask38() {
  TemperatureSensor sensor = TemperatureSensor();
  Heater heater = Heater();

  for (int i = 1; i <= 10; i++) {
    double? temp = sensor.nextMeasurement();
    if (temp != null) {
      heater.update(temp);
      String heaterStatus = heater.isOn ? 'включён' : 'выключен';
      print('Измерение $i: $temp °C -> обогреватель: $heaterStatus');
    }
  }
}

void main() {
  runTask31();
  runTask32();
  runTask33();
  runTask34();
  runTask35();
  runTask36();
  runTask37();
  runTask38();
}
