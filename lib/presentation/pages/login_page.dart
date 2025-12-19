import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_map/presentation/blocs/login_bloc/login_bloc.dart';
import 'package:test_map/presentation/blocs/map_bloc/map_bloc.dart';

class LoginPage extends StatefulWidget {
  final MapBloc mapBloc;
  const LoginPage({super.key, required this.mapBloc});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late TextEditingController _email;
  late TextEditingController _password;

  void _init() {
    _email = TextEditingController(text: '');
    _password = TextEditingController(text: '');
  }

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        return CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            leading: CupertinoButton(
              child: Icon(CupertinoIcons.chevron_back),
              onPressed: () {
                Navigator.pop(context);
                widget.mapBloc.add(LoadPoints());
              },
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CupertinoTextField(
                    decoration: BoxDecoration(color: Colors.grey.shade300),
                    controller: _email,
                  ),
                  const SizedBox(height: 16),
                  CupertinoTextField(
                    decoration: BoxDecoration(color: Colors.grey.shade300),
                    controller: _password,
                  ),
                  const SizedBox(height: 16),
                  state.whenOrNull(
                        error: (message, error, stackTrace) => Text(
                          message,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ) ??
                      const SizedBox.shrink(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton(
                        onPressed: () {
                          context.read<LoginBloc>().add(
                            LoginEvent.signIn(_email.text, _password.text),
                          );
                        },
                        child: const Text('Login'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
