import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:test_map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:test_map/presentation/dialogs/add_point_modal.dart';
import 'package:test_map/presentation/pages/login_wrapper_page.dart';
import 'package:test_map/presentation/widgets/filter_chips.dart';
import 'package:test_map/presentation/widgets/point_marker.dart';
import 'package:test_map/data/models/map_point.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController _mapController = MapController();
  LatLng? _selectedPosition;
  Marker? _selectionMarker;
  Marker? _userLocationMarker;
  StreamSubscription<Position>? _positionStream;
  bool _isTrackingUser = false;

  @override
  void initState() {
    super.initState();
    context.read<MapBloc>().add(const LoadPoints());
    _requestLocationPermission();
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }

  Future<void> _requestLocationPermission() async {
    final status = await Geolocator.checkPermission();
    if (status == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Useful Points'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CupertinoButton(
              minSize: 0,
              padding: EdgeInsets.zero,
              onPressed: () {
                final mapBloc = context.read<MapBloc>();
                Navigator.of(context).push(
                  CupertinoPageRoute(
                    builder: (context) => LoginWrapperPage(mapBloc: mapBloc),
                  ),
                );
              },
              child: Icon(CupertinoIcons.profile_circled),
            ),
            SizedBox(width: 16),
            BlocBuilder<MapBloc, MapState>(
              builder: (context, state) {
                final activeFilters = state.maybeWhen(
                  loaded: (_, filters, __) => filters,
                  orElse: () => <PointType>{},
                );

                if (activeFilters.isNotEmpty) {
                  return CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () =>
                        context.read<MapBloc>().add(const UpdateFilters({})),
                    child: const Icon(
                      CupertinoIcons.xmark_circle,
                      color: CupertinoColors.systemRed,
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
      child: BlocBuilder<MapBloc, MapState>(
        builder: (context, state) {
          return Stack(
            children: [
              _buildMap(state),
              Positioned(top: 120, left: 16, right: 16, child: FilterChips()),
              if (_selectedPosition != null)
                Positioned(
                  bottom: 100,
                  right: 16,
                  child: _buildAddPointButton(context),
                ),
              Positioned(
                bottom: 40,
                right: 16,
                child: _buildUserTrackingButton(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMap(MapState state) {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: const LatLng(40.7128, -74.0060), // New York
        initialZoom: 12,
        minZoom: 3.0,
        maxZoom: 18.0,
        onTap: _handleMapTap,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.test_map',
          maxNativeZoom: 18,
          minNativeZoom: 2,
          keepBuffer: 3,
          tileBuilder: (context, widget, tile) {
            return widget;
          },
        ),
        _buildMarkersLayer(state),
        if (_selectionMarker != null) MarkerLayer(markers: [_selectionMarker!]),
        if (_userLocationMarker != null)
          MarkerLayer(markers: [_userLocationMarker!]),
      ],
    );
  }

  void _handleMapTap(TapPosition tapPosition, LatLng point) {
    setState(() {
      _selectedPosition = point;
      _selectionMarker = Marker(
        point: point,
        width: 40,
        height: 40,
        child: Container(
          decoration: BoxDecoration(
            color: CupertinoColors.systemRed.withOpacity(0.8),
            shape: BoxShape.circle,
            border: Border.all(color: CupertinoColors.white, width: 3),
          ),
          child: const Icon(
            CupertinoIcons.placemark,
            color: CupertinoColors.white,
            size: 20,
          ),
        ),
      );
    });
  }

  MarkerLayer _buildMarkersLayer(MapState state) {
    final points = state.maybeWhen(
      loaded: (_, __, filteredPoints) => filteredPoints ?? [],
      orElse: () => <MapPoint>[],
    );

    return MarkerLayer(
      markers: points
          .map(
            (point) => createPointMarker(
              point: point,
              onTap: () => _showPointDetails(point),
            ),
          )
          .toList(),
    );
  }

  Widget _buildAddPointButton(BuildContext context) {
    return CupertinoButton(
      onPressed: () => _showAddPointDialog(context),
      padding: const EdgeInsets.all(12),
      color: CupertinoColors.systemBlue,
      borderRadius: BorderRadius.circular(30),
      child: const Icon(
        CupertinoIcons.add,
        color: CupertinoColors.white,
        size: 24,
      ),
    );
  }

  Widget _buildUserTrackingButton() {
    return CupertinoButton(
      onPressed: _toggleUserTracking,
      padding: const EdgeInsets.all(12),
      color: _isTrackingUser
          ? CupertinoColors.systemGreen
          : CupertinoColors.systemGrey,
      borderRadius: BorderRadius.circular(30),
      child: Icon(
        _isTrackingUser
            ? CupertinoIcons.location_solid
            : CupertinoIcons.location,
        color: CupertinoColors.white,
        size: 24,
      ),
    );
  }

  void _toggleUserTracking() async {
    if (_isTrackingUser) {
      _positionStream?.cancel();
      setState(() {
        _isTrackingUser = false;
        _userLocationMarker = null;
      });
    } else {
      await _startTrackingUser();
    }
  }

  Future<void> _startTrackingUser() async {
    final hasPermission = await _checkLocationPermission();
    if (!hasPermission) return;

    setState(() {
      _isTrackingUser = true;
    });

    _positionStream =
        Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.best,
            distanceFilter: 10,
          ),
        ).listen((position) {
          setState(() {
            _userLocationMarker = Marker(
              point: LatLng(position.latitude, position.longitude),
              width: 30,
              height: 30,
              child: Container(
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBlue.withOpacity(0.8),
                  shape: BoxShape.circle,
                  border: Border.all(color: CupertinoColors.white, width: 2),
                ),
                child: const Icon(
                  CupertinoIcons.person_fill,
                  color: CupertinoColors.white,
                  size: 16,
                ),
              ),
            );
          });

          if (_isTrackingUser) {
            _mapController.move(
              LatLng(position.latitude, position.longitude),
              _mapController.camera.zoom,
            );
          }
        });
  }

  Future<bool> _checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showPermissionAlert();
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showPermissionAlert();
      return false;
    }

    return true;
  }

  void _showPermissionAlert() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Location Access Required'),
        content: const Text(
          'Please enable location services in Settings to use this feature.',
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            child: const Text('Settings'),
            onPressed: () {
              Navigator.pop(context);
              Geolocator.openAppSettings();
            },
          ),
        ],
      ),
    );
  }

  void _showPointDetails(MapPoint point) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: Text(point.title ?? 'Point Details'),
        message: Text(
          'Type: ${_getTypeName(point.type)}\n'
          'Coordinates: ${point.lat.toStringAsFixed(6)}, ${point.lng.toStringAsFixed(6)}\n'
          '${point.description != null ? 'Description: ${point.description!}' : ''}',
        ),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              context.read<MapBloc>().add(DeletePoint(point));
              _showSuccessMessage('Point deleted');
            },
            isDestructiveAction: true,
            child: const Text('Delete Point'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ),
    );
  }

  void _showAddPointDialog(BuildContext context) {
    if (_selectedPosition == null) return;
    final mapBloc = context.read<MapBloc>();

    showCupertinoModalBottomSheet(
      context: context,
      builder: (modalContext) => Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        height: MediaQuery.of(context).size.height * 0.7,
        child: AddPointModal(
          mapBloc: mapBloc,
          selectedLat: _selectedPosition != null
              ? _selectedPosition!.latitude
              : 0,
          selectedLng: _selectedPosition != null
              ? _selectedPosition!.longitude
              : 0,
          onPointAdded: () {
            setState(() {
              _selectedPosition = null;
              _selectionMarker = null;
            });
          },
        ),
      ),
    );
  }

  void _showSuccessMessage(String message) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text(message),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  String _getTypeName(PointType type) {
    return {
      PointType.toilet: 'Toilet',
      PointType.wifi: 'Wi-Fi Spot',
      PointType.atm: 'ATM',
    }[type]!;
  }
}
