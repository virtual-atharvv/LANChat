import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';
import 'package:permission_handler/permission_handler.dart';

/// < 20-second onboarding: display name + avatar color + LAN permissions.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _nameController = TextEditingController();
  int _selectedColor = 0xFF00D2A0;
  bool _submitting = false;

  static const List<int> _palette = [
    0xFF00D2A0,
    0xFF3B82F6,
    0xFFA855F7,
    0xFFF59E0B,
    0xFFEF4444,
    0xFFEC4899,
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameController.text.trim();
    if (name.isEmpty || _submitting) return;
    setState(() => _submitting = true);

    await [
      Permission.nearbyWifiDevices,
      Permission.locationWhenInUse,
      Permission.notification,
    ].request();

    await ref.read(bootstrapProvider.notifier).completeOnboarding(
          displayName: name,
          avatarColor: _selectedColor,
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(Icons.wifi_tethering_rounded,
                  size: 64, color: Color(_selectedColor)),
              const SizedBox(height: 16),
              Text(
                'Welcome to LANChat',
                style: theme.textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Zero internet. Zero servers. End-to-end encrypted over local Wi-Fi.',
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _nameController,
                maxLength: 32,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                decoration: const InputDecoration(
                  labelText: 'Display Name',
                  hintText: 'e.g. Elliot',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 16),
              Text('Avatar Color', style: theme.textTheme.labelLarge),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: _palette.map((c) {
                  final selected = c == _selectedColor;
                  return Semantics(
                    button: true,
                    selected: selected,
                    label: 'Select avatar color',
                    child: InkWell(
                      onTap: () => setState(() => _selectedColor = c),
                      customBorder: const CircleBorder(),
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(c),
                        child: selected
                            ? const Icon(Icons.check, color: Colors.black)
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: _submitting ? null : _submit,
                icon: _submitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.rocket_launch_rounded),
                label: const Text('Start Mesh'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
