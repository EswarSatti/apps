import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class DashboardStat {
  final String label;
  final String sub;
  final String value;
  final String change;
  final IconData icon;
  final String tone;

  const DashboardStat({
    required this.label,
    required this.sub,
    required this.value,
    required this.change,
    required this.icon,
    required this.tone,
  });
}

class DashboardMeetingStatus {
  final String name;
  final int value;
  final Color color;

  const DashboardMeetingStatus({
    required this.name,
    required this.value,
    required this.color,
  });
}

class TeamPerformanceRecord {
  final String name;
  final int meetings;
  final int siteVisits;
  final int brokersAdded;
  final int cpsAdded;
  final int bookings;

  const TeamPerformanceRecord({
    required this.name,
    required this.meetings,
    required this.siteVisits,
    required this.brokersAdded,
    required this.cpsAdded,
    required this.bookings,
  });
}

class TodayVisitRecord {
  final String time;
  final String lead;
  final String owner;
  final String project;
  final String sub;
  final String cp;

  const TodayVisitRecord({
    required this.time,
    required this.lead,
    required this.owner,
    required this.project,
    required this.sub,
    required this.cp,
  });
}

class WalkinStageRecord {
  final String name;
  final int value;
  final Color color;

  const WalkinStageRecord({
    required this.name,
    required this.value,
    required this.color,
  });
}

class CpLeadStatusRecord {
  final String name;
  final int value;
  final Color color;

  const CpLeadStatusRecord({
    required this.name,
    required this.value,
    required this.color,
  });
}

class ActiveCpMetric {
  final String label;
  final String sub;
  final String value;
  final IconData icon;
  final String color;

  const ActiveCpMetric({
    required this.label,
    required this.sub,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class IncentiveTarget {
  final String label;
  final int current;
  final int total;
  final String unit;
  final int percent;
  final String payout;
  final String slab;
  final String color;

  const IncentiveTarget({
    required this.label,
    required this.current,
    required this.total,
    required this.unit,
    required this.percent,
    required this.payout,
    required this.slab,
    required this.color,
  });
}

class FilterUser {
  final String name;
  final String initials;
  final Color color;
  final bool you;

  const FilterUser({
    required this.name,
    required this.initials,
    required this.color,
    this.you = false,
  });
}

class SourcingDashboardData {
  static const List<String> projectsList = [
    "Vishwajeet Paradise",
    "Vishwajeet Empire",
    "Vishwajeet Heights",
    "GRK Crown",
    "Skyline Residency",
    "Pinnacle Towers",
    "Meridian Estate",
    "Azure Apartments",
    "Summit Villas",
  ];

  static const List<FilterUser> usersList = [
    FilterUser(
      name: "Palvinder Kaur Khalsa",
      initials: "PKK",
      color: Color(0xFF10B981),
      you: true,
    ),
    FilterUser(
      name: "Shekhar Gadekar",
      initials: "SG",
      color: Color(0xFF3B82F6),
    ),
    FilterUser(
      name: "Kirtika Arun Sawant",
      initials: "KAS",
      color: Color(0xFFF59E0B),
    ),
    FilterUser(name: "Kasturi Mala", initials: "KM", color: Color(0xFFEC4899)),
    FilterUser(
      name: "Harshala Kolhe",
      initials: "HK",
      color: Color(0xFF8B5CF6),
    ),
    FilterUser(
      name: "Manisha Bukane",
      initials: "MB",
      color: Color(0xFF06B6D4),
    ),
    FilterUser(name: "Sneha Koli", initials: "SK", color: Color(0xFFF43F5E)),
    FilterUser(name: "Aachal Patil", initials: "AP", color: Color(0xFF14B8A6)),
    FilterUser(name: "Divya Kumar", initials: "DK", color: Color(0xFFF97316)),
  ];

  static const List<DashboardStat> stats = [
    DashboardStat(
      label: "Total Walkins",
      sub: "CP-sourced walkins",
      value: "1,248",
      change: "+18.5%",
      icon: LucideIcons.target,
      tone: "rose",
    ),
    DashboardStat(
      label: "CP Firms",
      sub: "Onboarded firms",
      value: "45",
      change: "+12.3%",
      icon: LucideIcons.building2,
      tone: "violet",
    ),
    DashboardStat(
      label: "Channel Partners",
      sub: "Active partners",
      value: "124",
      change: "+8.7%",
      icon: LucideIcons.users,
      tone: "blue",
    ),
    DashboardStat(
      label: "Conversion Rate",
      sub: "Lead to booking",
      value: "24.5%",
      change: "+3.2%",
      icon: LucideIcons.trendingUp,
      tone: "pink",
    ),
  ];

  static const List<DashboardMeetingStatus> meetingStatuses = [
    DashboardMeetingStatus(
      name: "Cancelled",
      value: 57,
      color: Color(0xFFEF4444),
    ),
    DashboardMeetingStatus(
      name: "Completed",
      value: 198,
      color: Color(0xFF10B981),
    ),

    DashboardMeetingStatus(
      name: "Scheduled",
      value: 87,
      color: Color(0xFF3B82F6),
    ),

    /*DashboardMeetingStatus(
      name: "In Progress",
      value: 45,
      color: Color(0xFF8B5CF6),
    ),
      DashboardMeetingStatus(
      name: "Rescheduled",
      value: 32,
      color: Color(0xFFF59E0B),
    ), */
  ];

  static const List<TeamPerformanceRecord> teamPerformance = [
    TeamPerformanceRecord(
      name: "Anil Verma",
      meetings: 52,
      siteVisits: 68,
      brokersAdded: 8,
      cpsAdded: 3,
      bookings: 15,
    ),
    TeamPerformanceRecord(
      name: "Deepa Menon",
      meetings: 48,
      siteVisits: 62,
      brokersAdded: 7,
      cpsAdded: 4,
      bookings: 14,
    ),
    TeamPerformanceRecord(
      name: "Rohan Joshi",
      meetings: 45,
      siteVisits: 58,
      brokersAdded: 6,
      cpsAdded: 2,
      bookings: 12,
    ),
    TeamPerformanceRecord(
      name: "Sanjana Iyer",
      meetings: 42,
      siteVisits: 54,
      brokersAdded: 6,
      cpsAdded: 3,
      bookings: 11,
    ),
    TeamPerformanceRecord(
      name: "Karthik Nair",
      meetings: 38,
      siteVisits: 49,
      brokersAdded: 5,
      cpsAdded: 2,
      bookings: 10,
    ),
  ];

  static const List<TodayVisitRecord> todaysVisits = [
    TodayVisitRecord(
      time: "01:02 PM",
      lead: "Vihaan Malhotra",
      owner: "Arjun Kapoor",
      project: "Crystal Bay",
      sub: "Metro Estates",
      cp: "Parth Kapoor",
    ),
    TodayVisitRecord(
      time: "01:17 PM",
      lead: "Reyansh Kapoor",
      owner: "Yash Verma",
      project: "Skyline Residency",
      sub: "Prime Properties",
      cp: "Tara Verma",
    ),
    TodayVisitRecord(
      time: "01:23 PM",
      lead: "Pari Bose",
      owner: "Siya Malhotra",
      project: "Lakeview Towers",
      sub: "Citylight Brokers",
      cp: "Shaurya Malhotra",
    ),
    TodayVisitRecord(
      time: "01:29 PM",
      lead: "Reyansh Kapoor",
      owner: "Yash Verma",
      project: "Palm Meadows",
      sub: "Anchor Properties",
      cp: "Tara Verma",
    ),
    TodayVisitRecord(
      time: "01:50 PM",
      lead: "Vihaan Malhotra",
      owner: "Arjun Kapoor",
      project: "Greenfield Park",
      sub: "Realty Hub Pvt Ltd",
      cp: "Parth Kapoor",
    ),
    TodayVisitRecord(
      time: "01:56 PM",
      lead: "Nikhil Verma",
      owner: "Riya Bose",
      project: "Royal Orchid",
      sub: "Vertex Realty",
      cp: "Aarav Bose",
    ),
    TodayVisitRecord(
      time: "02:16 PM",
      lead: "Saanvi Verma",
      owner: "Pari Bose",
      project: "Aurora Heights",
      sub: "Vertex Realty",
      cp: "Karan Bose",
    ),
    TodayVisitRecord(
      time: "02:22 PM",
      lead: "Ishaan Malhotra",
      owner: "Reyansh Kapoor",
      project: "Greenfield Park",
      sub: "Metro Estates",
      cp: "Diya Kapoor",
    ),
    TodayVisitRecord(
      time: "02:28 PM",
      lead: "Saanvi Verma",
      owner: "Pari Bose",
      project: "Royal Orchid",
      sub: "Skyline Brokers",
      cp: "Karan Bose",
    ),
    TodayVisitRecord(
      time: "02:49 PM",
      lead: "Kabir Kapoor",
      owner: "Nikhil Verma",
      project: "Skyline Residency",
      sub: "Anchor Properties",
      cp: "Anika Verma",
    ),
    TodayVisitRecord(
      time: "02:55 PM",
      lead: "Navya Bose",
      owner: "Vihaan Malhotra",
      project: "Lakeview Towers",
      sub: "Elite Realty Co",
      cp: "Atharv Malhotra",
    ),
  ];

  static const List<WalkinStageRecord> walkinStages = [
    WalkinStageRecord(name: "Fresh", value: 184, color: Color(0xFF3B82F6)),
    WalkinStageRecord(name: "Hot", value: 96, color: Color(0xFFEF4444)),
    WalkinStageRecord(name: "Warm", value: 132, color: Color(0xFFF59E0B)),
    WalkinStageRecord(name: "Cold", value: 78, color: Color(0xFF06B6D4)),
    WalkinStageRecord(name: "Dead", value: 41, color: Color(0xFF6B7280)),
    WalkinStageRecord(name: "Invalid", value: 22, color: Color(0xFF94A3B8)),
    WalkinStageRecord(name: "Prospect", value: 64, color: Color(0xFF8B5CF6)),
    WalkinStageRecord(name: "Opportunity", value: 47, color: Color(0xFFF97316)),
    WalkinStageRecord(name: "No Show", value: 19, color: Color(0xFFFB923C)),
    WalkinStageRecord(name: "Booked", value: 31, color: Color(0xFF10B981)),
    WalkinStageRecord(name: "Hold", value: 12, color: Color(0xFFA78BFA)),
  ];

  static const List<CpLeadStatusRecord> cpLeadStatus = [
    CpLeadStatusRecord(name: "Proposed", value: 42, color: Color(0xFF10B981)),
    CpLeadStatusRecord(name: "Call Back", value: 28, color: Color(0xFF3B82F6)),
    CpLeadStatusRecord(name: "Follow Up", value: 35, color: Color(0xFF8B5CF6)),
    CpLeadStatusRecord(
      name: "Site Visit Cancelled",
      value: 11,
      color: Color(0xFFF59E0B),
    ),
    CpLeadStatusRecord(
      name: "Site Revisit Cancel",
      value: 7,
      color: Color(0xFFEF4444),
    ),
    CpLeadStatusRecord(name: "Busy", value: 18, color: Color(0xFF14B8A6)),
    CpLeadStatusRecord(
      name: "Switched Off",
      value: 9,
      color: Color(0xFF6366F1),
    ),
    CpLeadStatusRecord(
      name: "Not Reachable",
      value: 14,
      color: Color(0xFFEC4899),
    ),
    CpLeadStatusRecord(
      name: "Not Responding",
      value: 12,
      color: Color(0xFFF97316),
    ),
    CpLeadStatusRecord(
      name: "Site Visit Postponed",
      value: 16,
      color: Color(0xFF06B6D4),
    ),
    CpLeadStatusRecord(
      name: "Location Mismatch",
      value: 5,
      color: Color(0xFF84CC16),
    ),
    CpLeadStatusRecord(
      name: "Budget Mismatch",
      value: 9,
      color: Color(0xFFA855F7),
    ),
    CpLeadStatusRecord(
      name: "Inventory Choice",
      value: 6,
      color: Color(0xFFEAB308),
    ),
    CpLeadStatusRecord(
      name: "Site Experience",
      value: 8,
      color: Color(0xFF0EA5E9),
    ),
  ];

  static const List<ActiveCpMetric> activeCpMetrics = [
    ActiveCpMetric(
      label: "Walkins",
      sub: "Total walkins received from active CPs",
      value: "670",
      icon: LucideIcons.target,
      color: "emerald",
    ),
    ActiveCpMetric(
      label: "Booked",
      sub: "Leads successfully booked from CP walkins",
      value: "85",
      icon: LucideIcons.checkCircle,
      color: "blue",
    ),
    ActiveCpMetric(
      label: "Conversion Ratio",
      sub: "Booked / Walkins",
      value: "12.7%",
      icon: LucideIcons.percent,
      color: "violet",
    ),
    ActiveCpMetric(
      label: "Active CP Firms",
      sub: "Firms that delivered walkins · ~56 leads/firm",
      value: "12",
      icon: LucideIcons.building2,
      color: "indigo",
    ),
    ActiveCpMetric(
      label: "Active Channel Partners",
      sub: "Individual CPs sourcing walkins · ~18 leads/CP",
      value: "38",
      icon: LucideIcons.userCheck,
      color: "orange",
    ),
  ];

  /// Bottom strip values for Walk in Leads by Stages section.
  static const Map<String, int> walkinBottomKpis = {
    'Pre-Sales Pool': 553,
    'Sales Pipeline': 173,
    'Booked': 31,
    'Dead/Invalid': 63,
  };

  static const Map<String, Color> walkinBottomKpiColors = {
    'Pre-Sales Pool': Color(0xFF2563EB),
    'Sales Pipeline': Color(0xFF7C3AED),
    'Booked': Color(0xFF10B981),
    'Dead/Invalid': Color(0xFFEF4444),
  };

  static const List<IncentiveTarget> incentiveTargets = [
    IncentiveTarget(
      label: "Channel Partners Onboarded",
      current: 18,
      total: 25,
      unit: "CPs",
      percent: 72,
      payout: "₹6,500",
      slab: "50–75% · 75%",
      color: "amber",
    ),
    IncentiveTarget(
      label: "CP Firms Onboarded",
      current: 9,
      total: 8,
      unit: "firms",
      percent: 113,
      payout: "₹22,000",
      slab: "100%+ · 150%",
      color: "emerald",
    ),
    IncentiveTarget(
      label: "CP Site Visits",
      current: 96,
      total: 120,
      unit: "visits",
      percent: 80,
      payout: "₹15,000",
      slab: "75–100% · 100%",
      color: "blue",
    ),
    IncentiveTarget(
      label: "CP Meetings Conducted",
      current: 84,
      total: 80,
      unit: "meetings",
      percent: 105,
      payout: "₹17,500",
      slab: "100%+ · 150%",
      color: "emerald",
    ),
    IncentiveTarget(
      label: "CP-sourced Leads",
      current: 142,
      total: 200,
      unit: "leads",
      percent: 71,
      payout: "₹5,000",
      slab: "50–75% · 75%",
      color: "amber",
    ),
  ];
}
