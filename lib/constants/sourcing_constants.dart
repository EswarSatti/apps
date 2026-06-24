import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../theme/app_theme.dart';

class SourcingNavItemConfig {
  final String id;
  final String label;
  final IconData icon;
  final Color activeColor;

  const SourcingNavItemConfig({
    required this.id,
    required this.label,
    required this.icon,
    required this.activeColor,
  });
}

class SourcingUIConstants {
  static const List<SourcingNavItemConfig> navItems = [
    SourcingNavItemConfig(
      id: 'dashboard',
      label: 'Dashboard',
      icon: LucideIcons.layoutDashboard,
      activeColor: AppTheme.sourcingDashboard,
    ),
    SourcingNavItemConfig(
      id: 'cpfirms',
      label: 'CP Firms',
      icon: LucideIcons.building2,
      activeColor: AppTheme.sourcingCpFirms,
    ),
    SourcingNavItemConfig(
      id: 'partners',
      label: 'Partners',
      icon: LucideIcons.users,
      activeColor: AppTheme.sourcingPartners,
    ),
    SourcingNavItemConfig(
      id: 'lead',
      label: 'Leads',
      icon: LucideIcons.userSquare,
      activeColor: AppTheme.sourcingLeads,
    ),
    SourcingNavItemConfig(
      id: 'onboarding',
      label: 'Onboard',
      icon: LucideIcons.clipboardList,
      activeColor: AppTheme.sourcingOnboard,
    ),
    SourcingNavItemConfig(
      id: 'meetings',
      label: 'Meetings',
      icon: LucideIcons.calendar,
      activeColor: AppTheme.sourcingMeetings,
    ),
    SourcingNavItemConfig(
      id: 'tracker',
      label: 'Tracker',
      icon: LucideIcons.mapPin,
      activeColor: AppTheme.sourcingTracker,
    ),
  ];

  static const List<Map<String, String>> cpFirms = [
    {
      'name': 'Skyline Realty Partners',
      'status': 'Active',
      'city': 'Pune',
      'visits': '142',
      'bookings': '26',
    },
    {
      'name': 'Empire Realty',
      'status': 'Active',
      'city': 'Mumbai',
      'visits': '123',
      'bookings': '22',
    },
    {
      'name': 'Prime Properties',
      'status': 'Paused',
      'city': 'Pune',
      'visits': '98',
      'bookings': '17',
    },
  ];

  static const List<Map<String, String>> partners = [
    {
      'name': 'Rajesh Kumar',
      'firm': 'Empire Realty',
      'bookings': '23',
      'revenue': '₹5.8Cr',
    },
    {
      'name': 'Priya Sharma',
      'firm': 'Prime Properties',
      'bookings': '19',
      'revenue': '₹4.8Cr',
    },
    {
      'name': 'Amit Patel',
      'firm': 'Skyline Partners',
      'bookings': '17',
      'revenue': '₹4.3Cr',
    },
  ];

  static const List<Map<String, String>> onboarding = [
    {
      'name': 'Sunrise Realty Partners',
      'stage': 'Pending KYC',
      'time': 'Today',
      'owner': 'Suresh Mehta',
    },
    {
      'name': 'Urban Axis Group',
      'stage': 'Agreement Review',
      'time': 'Yesterday',
      'owner': 'Neha Gupta',
    },
    {
      'name': 'Nova Infra Link',
      'stage': 'Approved',
      'time': '2 days ago',
      'owner': 'Rahul Verma',
    },
  ];

  static const List<Map<String, String>> meetings = [
    {
      'time': '11:00 AM',
      'name': 'Rajesh Kumar',
      'firm': 'Empire Realty',
      'agenda': 'Site Visit Planning',
      'status': 'Scheduled',
    },
    {
      'time': '01:30 PM',
      'name': 'Priya Sharma',
      'firm': 'Prime Properties',
      'agenda': 'Inventory Review',
      'status': 'Completed',
    },
    {
      'time': '04:15 PM',
      'name': 'Amit Patel',
      'firm': 'Skyline Partners',
      'agenda': 'Booking Closure',
      'status': 'Rescheduled',
    },
  ];

  static const List<Map<String, String>> trackerZones = [
    {'zone': 'Baner, Pune', 'active': '12 active partners', 'hot': 'High'},
    {'zone': 'Wakad, Pune', 'active': '9 active partners', 'hot': 'Medium'},
    {'zone': 'Kharadi, Pune', 'active': '14 active partners', 'hot': 'High'},
  ];
}
