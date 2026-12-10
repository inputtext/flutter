
import 'package:material_ui/material_ui.dart';

void main() => runApp(const PixelPulse());

class PixelPulse extends StatelessWidget {
  const PixelPulse({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'PixelPulse',
    theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
    darkTheme: ThemeData(colorSchemeSeed: Colors.teal, brightness: Brightness.dark, useMaterial3: true),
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('PixelPulse')),
      body: SafeArea(child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Capsule preview', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8),
          const Text('Tap the capsule to expand or collapse it.'),
          const SizedBox(height: 32),
          Center(child: Semantics(
            button: true,
            label: expanded ? 'Collapse capsule' : 'Expand capsule',
            child: Material(
              color: theme.colorScheme.inverseSurface,
              borderRadius: BorderRadius.circular(30),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => setState(() => expanded = !expanded),
                child: AnimatedSize(
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero : const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.graphic_eq, color: theme.colorScheme.onInverseSurface),
                      if (expanded) ...[
                        const SizedBox(height: 12),
                        Text('No media connected', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onInverseSurface)),
                      ],
                    ]),
                  ),
                ),
              ),
            ),
          )),
        ],
      )),
    );
  }
}
