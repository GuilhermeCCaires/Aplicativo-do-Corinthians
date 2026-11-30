import 'package:flutter/material.dart';

import '../database/db_helper.dart';
import '../widgets/logo_timao.dart';
import 'admin_screen.dart';
import 'cadastro_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _senhaCtrl = TextEditingController();
  bool _modoAdmin = false;
  bool _ocultarSenha = true;
  bool _carregando = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _senhaCtrl.dispose();
    super.dispose();
  }

  Future<void> _entrar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _carregando = true);

    final usuario =
        await DbHelper.instance.login(_emailCtrl.text, _senhaCtrl.text);

    if (!mounted) return;
    setState(() => _carregando = false);

    if (usuario == null) {
      _erro('E-mail ou senha inválidos.');
      return;
    }
    if (_modoAdmin && !usuario.isAdmin) {
      _erro('Esta conta não é de administrador.');
      return;
    }
    if (!_modoAdmin && usuario.isAdmin) {
      _erro('Use a aba "Administrador" para entrar com esta conta.');
      return;
    }

    _senhaCtrl.clear();
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => usuario.isAdmin
          ? AdminScreen(admin: usuario)
          : HomeScreen(usuario: usuario),
    ));
  }

  void _erro(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red.shade700),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: LogoTimao()),
                  const SizedBox(height: 20),
                  const Text(
                    'CORINTHIANS',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4),
                  ),
                  const Text(
                    'Bem-vindo, Fiel!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 28),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                          value: false,
                          label: Text('Usuário'),
                          icon: Icon(Icons.person)),
                      ButtonSegment(
                          value: true,
                          label: Text('Administrador'),
                          icon: Icon(Icons.admin_panel_settings)),
                    ],
                    selected: {_modoAdmin},
                    onSelectionChanged: (s) =>
                        setState(() => _modoAdmin = s.first),
                    style: SegmentedButton.styleFrom(
                      selectedBackgroundColor: Colors.white,
                      selectedForegroundColor: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'E-mail',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    validator: (v) => (v == null || !v.contains('@'))
                        ? 'Informe um e-mail válido'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _senhaCtrl,
                    obscureText: _ocultarSenha,
                    decoration: InputDecoration(
                      labelText: 'Senha',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(_ocultarSenha
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () =>
                            setState(() => _ocultarSenha = !_ocultarSenha),
                      ),
                    ),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Informe a senha' : null,
                    onFieldSubmitted: (_) => _entrar(),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _carregando ? null : _entrar,
                    child: _carregando
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('ENTRAR'),
                  ),
                  const SizedBox(height: 12),
                  if (!_modoAdmin)
                    TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => const CadastroScreen()),
                      ),
                      child: const Text('Não tem conta? Cadastre-se',
                          style: TextStyle(color: Colors.white)),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
