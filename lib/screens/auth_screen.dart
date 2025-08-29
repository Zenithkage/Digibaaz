import 'package:flutter/material.dart';
import 'package:next_gen_marketplace/services/auth_service.dart';
import '../widgets/primary_button.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final AuthService _authService = AuthService();
  final _formKey = GlobalKey<FormState>();

  String _email = '';
  String _password = '';
  bool _isLogin = true;
  bool _isLoading = false;

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() => _isLoading = true);
      try {
        if (_isLogin) {
          await _authService.signInWithEmail(_email, _password);
        } else {
          await _authService.signUpWithEmail(_email, _password);
        }
      } catch (e) {
        // Show error snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.redAccent,
          ),
        );
      } finally {
         if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  _isLogin ? 'LOGIN' : 'SIGN UP',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 48.0),
                TextFormField(
                  key: const ValueKey('email'),
                  validator: (value) => value == null || !value.contains('@') ? 'Please enter a valid email.' : null,
                  onSaved: (value) => _email = value!,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email Address'),
                ),
                const SizedBox(height: 16.0),
                TextFormField(
                  key: const ValueKey('password'),
                  validator: (value) => value == null || value.length < 7 ? 'Password must be at least 7 characters long.' : null,
                  onSaved: (value) => _password = value!,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Password'),
                ),
                const SizedBox(height: 32.0),
                if (_isLoading)
                  const CircularProgressIndicator()
                else
                  PrimaryButton(
                    text: _isLogin ? 'Login' : 'Sign Up',
                    onPressed: _submit,
                  ),
                const SizedBox(height: 16.0),
                TextButton(
                  child: Text(
                    _isLogin ? 'Create new account' : 'I already have an account',
                    style: TextStyle(color: Theme.of(context).colorScheme.primary),
                  ),
                  onPressed: () {
                    setState(() {
                      _isLogin = !_isLogin;
                    });
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
