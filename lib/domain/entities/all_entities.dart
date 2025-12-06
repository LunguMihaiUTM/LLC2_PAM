import 'package:equatable/equatable.dart';

// ========== User Entity ==========
class UserEntity extends Equatable {
  final String name;
  final String location;
  final String profileImage;

  const UserEntity({
    required this.name,
    required this.location,
    required this.profileImage,
  });

  @override
  List<Object> get props => [name, location, profileImage];
}

// ========== Action Entity ==========
class ActionEntity extends Equatable {
  final String title;
  final String image;

  const ActionEntity({
    required this.title,
    required this.image,
  });

  @override
  List<Object> get props => [title, image];
}

// ========== Speciality Entity ==========
class SpecialityEntity extends Equatable {
  final int id;
  final String name;
  final String icon;

  const SpecialityEntity({
    required this.id,
    required this.name,
    required this.icon,
  });

  @override
  List<Object> get props => [id, name, icon];
}

// ========== Specialist Entity ==========
class SpecialistEntity extends Equatable {
  final int id;
  final String name;
  final String speciality;
  final double rating;
  final bool available;
  final String image;

  const SpecialistEntity({
    required this.id,
    required this.name,
    required this.speciality,
    required this.rating,
    required this.available,
    required this.image,
  });

  @override
  List<Object> get props => [id, name, speciality, rating, available, image];
}

// ========== Medicine Feed Entity ==========
class MedicineFeedEntity extends Equatable {
  final UserEntity user;
  final List<ActionEntity> actions;
  final List<SpecialityEntity> specialities;
  final List<SpecialistEntity> specialists;

  const MedicineFeedEntity({
    required this.user,
    required this.actions,
    required this.specialities,
    required this.specialists,
  });

  @override
  List<Object> get props => [user, actions, specialities, specialists];
}

// ========== Doctor Entity ==========
class DoctorEntity extends Equatable {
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

  const DoctorEntity({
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

  @override
  List<Object> get props => [
    id,
    name,
    speciality,
    qualification,
    profileImage,
    rating,
    reviewsCount,
    yearsOfExperience,
    patientsTreated,
    isFavorite,
  ];
}

// ========== Time Slot Entity ==========
class TimeSlotEntity extends Equatable {
  final String day;
  final List<String> slots;

  const TimeSlotEntity({
    required this.day,
    required this.slots,
  });

  @override
  List<Object> get props => [day, slots];
}

// ========== Clinic Entity ==========
class ClinicEntity extends Equatable {
  final String name;
  final String location;

  const ClinicEntity({
    required this.name,
    required this.location,
  });

  @override
  List<Object> get props => [name, location];
}

// ========== Hospital Entity ==========
class HospitalEntity extends Equatable {
  final String name;
  final String location;
  final String waitTime;
  final List<ClinicEntity> moreClinics;

  const HospitalEntity({
    required this.name,
    required this.location,
    required this.waitTime,
    required this.moreClinics,
  });

  @override
  List<Object> get props => [name, location, waitTime, moreClinics];
}

// ========== Appointment Entity ==========
class AppointmentEntity extends Equatable {
  final String type;
  final int fee;
  final String currency;
  final HospitalEntity hospital;
  final List<TimeSlotEntity> availableDays;

  const AppointmentEntity({
    required this.type,
    required this.fee,
    required this.currency,
    required this.hospital,
    required this.availableDays,
  });

  @override
  List<Object> get props => [type, fee, currency, hospital, availableDays];
}

// ========== Timing Entity ==========
class TimingEntity extends Equatable {
  final String day;
  final String time;

  const TimingEntity({
    required this.day,
    required this.time,
  });

  @override
  List<Object> get props => [day, time];
}

// ========== Location Entity ==========
class LocationEntity extends Equatable {
  final String area;
  final String hospital;
  final String fullAddress;

  const LocationEntity({
    required this.area,
    required this.hospital,
    required this.fullAddress,
  });

  @override
  List<Object> get props => [area, hospital, fullAddress];
}

// ========== Doctor Details Entity ==========
class DoctorDetailsEntity extends Equatable {
  final DoctorEntity doctor;
  final AppointmentEntity appointment;
  final List<TimingEntity> timing;
  final List<LocationEntity> locations;
  final List<String> tabs;

  const DoctorDetailsEntity({
    required this.doctor,
    required this.appointment,
    required this.timing,
    required this.locations,
    required this.tabs,
  });

  @override
  List<Object> get props => [doctor, appointment, timing, locations, tabs];
}