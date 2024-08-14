part of 'switch_table_cubit.dart';

class SwitchTableState extends Equatable {
  final SwitchTableStatus status;
  final GetZoneRes zones;
  final GetTabletResponse tablets;
  final int zoneSelectedIndex;
  const SwitchTableState(
      {required this.status,
      required this.zones,
      required this.tablets,
      required this.zoneSelectedIndex});

  @override
  List<Object> get props => [status, zones, tablets, zoneSelectedIndex];

  SwitchTableState copyWith({
    SwitchTableStatus? status,
    GetZoneRes? zones,
    GetTabletResponse? tablets,
    int? zoneSelectedIndex,
  }) {
    return SwitchTableState(
      zones: zones ?? this.zones,
      status: status ?? this.status,
      tablets: tablets ?? this.tablets,
      zoneSelectedIndex: zoneSelectedIndex ?? this.zoneSelectedIndex,
    );
  }
}

enum SwitchTableStatus { initial, loading, success, error}
