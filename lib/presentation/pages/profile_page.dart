import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_map/presentation/blocs/login_bloc/login_bloc.dart';
import 'package:test_map/presentation/blocs/map_bloc/map_bloc.dart';

class ProfilePage extends StatefulWidget {
  final MapBloc mapBloc;
  const ProfilePage({super.key, required this.mapBloc});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        leading: CupertinoButton(
          child: Icon(CupertinoIcons.chevron_back),
          onPressed: () {
            Navigator.pop(context);
            widget.mapBloc.add(LoadPoints());
          },
        ),
        trailing: FilledButton(
          child: const Text('Exit'),
          onPressed: () {
            context.read<LoginBloc>().add(const LoginEvent.signOut());
            widget.mapBloc.add(LoadPoints());
          },
        ),
      ),
      child: SafeArea(
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    'You have been authorized',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
