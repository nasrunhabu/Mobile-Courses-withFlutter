import 'package:material_ui/material_ui.dart';
import 'package:flutter_app/apps/themes/colors.dart';

class LoginPages extends StatefulWidget {
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPagesState();
}

class _LoginPagesState extends State<LoginPages> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/image.png",
            fit: BoxFit.cover,
            alignment: Alignment(0, .25),
          ),
          Container(color: kWhite.withValues(alpha: .18)),
          LayoutBuilder(
            builder: (context, constraints) => ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    // Header Text
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            "Travia.",
                            style: TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                              color: kWhite,
                              letterSpacing: 1.2,
                              shadows: [
                                Shadow(
                                  color: kBlack54,
                                  blurRadius: 14,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Form
                    Container(
                      margin: EdgeInsets.fromLTRB(16, 24, 16, 16),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: kWhite,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: 440),
                          child: Form(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  "Masuk",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 24,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Lanjutkan Perjalananmu",
                                  style: TextStyle(color: kBlack54),
                                ),
                                SizedBox(height: 24),
                                // Label Email
                                Text(
                                  "Email",
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                SizedBox(height: 8),
                                // Input Email
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: [AutofillHints.email],
                                  decoration: InputDecoration(
                                    hint: Text('nama@mail.com'),
                                    icon: Icon(Icons.mail_outline_outlined),
                                  ),
                                ),
                                SizedBox(height: 16),
                                // label Password
                                Text(
                                  "Password",
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                SizedBox(height: 8),
                                // Input Password
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  textInputAction: TextInputAction.done,
                                  autofillHints: [AutofillHints.password],
                                  decoration: InputDecoration(
                                    hint: Text("Masukkan kata sandi"),
                                    icon: Icon(Icons.lock_outline_rounded),
                                    suffixIcon: IconButton(
                                      tooltip: _obscurePassword
                                          ? 'Tampilkan kata sandi'
                                          : 'Sembunyikan kata sandi',
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 12),
                                // label lupa password
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () {},
                                    child: Text("Lupa kata sandi?"),
                                  ),
                                ),
                                SizedBox(height: 12),
                                // Button Masuk
                                SizedBox(
                                  height: 54,
                                  child: FilledButton(
                                    onPressed: () =>
                                        Navigator.pushNamed(context, '/home'),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: kPrimary,
                                      foregroundColor: kWhite,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Masuk",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 16),
                                // label daftar
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text("Belum punya akun?"),
                                    TextButton(
                                      onPressed: () {},
                                      child: Text("Daftar"),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
