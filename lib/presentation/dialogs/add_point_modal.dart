import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_map/data/models/map_point.dart';
import 'package:test_map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:uuid/uuid.dart';

class AddPointModal extends StatefulWidget {
  final MapBloc mapBloc;
  final double selectedLat;
  final double selectedLng;
  final VoidCallback onPointAdded;

  const AddPointModal({
    super.key,
    required this.mapBloc,
    required this.selectedLat,
    required this.selectedLng,
    required this.onPointAdded,
  });

  @override
  State<AddPointModal> createState() => _AddPointModalState();
}

class _AddPointModalState extends State<AddPointModal> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  PointType _selectedType = PointType.toilet;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            Navigator.pop(context);
            widget.onPointAdded();
          },
          child: const Text('Cancel'),
        ),
        middle: const Text('Add New Point'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _savePoint,
          child: const Text('Save'),
        ),
      ),
      child: SafeArea(
        top: true,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGrey6,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selected Location:',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text('Lat: ${widget.selectedLat.toStringAsFixed(6)}'),
                  Text('Lng: ${widget.selectedLng.toStringAsFixed(6)}'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Point Type:',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                _buildTypeButton(PointType.toilet),
                const SizedBox(width: 8),
                _buildTypeButton(PointType.wifi),
                const SizedBox(width: 8),
                _buildTypeButton(PointType.atm),
              ],
            ),

            const SizedBox(height: 20),

            CupertinoTextField(
              controller: _titleController,
              placeholder: 'Title (optional)',
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: CupertinoColors.systemGrey4),
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            const SizedBox(height: 12),

            CupertinoTextField(
              controller: _descriptionController,
              placeholder: 'Description (optional)',
              maxLines: 3,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: CupertinoColors.systemGrey4),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeButton(PointType type) {
    final isSelected = _selectedType == type;
    return Expanded(
      child: CupertinoButton(
        onPressed: () => setState(() => _selectedType = type),
        padding: const EdgeInsets.symmetric(vertical: 12),
        color: isSelected ? _getTypeColor(type) : CupertinoColors.systemGrey5,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          children: [
            Icon(
              _getTypeIcon(type),
              color: isSelected
                  ? CupertinoColors.white
                  : CupertinoColors.systemGrey,
            ),
            const SizedBox(height: 4),
            Text(
              _getTypeName(type),
              style: TextStyle(
                color: isSelected
                    ? CupertinoColors.white
                    : CupertinoColors.systemGrey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getTypeName(PointType type) {
    return {
      PointType.toilet: 'Toilet',
      PointType.wifi: 'Wi-Fi',
      PointType.atm: 'ATM',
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

  void _savePoint() {
    final point = MapPoint(
      id: const Uuid().v4(),
      userId: FirebaseAuth.instance.currentUser?.uid,
      lat: widget.selectedLat,
      lng: widget.selectedLng,
      type: _selectedType,
      title: _titleController.text.isNotEmpty ? _titleController.text : null,
      description: _descriptionController.text.isNotEmpty
          ? _descriptionController.text
          : null,
    );

    widget.mapBloc.add(AddPoint(point));
    widget.onPointAdded();
    Navigator.pop(context);
    _showSuccessMessage();
  }

  void _showSuccessMessage() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Success'),
        content: Text(
          'Point "${_titleController.text.isNotEmpty ? _titleController.text : _getTypeName(_selectedType)}" added!',
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
