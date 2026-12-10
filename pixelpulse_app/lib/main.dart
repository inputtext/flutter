import 'dart:async';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const device = MethodChannel('pixelpulse/device');

void main() => runApp(const PixelPulse());

class PixelPulse extends StatelessWidget {
  const PixelPulse({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'PixelPulse',
    debugShowCheckedModeBanner: false,
    themeMode: ThemeMode.system,
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF536B59)),
    darkTheme: ThemeData(useMaterial3: true, brightness: Brightness.dark,
      colorSchemeSeed: const Color(0xFF536B59)),
    home: const WelcomeFlow(),
  );
}

class CapsulePreview extends StatefulWidget {
  const CapsulePreview({super.key});
  @override
  State<CapsulePreview> createState() => _CapsulePreviewState();
}

class _CapsulePreviewState extends State<CapsulePreview> {
  Timer? refreshTimer;
  int battery = -1;
  bool plugged = false, overlayAllowed = false, overlayRunning = false;
  @override
  void initState() {
    super.initState();
    refresh();
    refreshTimer = Timer.periodic(const Duration(seconds: 2), (_) => refresh());
  }
  @override
  void dispose() { refreshTimer?.cancel(); super.dispose(); }
  Future<void> refresh() async {
    try {
      final b = await device.invokeMapMethod<String, dynamic>('battery');
      final allowed = await device.invokeMethod<bool>('permission') ?? false;
      final running = await device.invokeMethod<bool>('overlayRunning') ?? false;
      if (mounted) setState(() { battery = b?['level'] as int? ?? -1; plugged = b?['charging'] == true; overlayAllowed = allowed; overlayRunning = running; });
    } on PlatformException { } on MissingPluginException { }
  }
  Future<void> action(String method) async {
    try { await device.invokeMethod<void>(method); await refresh(); }
    catch (e) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Device action unavailable: $e'))); }
  }
  bool expanded = false;
  bool enabled = true;
  bool motion = true;
  int event = 0;
  double width = 124;
  double height = 36;
  final labels = const ['Media', 'Charging', 'Timer'];
  final icons = const [Icons.music_note_rounded, Icons.bolt_rounded, Icons.timer_outlined];
  final accents = const [Color(0xFFD3E5D5), Color(0xFFE4EBC0), Color(0xFFDED8F0)];

  Duration duration(BuildContext context) =>
      motion && !MediaQuery.disableAnimationsOf(context)
          ? const Duration(milliseconds: 280) : Duration.zero;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final background = dark ? const Color(0xFF141514) : const Color(0xFFF7F8F5);
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
              children: [
                Row(children: [
                  const Text('PixelPulse', style: TextStyle(fontSize: 25,
                    fontWeight: FontWeight.w700, letterSpacing: -1)),
                  const Spacer(),
                  IconButton(tooltip: 'About PixelPulse',
                    onPressed: () => showAboutDialog(context: context,
                      applicationName: 'PixelPulse', applicationVersion: 'Preview 0.2',
                      children: const [Text('An interactive island design preview. Includes a native battery overlay. Media and timer previews are demonstrations.')]),
                    icon: const Icon(Icons.info_outline_rounded)),
                ]),
                const SizedBox(height: 24),
                Text('Island', style: TextStyle(fontSize: 32,
                  fontWeight: FontWeight.w500, letterSpacing: -1.5,
                  color: scheme.onSurface)),
                const SizedBox(height: 6),
                Text('Customize your floating activity indicator.',
                  style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant)),
                const SizedBox(height: 24),
                _preview(context),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(labels.length, (i) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(label: Text(labels[i]), selected: event == i,
                      showCheckmark: false,
                      onSelected: (_) => setState(() { event = i; expanded = true; })),
                  ))),
                const SizedBox(height: 28),
                _section(context, 'General'),
                _surface(context, Column(children: [
                  SwitchListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    title: const Text('Island preview'),
                    subtitle: const Text('Show the interactive capsule'),
                    value: enabled, onChanged: (v) => setState(() => enabled = v)),
                  _line(context),
                  SwitchListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    title: const Text('Animations'),
                    subtitle: const Text('Smooth expansion and collapse'),
                    value: motion, onChanged: (v) => setState(() => motion = v)),
                ])),
                const SizedBox(height: 26),
                _section(context, 'Appearance'),
                _surface(context, Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
                  child: Column(children: [
                    _dimension('Width', width, 96, 164, (v) => setState(() => width = v)),
                    _line(context),
                    const SizedBox(height: 12),
                    _dimension('Height', height, 30, 48, (v) => setState(() => height = v)),
                  ]),
                )),
                const SizedBox(height: 12),
                Align(alignment: Alignment.centerRight, child: TextButton(
                  onPressed: () => setState(() { width = 124; height = 36; motion = true; enabled = true; expanded = false; event = 0; }),
                  child: const Text('Reset to defaults'))),
                const SizedBox(height: 14),
                _section(context, 'System integration'),
                _surface(context, ListTile(
                  leading: const Icon(Icons.layers_outlined),
                  title: const Text('Display over other apps'),
                  subtitle: Text(overlayAllowed ? 'Permission granted' : 'Tap to grant permission'),
                  onTap: () => action('requestPermission'),
                  trailing: Icon(overlayAllowed ? Icons.check_circle_outline : Icons.arrow_forward_rounded, size: 19, color: scheme.onSurfaceVariant),
                )),
                const SizedBox(height: 12),
                _surface(context, Column(children: [
                  ListTile(leading: Icon(plugged ? Icons.bolt_rounded : Icons.battery_full_rounded), title: const Text('Device battery'), subtitle: Text(battery < 0 ? 'Unavailable' : '$battery% · ${plugged ? "Plugged in" : "On battery"}')),
                  SwitchListTile(title: const Text('Floating island'), subtitle: Text(overlayRunning ? 'Running over other apps' : 'Start the native battery capsule'), value: overlayRunning, onChanged: (v) => action(v ? (overlayAllowed ? 'startOverlay' : 'requestPermission') : 'stopOverlay')),
                ])),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String label) => Padding(
    padding: const EdgeInsets.only(left: 4, bottom: 10),
    child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
      color: Theme.of(context).colorScheme.onSurfaceVariant)),
  );

  Widget _surface(BuildContext context, Widget child) => Container(
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(20)),
    child: child,
  );

  Widget _line(BuildContext context) => Divider(height: 1, indent: 16,
    endIndent: 16, color: Theme.of(context).colorScheme.outlineVariant);

  Widget _dimension(String label, double value, double min, double max,
      ValueChanged<double> change) => Column(children: [
    Row(children: [
      Text(label, style: const TextStyle(fontSize: 15)),
      const Spacer(),
      Text(value.round().toString() + ' dp', style: const TextStyle(fontSize: 13)),
    ]),
    Slider(value: value, min: min, max: max, onChanged: change),
  ]);

  Widget _preview(BuildContext context) {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE1E8DF),
        borderRadius: BorderRadius.circular(28)),
      child: Column(children: [
        const Row(children: [
          Text('Preview', style: TextStyle(color: Color(0xFF38463B), fontSize: 12,
            fontWeight: FontWeight.w600)),
          Spacer(),
          Icon(Icons.visibility_outlined, size: 17, color: Color(0xFF38463B)),
        ]),
        Expanded(child: Center(child: LayoutBuilder(builder: (context, constraints) {
          final targetWidth = expanded ? 272.0 : width;
          return AnimatedOpacity(
            opacity: enabled ? 1 : 0,
            duration: duration(context),
            child: IgnorePointer(ignoring: !enabled,
              child: Semantics(
                button: true,
                label: expanded ? 'Collapse capsule' : 'Expand capsule',
                child: GestureDetector(
                  onTap: () => setState(() => expanded = !expanded),
                  child: AnimatedContainer(
                    duration: duration(context),
                    curve: Curves.easeInOutCubic,
                    width: targetWidth.clamp(0.0, constraints.maxWidth).toDouble(),
                    height: expanded ? 100 : height,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(color: const Color(0xFF171918),
                      borderRadius: BorderRadius.circular(expanded ? 28 : 40)),
                    child: LayoutBuilder(builder: (context, bounds) {
                      if (bounds.maxHeight < 85 || bounds.maxWidth < 210) {
                        return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(icons[event], color: accents[event], size: 17),
                          const SizedBox(width: 12),
                          Container(width: 8, height: 8, decoration: const BoxDecoration(
                            color: Color(0xFF343735), shape: BoxShape.circle)),
                        ]);
                      }
                      return Padding(padding: const EdgeInsets.all(16), child: Row(children: [
                        Container(width: 48, height: 48,
                          decoration: BoxDecoration(color: accents[event],
                            borderRadius: BorderRadius.circular(15)),
                          child: Icon(icons[event], color: const Color(0xFF202820))),
                        const SizedBox(width: 12),
                        Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(['Now playing', 'Charging', 'Focus timer'][event],
                              maxLines: 1, overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
                            const SizedBox(height: 4),
                            Text(['No media connected', battery < 0 ? 'Battery unavailable' : '$battery% · ${plugged ? "Plugged in" : "On battery"}', '24:59 · Demo'][event],
                              maxLines: 1, overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Color(0xFFB9C0BA), fontSize: 11)),
                          ])),
                      ]));
                    }),
                  ),
                ),
              ),
            ),
          );
        }))),
        Text(enabled ? 'Tap to expand or collapse' : 'Preview disabled',
          style: const TextStyle(color: Color(0xFF526456), fontSize: 12)),
      ]),
    );
  }
}


class WelcomeFlow extends StatefulWidget {
  const WelcomeFlow({super.key});
  @override
  State<WelcomeFlow> createState() => _WelcomeFlowState();
}

class _WelcomeFlowState extends State<WelcomeFlow> {
  int step = 0;
  bool finished = false;
  @override
  void initState() { super.initState(); restore(); }
  Future<void> restore() async {
    try { final value = await device.invokeMethod<String>('load', {'key': 'onboarded'}); if (mounted && value == 'yes') setState(() => finished = true); } catch (_) {}
  }
  void finish() { setState(() => finished = true); persist(); }
  Future<void> persist() async { try { await device.invokeMethod<void>('save', {'key': 'onboarded', 'value': 'yes'}); } catch (_) {} }
  final titles = const ['Meet PixelPulse.', 'Stay in the moment.', 'Make it yours.'];
  final descriptions = const [
    'A little space for everything that matters.',
    'Explore music, charging and timers in one fluid island.',
    'Fine-tune the shape and motion to feel right on your phone.'
  ];
  final colors = const [Color(0xFFDCE8DB), Color(0xFFE4DDF1), Color(0xFFF3E5CF)];
  final symbols = const [Icons.graphic_eq_rounded, Icons.music_note_rounded, Icons.tune_rounded];

  void advance() => setState(() {
    if (step == 2) { finished = true; persist(); } else { step++; }
  });

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.disableAnimationsOf(context);
    final duration = reduce ? Duration.zero : const Duration(milliseconds: 420);
    return AnimatedSwitcher(
      duration: duration,
      child: finished ? const CapsulePreview(key: ValueKey('studio')) :
      Scaffold(
        key: const ValueKey('welcome'),
        backgroundColor: const Color(0xFFF7F8F5),
        body: SafeArea(child: Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(26, 18, 26, 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Text('pixelpulse', style: TextStyle(color: Color(0xFF202620),
                  fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -1)),
                const Spacer(),
                TextButton(onPressed: finish,
                  child: const Text('Skip', style: TextStyle(color: Color(0xFF48574B)))),
              ]),
              const SizedBox(height: 20),
              Expanded(child: AnimatedContainer(
                duration: duration, curve: Curves.easeInOutCubic,
                width: double.infinity,
                decoration: BoxDecoration(color: colors[step], borderRadius: BorderRadius.circular(36)),
                child: Center(child: TweenAnimationBuilder<double>(
                  key: ValueKey(step), tween: Tween(begin: reduce ? 1.0 : 0.0, end: 1.0),
                  duration: reduce ? Duration.zero : const Duration(milliseconds: 850),
                  curve: Curves.easeOutCubic,
                  builder: (context, t, child) => Opacity(opacity: t,
                    child: Transform.translate(offset: Offset(0, 22 * (1-t)),
                      child: Transform.scale(scale: .82 + .18*t, child: child))),
                  child: LayoutBuilder(builder: (context, bounds) {
                    final w = (bounds.maxWidth - 40).clamp(80.0, 260.0).toDouble();
                    return Column(mainAxisSize: MainAxisSize.min, children: [
                      Container(width: 56, height: 56,
                        decoration: const BoxDecoration(color: Color(0xFF202620), shape: BoxShape.circle),
                        child: Icon(symbols[step], color: colors[step], size: 27)),
                      const SizedBox(height: 24),
                      Container(width: w, height: 88,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: const Color(0xFF181B19),
                          borderRadius: BorderRadius.circular(32)),
                        child: Row(children: [
                          Icon(symbols[step], color: colors[step], size: 24),
                          const SizedBox(width: 12),
                          Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(['Your island', 'Now playing', 'Your style'][step],
                                maxLines: 1, overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 7),
                              Container(height: 4, decoration: BoxDecoration(color: colors[step],
                                borderRadius: BorderRadius.circular(4))),
                            ])),
                        ])),
                      const SizedBox(height: 22),
                      Container(width: 74, height: 25, decoration: BoxDecoration(
                        color: const Color(0xFF181B19), borderRadius: BorderRadius.circular(30))),
                    ]);
                  }),
                )),
              )),
              const SizedBox(height: 28),
              AnimatedSwitcher(duration: duration,
                child: Column(key: ValueKey(step), crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titles[step], style: const TextStyle(color: Color(0xFF202620),
                      fontSize: 36, height: 1.05, letterSpacing: -1.6, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    Text(descriptions[step], style: const TextStyle(color: Color(0xFF59635A),
                      fontSize: 16, height: 1.45)),
                  ])),
              const SizedBox(height: 24),
              Row(children: [
                ...List.generate(3, (i) => AnimatedContainer(duration: duration,
                  margin: const EdgeInsets.only(right: 5), width: step == i ? 24 : 7, height: 7,
                  decoration: BoxDecoration(color: step == i ? const Color(0xFF263A2D) : const Color(0xFFD3DAD2),
                    borderRadius: BorderRadius.circular(8)))),
                const Spacer(),
                if (step > 0) IconButton(tooltip: 'Previous', onPressed: () => setState(() => step--),
                  icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF263A2D))),
                FilledButton(onPressed: advance,
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF263A2D),
                    foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 17)),
                  child: Text(step == 2 ? 'Get started' : 'Continue')),
              ]),
            ]),
          ),
        ))),
      ),
    );
  }
}
