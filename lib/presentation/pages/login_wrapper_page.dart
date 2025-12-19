import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_map/presentation/blocs/login_bloc/login_bloc.dart';
import 'package:test_map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:test_map/presentation/pages/login_page.dart';
import 'package:test_map/presentation/pages/profile_page.dart';

class LoginWrapperPage extends StatelessWidget {
  final MapBloc mapBloc;
  const LoginWrapperPage({super.key, required this.mapBloc});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        return state.maybeWhen(
          authed: () => ProfilePage(mapBloc: mapBloc),
          orElse: () => LoginPage(mapBloc: mapBloc),
        );
      },
    );
  }
}
