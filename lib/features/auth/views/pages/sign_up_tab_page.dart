import 'package:flutter/material.dart';
import 'package:social_media_app/core/common/widgets/main_button_widget.dart';

class SignUpTabPage extends StatefulWidget {
  const SignUpTabPage({super.key});

  @override
  State<SignUpTabPage> createState() => _SignUpTabPageState();
}

class _SignUpTabPageState extends State<SignUpTabPage> {
  @override
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: colorScheme.surfaceDim,
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  hint: Text(
                    'Enter your email',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  return null;
                },
              ),
              SizedBox(height: size.height * 0.04),
              TextFormField(
                controller: _passwordController,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  hint: Text(
                    'Enter your password',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  suffixIcon: _isObscure
                      ? IconButton(
                          icon: Icon(
                            Icons.visibility_off,
                            color: colorScheme.shadow,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscure = !_isObscure;
                            });
                          },
                        )
                      : IconButton(
                          icon: Icon(
                            Icons.visibility,
                            color: colorScheme.primary,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscure = !_isObscure;
                            });
                          },
                        ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
                obscureText: _isObscure,
              ),
              SizedBox(height: size.height * 0.14),
              MainButtonWidget(
                title: "Join Now",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {}
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
