//*Class and object

//A class defines the structure and behaviour of an entity, ehile an object is its actual instance containing value;
/*
class Vehicle {
  String vehicleNumber;
  String model;

  Vehicle({required this.vehicleNumber, required this.model});

  void displayDetails() {
    print('$vehicleNumber - $model');
  }
}

void main() {
  final vehicle = Vehicle(vehicleNumber: 'KA01H21234', model: "Activa");
  vehicle.displayDetails();
}
*/
//* Encapsulation
/*
// Encapstulation means wrapping data and methods together in a class and protecting the data from direct access we control how the data is accessed or modified.
// Example  a bank acount balance cant be directly modified you need to update it using method ither withdraw or deposit.

class Battery {
  double _temperature = 25;

  double get temperature => _temperature;
  void updateTemperature(double value) {
    if (value >= -20 && value <= 100) {
      _temperature = value;
    }
  }
}
*/

//*Inheritense
//Inheritense is a oops concept where one class can aquire and use another class property this helps us ti reuse the code and avoid duplication
/*
class VehicleAct {
  void start() {
    print('car Start');
  }
}

class Charging extends VehicleAct {
  void charging() {
    print('Vehicle Charging');
  }
}

void main() {
  Charging car = Charging();
  car.start();
  car.charging();
}
*/
/*
// Polymorfism
//Same method and interface can act diferently depending on the object that uses it;

abstract class NotficationService {
  void sendNotification();
}

class PushNotification implements NotficationService {
  @override
  void sendNotification() {
    print('Sending push notification');
  }
}

class SmsNotification implements NotficationService {
  @override
  void sendNotification() {
    print('Sending SMS');
  }
}

void main() {
  final NotficationService service = PushNotification();
  final NotficationService sservice = SmsNotification();

  service.sendNotification();
  sservice.sendNotification();
}

*/

//* Abstraction
// Abstraction hides the implimentation details and exposes only the required contract
abstract class VehicleRepository {
  Future<void> lockVehcicle(String vehicleId);
}

class VehicleRepositoryImpl implements VehicleRepository {
  @override
  Future<void> lockVehcicle(String vehicleId) async {
    print('Locking vehicle: $vehicleId');
  }
}

//Mixins
// Mixin allow you to rsuse behaiour across unreleated classes without traditional inheritance
/*
mixin LocationTracking{
  void trackLocation(){
    print('Tracking vehicle location');
  }
}

class VehicleController with LocationTracking{}

void main(){
  final controller = VehicleController();
  controller.trackLocation();
}
*/
// Extention
// Extention add functionalty to an existing type without modifying its original class
/*
extension StringExtention on String {
  bool get isValidVehicleNumber => length >= 8;
}

void main() {
  print('KA01Ab565'.isValidVehicleNumber);
}


// collections

List -> Ordered collection ,duplicate allowed
final vehicle = ['t','g','l'];
Set -> Uniquee values
final  num = <String>{'e','v','k'};
Map -> Key-value pairs

Queue First-in , first-out processing 
where() filters elements.
map() transforms elements.
reduce() combines elements into one value.
any() checks whether at least one element matches.
every() checks whether all elements match.

*/
