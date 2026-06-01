namespace logistics.fleet;

// ✅ Reusable Types
type Phone    : String(15);
type Email    : String(100);
type Amount   : Decimal(10,2);
type Distance : Decimal(10,2);
type City     : String(50);
type Address  : String(200);
type Rating   : Integer;



type VehicleType : String enum {
  Bike;
  Van;
  Truck;
  Trailer;
};

type FuelType : String enum {
  Petrol;
  Diesel;
  Electric;
  CNG;
};

type VehicleStatus : String enum {
  Available;
  OnTrip;
  Maintenance;
  Retired;
};

type DriverStatus : String enum {
  Available;
  OnTrip;
  OnLeave;
};

type ShipmentStatus : String enum {
  Booked;
  PickedUp;
  InTransit;
  OutForDelivery;
  Delivered;
  Failed;
};

type PaymentStatus : String enum {
  Pending;
  Paid;
  COD;
};

type CustomerTier : String enum {
  Regular;
  Premium;
  Enterprise;
};


// ✅ ENTITIES

entity Vehicles {
  key ID : UUID;
  registrationNumber : String;
  type : VehicleType;
  fuelType : FuelType;
  status : VehicleStatus default 'Available';
  mileage : Integer;
}

entity Drivers {
  key ID : UUID;
  name : String;
  phone : Phone;
  email : Email;
  experience : Integer;
  rating : Rating;
  status : DriverStatus;
  vehicle : Association to Vehicles;
}

entity Customers {
  key ID : UUID;
  name : String;
  phone : Phone;
  email : Email;
  city : City;
  tier : CustomerTier;
}

entity Routes {
  key ID : UUID;
  fromCity : City;
  toCity : City;
  distance : Distance;
}

entity Shipments {
  key ID : UUID;

  trackingNumber : String default 'TRK-0001';

  customer : Association to Customers;
  driver   : Association to Drivers;
  vehicle  : Association to Vehicles;

  status        : ShipmentStatus default 'Booked';
  paymentStatus : PaymentStatus default 'Pending';
  charges       : Amount;
}

entity ServiceRecords {
  key ID : UUID;
  vehicle : Association to Vehicles;
  serviceDate : Date;
  cost : Amount;
}
