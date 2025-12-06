import '../../domain/entities/all_entities.dart';

// ========== User Model ==========
class UserModel extends UserEntity {
  const UserModel({
    required super.name,
    required super.location,
    required super.profileImage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      profileImage: json['profile_image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'profile_image': profileImage,
    };
  }
}

// ========== Action Model ==========
class ActionModel extends ActionEntity {
  const ActionModel({
    required super.title,
    required super.image,
  });

  factory ActionModel.fromJson(Map<String, dynamic> json) {
    return ActionModel(
      title: json['title'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'image': image,
    };
  }
}

// ========== Speciality Model ==========
class SpecialityModel extends SpecialityEntity {
  const SpecialityModel({
    required super.id,
    required super.name,
    required super.icon,
  });

  factory SpecialityModel.fromJson(Map<String, dynamic> json) {
    return SpecialityModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
    };
  }
}

// ========== Specialist Model ==========
class SpecialistModel extends SpecialistEntity {
  const SpecialistModel({
    required super.id,
    required super.name,
    required super.speciality,
    required super.rating,
    required super.available,
    required super.image,
  });

  factory SpecialistModel.fromJson(Map<String, dynamic> json) {
    return SpecialistModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      speciality: json['speciality'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      available: json['available'] ?? false,
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'speciality': speciality,
      'rating': rating,
      'available': available,
      'image': image,
    };
  }
}

// ========== Medicine Feed Model ==========
class MedicineFeedModel extends MedicineFeedEntity {
  const MedicineFeedModel({
    required super.user,
    required super.actions,
    required super.specialities,
    required super.specialists,
  });

  factory MedicineFeedModel.fromJson(Map<String, dynamic> json) {
    return MedicineFeedModel(
      user: UserModel.fromJson(json['user'] ?? {}),
      actions: (json['actions'] as List?)
          ?.map((e) => ActionModel.fromJson(e))
          .toList() ??
          [],
      specialities: (json['specialities'] as List?)
          ?.map((e) => SpecialityModel.fromJson(e))
          .toList() ??
          [],
      specialists: (json['specialists'] as List?)
          ?.map((e) => SpecialistModel.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': (user as UserModel).toJson(),
      'actions': actions.map((e) => (e as ActionModel).toJson()).toList(),
      'specialities':
      specialities.map((e) => (e as SpecialityModel).toJson()).toList(),
      'specialists':
      specialists.map((e) => (e as SpecialistModel).toJson()).toList(),
    };
  }
}

// ========== Doctor Model ==========
class DoctorModel extends DoctorEntity {
  const DoctorModel({
    required super.id,
    required super.name,
    required super.speciality,
    required super.qualification,
    required super.profileImage,
    required super.rating,
    required super.reviewsCount,
    required super.yearsOfExperience,
    required super.patientsTreated,
    required super.isFavorite,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'speciality': speciality,
      'qualification': qualification,
      'profile_image': profileImage,
      'rating': rating,
      'reviews_count': reviewsCount,
      'years_of_experience': yearsOfExperience,
      'patients_treated': patientsTreated,
      'is_favorite': isFavorite,
    };
  }
}

// ========== Time Slot Model ==========
class TimeSlotModel extends TimeSlotEntity {
  const TimeSlotModel({
    required super.day,
    required super.slots,
  });

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) {
    return TimeSlotModel(
      day: json['day'] ?? '',
      slots: List<String>.from(json['slots'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'slots': slots,
    };
  }
}

// ========== Clinic Model ==========
class ClinicModel extends ClinicEntity {
  const ClinicModel({
    required super.name,
    required super.location,
  });

  factory ClinicModel.fromJson(Map<String, dynamic> json) {
    return ClinicModel(
      name: json['name'] ?? '',
      location: json['location'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
    };
  }
}

// ========== Hospital Model ==========
class HospitalModel extends HospitalEntity {
  const HospitalModel({
    required super.name,
    required super.location,
    required super.waitTime,
    required super.moreClinics,
  });

  factory HospitalModel.fromJson(Map<String, dynamic> json) {
    return HospitalModel(
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      waitTime: json['wait_time'] ?? '',
      moreClinics: (json['more_clinics'] as List?)
          ?.map((e) => ClinicModel.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'location': location,
      'wait_time': waitTime,
      'more_clinics':
      moreClinics.map((e) => (e as ClinicModel).toJson()).toList(),
    };
  }
}

// ========== Appointment Model ==========
class AppointmentModel extends AppointmentEntity {
  const AppointmentModel({
    required super.type,
    required super.fee,
    required super.currency,
    required super.hospital,
    required super.availableDays,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      type: json['type'] ?? '',
      fee: json['fee'] ?? 0,
      currency: json['currency'] ?? '',
      hospital: HospitalModel.fromJson(json['hospital'] ?? {}),
      availableDays: (json['available_days'] as List?)
          ?.map((e) => TimeSlotModel.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'fee': fee,
      'currency': currency,
      'hospital': (hospital as HospitalModel).toJson(),
      'available_days':
      availableDays.map((e) => (e as TimeSlotModel).toJson()).toList(),
    };
  }
}

// ========== Timing Model ==========
class TimingModel extends TimingEntity {
  const TimingModel({
    required super.day,
    required super.time,
  });

  factory TimingModel.fromJson(Map<String, dynamic> json) {
    return TimingModel(
      day: json['day'] ?? '',
      time: json['time'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'time': time,
    };
  }
}

// ========== Location Model ==========
class LocationModel extends LocationEntity {
  const LocationModel({
    required super.area,
    required super.hospital,
    required super.fullAddress,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      area: json['area'] ?? '',
      hospital: json['hospital'] ?? '',
      fullAddress: json['full_address'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'area': area,
      'hospital': hospital,
      'full_address': fullAddress,
    };
  }
}

// ========== Doctor Details Model ==========
class DoctorDetailsModel extends DoctorDetailsEntity {
  const DoctorDetailsModel({
    required super.doctor,
    required super.appointment,
    required super.timing,
    required super.locations,
    required super.tabs,
  });

  factory DoctorDetailsModel.fromJson(Map<String, dynamic> json) {
    return DoctorDetailsModel(
      doctor: DoctorModel.fromJson(json['doctor'] ?? {}),
      appointment: AppointmentModel.fromJson(json['appointment'] ?? {}),
      timing: (json['timing'] as List?)
          ?.map((e) => TimingModel.fromJson(e))
          .toList() ??
          [],
      locations: (json['locations'] as List?)
          ?.map((e) => LocationModel.fromJson(e))
          .toList() ??
          [],
      tabs: List<String>.from(json['tabs'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doctor': (doctor as DoctorModel).toJson(),
      'appointment': (appointment as AppointmentModel).toJson(),
      'timing': timing.map((e) => (e as TimingModel).toJson()).toList(),
      'locations': locations.map((e) => (e as LocationModel).toJson()).toList(),
      'tabs': tabs,
    };
  }
}