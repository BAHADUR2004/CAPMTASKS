namespace platform.events;

// ✅ Reusable Types
type Email  : String(100);
type Phone  : String(15);
type Amount : Decimal(10,2);
type Rating : Integer;
type Name   : String(100);
type URL    : String(200);

// ✅ Enums
type EventType : String enum {
  Conference;
  Workshop;
  Seminar;
  Webinar;
  Meetup;
};

type EventStatus : String enum {
  Draft;
  Published;
  Ongoing;
  Completed;
  Cancelled;
};

type TicketType : String enum {
  General;
  VIP;
  Student;
};

type RegistrationStatus : String enum {
  Confirmed;
  Cancelled;
  Waitlisted;
  Attended;
};

type VenueType : String enum {
  Auditorium;
  ConferenceHall;
  Outdoor;
  Virtual;
};

// ✅ Entities

entity Venues {
  key ID       : UUID;
  name         : Name;
  address      : String;
  city         : String;
  capacity     : Integer;
  type         : VenueType;
  amenities    : String; // comma-separated
  hourlyRate   : Amount;
  contactPerson: String;
  phone        : Phone;
  isActive     : Boolean;
}

entity Events {
  key ID            : UUID;
  title             : String;
  description       : String;
  eventType         : EventType;
  venue             : Association to Venues;

  startDate         : Date;
  endDate           : Date;
  startTime         : Time;
  endTime           : Time;

  maxAttendees      : Integer;
  registeredCount   : Integer default 0;

  ticketPrice       : Amount;
  status            : EventStatus default 'Draft';

  organizerName     : Name;
  organizerEmail    : Email;
  tags              : String; // comma-separated
}

entity Speakers {
  key ID        : UUID;
  name          : Name;
  email         : Email;
  phone         : Phone;
  bio           : String;
  company       : String;
  designation   : String;
  expertise     : String;
  photoUrl      : URL;
  rating        : Rating;
  totalTalks    : Integer;
  isActive      : Boolean;
}

entity EventSpeakers {
  key event     : Association to Events;
  key speaker   : Association to Speakers;

  topic           : String;
  sessionTime     : Time;
  sessionDuration : Integer; // minutes
  roomNumber      : String;
}

entity Registrations {
  key ID            : UUID;

  event             : Association to Events;

  attendeeName      : Name;
  attendeeEmail     : Email;
  attendeePhone     : Phone;
  company           : String;

  ticketType        : TicketType;
  registrationDate  : Date;

  status            : RegistrationStatus default 'Confirmed';

  amountPaid        : Amount;
  paymentId         : String;
}

entity Feedback {
  key ID            : UUID;

  event             : Association to Events;

  attendeeEmail     : Email;

  overallRating     : Integer;
  contentRating     : Integer;
  venueRating       : Integer;
  speakerRating     : Integer;

  comment           : String;
  submittedAt       : DateTime;
}