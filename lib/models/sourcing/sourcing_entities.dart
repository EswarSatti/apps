enum CPFirmStatus { active, inactive }

enum MeetingStatus { scheduled, completed, inProgress, cancelled }

enum PartnerStatus { active, inactive, blocked, deactivated }

enum OnboardingStage { pendingKyc, agreementReview, approved }

class CPFirmModel {
  final String id;
  final String name;
  final String contact;
  final String phone;
  final String email;
  final String city;
  final String locality;
  final String address;
  final String state;
  final String pinCode;
  final CPFirmStatus status;
  final List<String> projects;
  final int activeBrokers;
  final int inactiveBrokers;
  final int siteVisits;
  final int bookings;
  final double visitRate;
  final double bookingRate;
  final String brokerage;
  final String createdBy;
  final String createdDate;

  const CPFirmModel({
    required this.id,
    required this.name,
    required this.contact,
    required this.phone,
    required this.email,
    required this.city,
    this.locality = '',
    required this.address,
    required this.state,
    required this.pinCode,
    required this.status,
    required this.projects,
    required this.activeBrokers,
    required this.inactiveBrokers,
    required this.siteVisits,
    required this.bookings,
    required this.visitRate,
    required this.bookingRate,
    required this.brokerage,
    required this.createdBy,
    required this.createdDate,
  });
}

class SourcingMeetingModel {
  final String id;
  final String meetingId;
  final String cpName;
  final String mobile;
  final String email;
  final String date;
  final String time;
  final String duration;
  final String location;
  final String fullAddress;
  final String pinCode;
  final List<String> reasons;
  final MeetingStatus status;
  final String scheduledBy;
  final String description;
  final String notes;

  const SourcingMeetingModel({
    required this.id,
    required this.meetingId,
    required this.cpName,
    required this.mobile,
    required this.email,
    required this.date,
    required this.time,
    required this.duration,
    required this.location,
    required this.fullAddress,
    required this.pinCode,
    required this.reasons,
    required this.status,
    required this.scheduledBy,
    required this.description,
    required this.notes,
  });
}

class ChannelPartnerModel {
  final String id;
  final String name;
  final String firm;
  final String city;
  final String locality;
  final String address;
  final String state;
  final String pinCode;
  final String country;
  final String phone;
  final String email;
  final String gender;
  final String dateOfBirth;
  final String aadhaarNo;
  final String panNo;
  final List<String> projects;
  final int siteVisits;
  final int bookings;
  final double visitRate;
  final double bookingRate;
  final String avgPeriod;
  final String revenue;
  final PartnerStatus status;
  final String partnerType;
  final String brokerType;
  final String assignedTo;
  final String brokerPlan;
  final String reraNo;
  final String gstNo;
  final bool mobileAccess;
  final String bankName;
  final String accountNumber;
  final String branch;
  final String ifscCode;
  final bool panUploaded;
  final bool aadhaarUploaded;
  final bool reraUploaded;
  final bool addressProofUploaded;
  final bool chequeUploaded;
  final String createdBy;
  final String createdDate;

  const ChannelPartnerModel({
    required this.id,
    required this.name,
    required this.firm,
    required this.city,
    this.locality = '',
    this.address = '',
    this.state = '',
    this.pinCode = '',
    this.country = 'India',
    required this.phone,
    required this.email,
    this.gender = 'Male',
    this.dateOfBirth = '',
    this.aadhaarNo = '',
    this.panNo = '',
    required this.projects,
    required this.siteVisits,
    required this.bookings,
    required this.visitRate,
    required this.bookingRate,
    required this.avgPeriod,
    required this.revenue,
    required this.status,
    required this.partnerType,
    this.brokerType = 'Individual',
    this.assignedTo = '',
    this.brokerPlan = '',
    this.reraNo = '',
    this.gstNo = '',
    this.mobileAccess = true,
    this.bankName = '',
    this.accountNumber = '',
    this.branch = '',
    this.ifscCode = '',
    this.panUploaded = false,
    this.aadhaarUploaded = false,
    this.reraUploaded = false,
    this.addressProofUploaded = false,
    this.chequeUploaded = false,
    required this.createdBy,
    required this.createdDate,
  });
}

class OnboardingRequestModel {
  final String id;
  final String firmName;
  final String owner;
  final String city;
  final OnboardingStage stage;
  final String requestedOn;
  final String contactPhone;
  final String contactEmail;
  final String rera;
  final String type;
  final bool isFreelancer;
  final String status;
  final String createdBy;
  final String createdOn;
  final String address;
  final String state;
  final String pinCode;
  final String gender;
  final String dob;
  final String aadhaar;
  final String pan;
  final String gstNo;
  final String contactPerson;
  final String website;
  final String bankName;
  final String accountNumber;
  final String ifscCode;
  final String branch;

  const OnboardingRequestModel({
    required this.id,
    required this.firmName,
    required this.owner,
    required this.city,
    required this.stage,
    required this.requestedOn,
    required this.contactPhone,
    required this.contactEmail,
    required this.rera,
    this.type = 'CP Firm',
    this.isFreelancer = false,
    this.status = 'Pending Review',
    this.createdBy = '',
    this.createdOn = '',
    this.address = '',
    this.state = '',
    this.pinCode = '',
    this.gender = '-',
    this.dob = '-',
    this.aadhaar = '-',
    this.pan = '-',
    this.gstNo = '-',
    this.contactPerson = '',
    this.website = '',
    this.bankName = '',
    this.accountNumber = '',
    this.ifscCode = '',
    this.branch = '',
  });
}
