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

class SourcingLeadDuplicate {
  final String id;
  final String name;
  final String contact;
  final String matchedBy;
  final String stage;

  const SourcingLeadDuplicate({
    required this.id,
    required this.name,
    required this.contact,
    required this.matchedBy,
    required this.stage,
  });
}

class SourcingLeadActivity {
  final String type;
  final String title;
  final String desc;
  final String by;
  final String date;
  final String time;
  final String color;
  final String? due;

  const SourcingLeadActivity({
    required this.type,
    required this.title,
    required this.desc,
    required this.by,
    required this.date,
    required this.time,
    required this.color,
    this.due,
  });
}

class SourcingLeadTask {
  final String id;
  final String type;
  final String title;
  final String desc;
  final String status;
  final String dueDate;
  final String dueTime;
  final String reminderDate;
  final String reminderTime;
  final String assignee;
  final String category;

  const SourcingLeadTask({
    required this.id,
    required this.type,
    required this.title,
    required this.desc,
    required this.status,
    required this.dueDate,
    required this.dueTime,
    required this.reminderDate,
    required this.reminderTime,
    required this.assignee,
    required this.category,
  });
}

class SourcingLeadNote {
  final String id;
  final String title;
  final String text;
  final String by;
  final String date;
  final String time;
  final String priority;

  const SourcingLeadNote({
    required this.id,
    required this.title,
    required this.text,
    required this.by,
    required this.date,
    required this.time,
    required this.priority,
  });
}

class SourcingLeadDoc {
  final String id;
  final String name;
  final String type;
  final String category;
  final String description;
  final String size;
  final String uploadedBy;
  final String date;

  const SourcingLeadDoc({
    required this.id,
    required this.name,
    required this.type,
    required this.category,
    required this.description,
    required this.size,
    required this.uploadedBy,
    required this.date,
  });
}

class SourcingLeadModel {
  final String id;
  final String firstName;
  final String middleName;
  final String lastName;
  final String phone;
  final String altPhone;
  final String email;
  final String altEmail;
  final String stage;
  final String status;
  final String leadStatus;
  final String maritalStatus;
  final String dob;
  final String nationality;
  final String gender;
  final String project;
  final String source;
  final String subSource;
  final String budget;
  final String projectType;
  final String reasonForBuying;
  final String unitType;
  final String unitArea;
  final String preferredLocation;
  final String purchaseTimeframe;
  final String expectedPossession;
  final String residentialAddress;
  final String permanentAddress;
  final String pinCode;
  final String country;
  final String state;
  final String city;
  final String profession;
  final String industry;
  final String income;
  final String organization;
  final String designation;
  final String companyWebsite;
  final String companyAddress;
  final String panNumber;
  final String aadhaarNumber;
  final String leadOwner;
  final String createdBy;
  final String createdOn;
  final String modifiedBy;
  final String modifiedOn;
  final String lastActivity;
  final List<SourcingLeadDuplicate> duplicates;
  final List<SourcingLeadActivity> activities;
  final List<SourcingLeadTask> tasks;
  final List<SourcingLeadNote> notes;
  final List<SourcingLeadDoc> documents;

  const SourcingLeadModel({
    required this.id,
    required this.firstName,
    this.middleName = '',
    required this.lastName,
    required this.phone,
    this.altPhone = '',
    required this.email,
    this.altEmail = '',
    required this.stage,
    required this.status,
    required this.leadStatus,
    this.maritalStatus = '',
    this.dob = '',
    this.nationality = '',
    this.gender = '',
    required this.project,
    required this.source,
    required this.subSource,
    this.budget = '',
    this.projectType = '',
    this.reasonForBuying = '',
    this.unitType = '',
    this.unitArea = '',
    this.preferredLocation = '',
    this.purchaseTimeframe = '',
    this.expectedPossession = '',
    this.residentialAddress = '',
    this.permanentAddress = '',
    this.pinCode = '',
    this.country = 'India',
    this.state = '',
    this.city = '',
    this.profession = '',
    this.industry = '',
    this.income = '',
    this.organization = '',
    this.designation = '',
    this.companyWebsite = '',
    this.companyAddress = '',
    this.panNumber = '',
    this.aadhaarNumber = '',
    required this.leadOwner,
    required this.createdBy,
    required this.createdOn,
    required this.modifiedBy,
    required this.modifiedOn,
    required this.lastActivity,
    this.duplicates = const [],
    this.activities = const [],
    this.tasks = const [],
    this.notes = const [],
    this.documents = const [],
  });
}
