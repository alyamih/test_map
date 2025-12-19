import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_map/data/models/map_point.dart';
import 'package:test_map/presentation/blocs/map_bloc/map_bloc.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapBloc, MapState>(
      builder: (context, state) {
        final activeFilters = state.maybeWhen(
          loaded: (_, filters, __) => filters,
          orElse: () => <PointType>{},
        );

        return Container(
          decoration: BoxDecoration(
            color: CupertinoColors.systemBackground.withOpacity(0.9),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: CupertinoColors.systemGrey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.all(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: PointType.values.map((type) {
              final isSelected = activeFilters.contains(type);
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: CupertinoButton(
                  onPressed: () =>
                      context.read<MapBloc>().add(ToggleFilter(type)),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  color: isSelected
                      ? _getTypeColor(type)
                      : CupertinoColors.systemGrey5,
                  borderRadius: BorderRadius.circular(20),
                  child: Row(
                    children: [
                      Icon(
                        _getTypeIcon(type),
                        size: 16,
                        color: isSelected
                            ? CupertinoColors.white
                            : CupertinoColors.systemGrey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _getTypeName(type),
                        style: TextStyle(
                          fontSize: 14,
                          color: isSelected
                              ? CupertinoColors.white
                              : CupertinoColors.systemGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  String _getTypeName(PointType type) {
    return {
      PointType.toilet: 'Toilets',
      PointType.wifi: 'Wi-Fi',
      PointType.atm: 'ATMs',
    }[type]!;
  }

  IconData _getTypeIcon(PointType type) {
    return {
      PointType.toilet: CupertinoIcons.drop,
      PointType.wifi: CupertinoIcons.wifi,
      PointType.atm: CupertinoIcons.money_dollar,
    }[type]!;
  }

  Color _getTypeColor(PointType type) {
    return {
      PointType.toilet: CupertinoColors.systemBlue,
      PointType.wifi: CupertinoColors.systemGreen,
      PointType.atm: CupertinoColors.systemOrange,
    }[type]!;
  }
}
