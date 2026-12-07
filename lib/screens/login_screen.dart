import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../widgets/common.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phone = TextEditingController();
  final _otp = TextEditingController();
  bool _otpSent = false;
  String? _error;

  @override
  void dispose() {
    _phone.dispose();
    _otp.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isParent = s.role == Role.parent;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: s.t('back'),
          onPressed: () => s.setStage(Stage.role),
        ),
        actions: const [LangToggle(), SizedBox(width: 16)],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: StatusPill(
                    label: isParent ? s.t('roleParent') : s.t('roleFamily'),
                    color: scheme.primary,
                    icon: isParent
                        ? Icons.elderly_rounded
                        : Icons.family_restroom_rounded,
                  ),
                ),
                const SizedBox(height: 20),
                Text(s.t('login'),
                    textAlign: TextAlign.center,
                    style: text.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text(s.t('loginSub'), textAlign: TextAlign.center),
                const SizedBox(height: 28),
                TextField(
                  controller: _phone,
                  enabled: !_otpSent,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  style: const TextStyle(fontSize: 20, letterSpacing: 1.5),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: s.t('phone'),
                    prefixText: '+91  ',
                    prefixIcon: const Icon(Icons.phone_android_rounded),
                    errorText: _otpSent ? null : _error,
                  ),
                ),
                if (_otpSent) ...[
                  const SizedBox(height: 8),
                  TextField(
                    controller: _otp,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 28, letterSpacing: 16),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: s.t('enterOtp'),
                      helperText: s.t('demoOtp'),
                      errorText: _error,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    if (!_otpSent) {
                      if (_phone.text.length != 10) {
                        setState(() => _error = s.t('invalidPhone'));
                        return;
                      }
                      setState(() {
                        _otpSent = true;
                        _error = null;
                      });
                    } else {
                      if (_otp.text.length != 4) {
                        setState(() => _error = s.t('enterOtp'));
                        return;
                      }
                      s.login(_phone.text);
                    }
                  },
                  child: Text(_otpSent ? s.t('verify') : s.t('sendOtp')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
