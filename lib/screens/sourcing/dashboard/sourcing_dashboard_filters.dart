import '../../../constants/sourcing_dashboard_data.dart';

/// Holds active dashboard filters and exposes filtered / scaled data views.
/// Chart sections use proportional scaling until real API filtering is wired.
class SourcingDashboardFilterContext {
  final List<String> selectedProjects;
  final List<String> selectedUsers;
  final String selectedPeriod;
  final String visitSearchQuery;

  const SourcingDashboardFilterContext({
    required this.selectedProjects,
    required this.selectedUsers,
    required this.selectedPeriod,
    this.visitSearchQuery = '',
  });

  bool get hasProjectFilter =>
      selectedProjects.length != SourcingDashboardData.projectsList.length;

  bool get hasUserFilter =>
      selectedUsers.length != SourcingDashboardData.usersList.length;

  bool get hasPeriodFilter => selectedPeriod != 'All Time';

  int get activeFiltersCount {
    var count = 0;
    if (hasProjectFilter) count++;
    if (hasUserFilter) count++;
    if (hasPeriodFilter) count++;
    return count;
  }

  bool get hasDataFilters =>
      hasProjectFilter || hasUserFilter || hasPeriodFilter;

  /// Mock scale factor for chart KPIs when filters are active.
  double get dataScaleFactor {
    var factor = 1.0;
    if (hasProjectFilter) {
      factor *=
          selectedProjects.length / SourcingDashboardData.projectsList.length;
    }
    if (hasUserFilter) {
      factor *= selectedUsers.length / SourcingDashboardData.usersList.length;
    }
    if (hasPeriodFilter) {
      factor *= 0.8;
    }
    return factor.clamp(0.12, 1.0);
  }

  int scaleValue(int value) {
    if (!hasDataFilters) return value;
    return (value * dataScaleFactor).round().clamp(0, value);
  }

  List<TodayVisitRecord> get filteredVisits {
    final q = visitSearchQuery.trim().toLowerCase();
    return SourcingDashboardData.todaysVisits.where((v) {
      if (q.isNotEmpty) {
        final matchesSearch =
            v.lead.toLowerCase().contains(q) ||
            v.owner.toLowerCase().contains(q) ||
            v.project.toLowerCase().contains(q) ||
            v.cp.toLowerCase().contains(q) ||
            v.sub.toLowerCase().contains(q);
        if (!matchesSearch) return false;
      }
      if (hasProjectFilter && !selectedProjects.contains(v.project)) {
        return false;
      }
      if (hasUserFilter && !selectedUsers.contains(v.owner)) {
        return false;
      }
      return true;
    }).toList();
  }

  List<DashboardMeetingStatus> get meetingStatuses {
    if (!hasDataFilters) return SourcingDashboardData.meetingStatuses;
    return SourcingDashboardData.meetingStatuses
        .map(
          (s) => DashboardMeetingStatus(
            name: s.name,
            value: scaleValue(s.value),
            color: s.color,
          ),
        )
        .toList();
  }

  List<WalkinStageRecord> get walkinStages {
    if (!hasDataFilters) return SourcingDashboardData.walkinStages;
    return SourcingDashboardData.walkinStages
        .map(
          (s) => WalkinStageRecord(
            name: s.name,
            value: scaleValue(s.value),
            color: s.color,
          ),
        )
        .toList();
  }

  List<CpLeadStatusRecord> get cpLeadStatus {
    if (!hasDataFilters) return SourcingDashboardData.cpLeadStatus;
    return SourcingDashboardData.cpLeadStatus
        .map(
          (s) => CpLeadStatusRecord(
            name: s.name,
            value: scaleValue(s.value),
            color: s.color,
          ),
        )
        .toList();
  }

  List<TeamPerformanceRecord> get teamPerformance {
    if (!hasDataFilters) return SourcingDashboardData.teamPerformance;
    return SourcingDashboardData.teamPerformance
        .map(
          (r) => TeamPerformanceRecord(
            name: r.name,
            meetings: scaleValue(r.meetings),
            siteVisits: scaleValue(r.siteVisits),
            brokersAdded: scaleValue(r.brokersAdded),
            cpsAdded: scaleValue(r.cpsAdded),
            bookings: scaleValue(r.bookings),
          ),
        )
        .toList();
  }

  Map<String, int> get walkinBottomKpis {
    final base = SourcingDashboardData.walkinBottomKpis;
    if (!hasDataFilters) return base;
    return base.map((k, v) => MapEntry(k, scaleValue(v)));
  }
}
