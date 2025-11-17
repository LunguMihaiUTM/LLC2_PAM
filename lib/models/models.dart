class User {
  final String name;
  final String location;
  final String profileImage;

  User({
    required this.name,
    required this.location,
    required this.profileImage,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      profileImage: json['profile_image'] ?? '',
    );
  }
}

class Action {
  final String title;
  final String image;

  Action({required this.title, required this.image});

  factory Action.fromJson(Map<String, dynamic> json) {
    return Action(
      title: json['title'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class Speciality {
  final int id;
  final String name;
  final String icon;

  Speciality({required this.id, required this.name, required this.icon});

  factory Speciality.fromJson(Map<String, dynamic> json) {
    return Speciality(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
    );
  }
}

class Specialist {
  final int id;
  final String name;
  final String speciality;
  final double rating;
  final bool available;
  final String image;

  Specialist({
    required this.id,
    required this.name,
    required this.speciality,
    required this.rating,
    required this.available,
    required this.image,
  });

  factory Specialist.fromJson(Map<String, dynamic> json) {
    return Specialist(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      speciality: json['speciality'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      available: json['available'] ?? false,
      image: json['image'] ?? '',
    );
  }
}

class MedicineFeed {
  final User user;
  final List<Action> actions;
  final List<Speciality> specialities;
  final List<Specialist> specialists;

  MedicineFeed({
    required this.user,
    required this.actions,
    required this.specialities,
    required this.specialists,
  });

  factory MedicineFeed.fromJson(Map<String, dynamic> json) {
    return MedicineFeed(
      user: User.fromJson(json['user'] ?? {}),
      actions: (json['actions'] as List?)
              ?.map((e) => Action.fromJson(e))
              .toList() ??
          [],
      specialities: (json['specialities'] as List?)
              ?.map((e) => Speciality.fromJson(e))
              .toList() ??
          [],
      specialists: (json['specialists'] as List?)
              ?.map((e) => Specialist.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Doctor {
  final int id;
  final String name;
  final String speciality;
  final String qualification;
  final String profileImage;
  final double rating;
  final int reviewsCount;
  final int yearsOfExperience;
  final int patientsTreated;
  final bool isFavorite;

  Doctor({
    required this.id,
    required this.name,
    required this.speciality,
    required this.qualification,
    required this.profileImage,
    required this.rating,
    required this.reviewsCount,
    required this.yearsOfExperience,
    required this.patientsTreated,
    required this.isFavorite,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      speciality: json['speciality'] ?? '',
      qualification: json['qualification'] ?? '',
      profileImage: json['profile_image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviewsCount: json['reviews_count'] ?? 0,
      yearsOfExperience: json['years_of_experience'] ?? 0,
      patientsTreated: json['patients_treated'] ?? 0,
      isFavorite: json['is_favorite'] ?? false,
    );
  }
}

class TimeSlot {
  final String day;
  final List<String> slots;

  TimeSlot({required this.day, required this.slots});

  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    return TimeSlot(
      day: json['day'] ?? '',
      slots: List<String>.from(json['slots'] ?? []),
    );
  }
}

class Hospital {
  final String name;
  final String location;
  final String waitTime;
  final List<Clinic> moreClinics;

  Hospital({
    required this.name,
    required this.location,
    required this.waitTime,
    required this.moreClinics,
  });

  factory Hospital.fromJson(Map<String, dynamic> json) {
    return Hospital(
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      waitTime: json['wait_time'] ?? '',
      moreClinics: (json['more_clinics'] as List?)
              ?.map((e) => Clinic.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Clinic {
  final String name;
  final String location;

  Clinic({required this.name, required this.location});

  factory Clinic.fromJson(Map<String, dynamic> json) {
    return Clinic(
      name: json['name'] ?? '',
      location: json['location'] ?? '',
    );
  }
}

class Appointment {
  final String type;
  final int fee;
  final String currency;
  final Hospital hospital;
  final List<TimeSlot> availableDays;

  Appointment({
    required this.type,
    required this.fee,
    required this.currency,
    required this.hospital,
    required this.availableDays,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      type: json['type'] ?? '',
      fee: json['fee'] ?? 0,
      currency: json['currency'] ?? '',
      hospital: Hospital.fromJson(json['hospital'] ?? {}),
      availableDays: (json['available_days'] as List?)
              ?.map((e) => TimeSlot.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Timing {
  final String day;
  final String time;

  Timing({required this.day, required this.time});

  factory Timing.fromJson(Map<String, dynamic> json) {
    return Timing(
      day: json['day'] ?? '',
      time: json['time'] ?? '',
    );
  }
}

class Location {
  final String area;
  final String hospital;
  final String fullAddress;

  Location({
    required this.area,
    required this.hospital,
    required this.fullAddress,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      area: json['area'] ?? '',
      hospital: json['hospital'] ?? '',
      fullAddress: json['full_address'] ?? '',
    );
  }
}

class DoctorDetails {
  final Doctor doctor;
  final Appointment appointment;
  final List<Timing> timing;
  final List<Location> locations;
  final List<String> tabs;

  DoctorDetails({
    required this.doctor,
    required this.appointment,
    required this.timing,
    required this.locations,
    required this.tabs,
  });

  factory DoctorDetails.fromJson(Map<String, dynamic> json) {
    return DoctorDetails(
      doctor: Doctor.fromJson(json['doctor'] ?? {}),
      appointment: Appointment.fromJson(json['appointment'] ?? {}),
      timing: (json['timing'] as List?)?.map((e) => Timing.fromJson(e)).toList() ??
          [],
      locations: (json['locations'] as List?)
              ?.map((e) => Location.fromJson(e))
              .toList() ??
          [],
      tabs: List<String>.from(json['tabs'] ?? []),
    );
  }
}
