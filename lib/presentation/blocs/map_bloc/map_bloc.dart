import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:test_map/data/datasources/firebase_storage.dart';
import 'package:test_map/data/models/map_point.dart';
import 'package:test_map/data/repositories/map_repository.dart';

part 'map_event.dart';
part 'map_state.dart';
part 'map_bloc.freezed.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final MapRepository _repository;
  final FirebaseStorage _storage;

  MapBloc(this._repository, this._storage) : super(const MapState.initial()) {
    on<LoadPoints>(_onLoadPoints);
    on<AddPoint>(_onAddPoint);
    on<DeletePoint>(_onDeletePoint);
    on<UpdateFilters>(_onUpdateFilters);
    on<ToggleFilter>(_onToggleFilter);
  }

  Future<void> _onLoadPoints(LoadPoints event, Emitter<MapState> emit) async {
    emit(const MapState.loading());
    try {
      final points;
      if (FirebaseAuth.instance.currentUser?.uid != null) {
        points = await _storage.getPoints();
      } else {
        points = await _repository.getPoints();
      }
      emit(
        MapState.loaded(
          points: points,
          activeFilters: {},
          filteredPoints: points,
        ),
      );
    } catch (e) {
      emit(MapState.error('Failed to load points: $e'));
    }
  }

  Future<void> _onAddPoint(AddPoint event, Emitter<MapState> emit) async {
    try {
      final points;
      if (event.point.userId != null) {
        await _storage.addPoint(event.point);
        points = await _storage.getPoints();
      } else {
        await _repository.addPoint(event.point);
        points = await _repository.getPoints();
      }

      state.maybeWhen(
        loaded: (oldPoints, filters, _) {
          final filtered = filters.isEmpty
              ? points
              : points.where((p) => filters.contains(p.type)).toList();
          emit(
            MapState.loaded(
              points: points,
              activeFilters: filters,
              filteredPoints: filtered,
            ),
          );
        },
        orElse: () => emit(
          MapState.loaded(
            points: points,
            activeFilters: {},
            filteredPoints: points,
          ),
        ),
      );
    } catch (e) {
      emit(MapState.error('Failed to add point: $e'));
    }
  }

  Future<void> _onUpdateFilters(
    UpdateFilters event,
    Emitter<MapState> emit,
  ) async {
    state.maybeWhen(
      loaded: (points, _, __) {
        final filtered = event.filters.isEmpty
            ? points
            : points.where((p) => event.filters.contains(p.type)).toList();
        emit(
          MapState.loaded(
            points: points,
            activeFilters: event.filters,
            filteredPoints: filtered,
          ),
        );
      },
      orElse: () => null,
    );
  }

  void _onToggleFilter(ToggleFilter event, Emitter<MapState> emit) {
    state.maybeWhen(
      loaded: (points, filters, _) {
        final newFilters = Set<PointType>.from(filters);
        if (newFilters.contains(event.type)) {
          newFilters.remove(event.type);
        } else {
          newFilters.add(event.type);
        }

        final filtered = newFilters.isEmpty
            ? points
            : points.where((p) => newFilters.contains(p.type)).toList();

        emit(
          MapState.loaded(
            points: points,
            activeFilters: newFilters,
            filteredPoints: filtered,
          ),
        );
      },
      orElse: () => null,
    );
  }

  Future<void> _onDeletePoint(DeletePoint event, Emitter<MapState> emit) async {
    try {
      final points;
      if (event.point.userId != null) {
        await _storage.deletePoint(event.point.id);
        points = await _storage.getPoints();
      } else {
        await _repository.deletePoint(event.point.id);
        points = await _repository.getPoints();
      }

      state.maybeWhen(
        loaded: (_, filters, __) {
          final filtered = filters.isEmpty
              ? points
              : points.where((p) => filters.contains(p.type)).toList();
          emit(
            MapState.loaded(
              points: points,
              activeFilters: filters,
              filteredPoints: filtered,
            ),
          );
        },
        orElse: () => emit(
          MapState.loaded(
            points: points,
            activeFilters: {},
            filteredPoints: points,
          ),
        ),
      );
    } catch (e) {
      emit(MapState.error('Failed to delete point: $e'));
    }
  }
}
