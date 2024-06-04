part of 'switch_table_cubit.dart';

class SwitchTableState extends Equatable {
  final GetZoneRes zones;
  final GetTabletResponse tablets;
  final int zoneSelectedIndex;
  const SwitchTableState(
      {required this.zones,
      required this.tablets,
      required this.zoneSelectedIndex});

  @override
  List<Object> get props => [zones, tablets, zoneSelectedIndex];

  SwitchTableState copyWith({
    GetZoneRes? zones,
    GetTabletResponse? tablets,
    int? zoneSelectedIndex,
  }) {
    return SwitchTableState(
      zones: zones ?? this.zones,
      tablets: tablets ?? this.tablets,
      zoneSelectedIndex: zoneSelectedIndex ?? this.zoneSelectedIndex,
    );
  }
}
