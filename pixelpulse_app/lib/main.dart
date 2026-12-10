import 'package:material_ui/material_ui.dart';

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
    home: const CapsulePreview(),
  );
}

class CapsulePreview extends StatefulWidget {
  const CapsulePreview({super.key});
  @override
  State<CapsulePreview> createState() => _CapsulePreviewState();
}

class _CapsulePreviewState extends State<CapsulePreview> {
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
                      children: const [Text('An interactive island design preview. System-wide Android integration is not connected yet.')]),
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
                  subtitle: const Text('Not connected · preview only'),
                  trailing: Icon(Icons.lock_outline, size: 19, color: scheme.onSurfaceVariant),
                )),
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
                            Text(['No media connected', '82% · Demo', '24:59 · Demo'][event],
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
