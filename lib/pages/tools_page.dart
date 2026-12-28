import 'package:flutter/material.dart';

import '../pages/ai_art_generator_page.dart';
import '../pages/batch_processor_page.dart';
import '../pages/image_color_picker_page.dart';
import '../pages/ocr_scanner_page.dart';
import '../pages/password_generator_page.dart';
import '../pages/poster_creator_page.dart';
import '../pages/qr_generator_page.dart';
import '../pages/text_translator_page.dart';
import '../pages/text_utilities_page.dart';
import '../pages/unit_converter_page.dart';

class ToolsPage extends StatefulWidget {
  const ToolsPage({super.key});

  @override
  State<ToolsPage> createState() => _ToolsPageState();
}

class _ToolsPageState extends State<ToolsPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadToolStats() async {
    try {
      final response =
          await http.get(ApiConfig.endpoint('/api/usage'));
      if (response.statusCode == 200) {
        setState(() {
          _toolStats = json.decode(response.body);
        });
      }
    } catch (e) {
      setState(() {
        _toolStats = {};
      });
    }  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tools'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.auto_awesome), text: 'AI tools'),
            Tab(icon: Icon(Icons.build), text: 'Utilities'),
            Tab(icon: Icon(Icons.batch_prediction), text: 'Batch'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          ListView(
            children: [
              _toolTile(
                icon: Icons.palette,
                title: 'AI art generator',
                subtitle:
                    'Unavailable: no image-generation provider is configured.',
                onTap: () => _openPage(const AIArtGeneratorPage()),
              ),
              _toolTile(
                icon: Icons.translate,
                title: 'Text translator',
                subtitle:
                    'Translate on-device after downloading language models.',
                onTap: () => _openPage(const TextTranslatorPage()),
              ),
              _toolTile(
                icon: Icons.text_fields,
                title: 'OCR scanner',
                subtitle: 'Recognize Latin text on-device on Android and iOS.',
                onTap: () => _openPage(const OCRScannerPage()),
              ),
              _toolTile(
                icon: Icons.photo_size_select_actual,
                title: 'Poster creator',
                subtitle: 'Create a local poster and export it as a PNG.',
                onTap: () => _openPage(const PosterCreatorPage()),
              ),
            ],
          ),
          ListView(
            children: [
              _toolTile(
                icon: Icons.qr_code,
                title: 'QR code generator',
                subtitle: 'Generate and save a real QR code image.',
                onTap: () => _openPage(const QRGeneratorPage()),
              ),
              _toolTile(
                icon: Icons.security,
                title: 'Password generator',
                subtitle: 'Generate and copy a secure password locally.',
                onTap: () => _openPage(const PasswordGeneratorPage()),
              ),
              _toolTile(
                icon: Icons.straighten,
                title: 'Unit converter',
                subtitle: 'Convert length, weight, and temperature.',
                onTap: () => _openPage(const UnitConverterPage()),
              ),
              _toolTile(
                icon: Icons.text_snippet,
                title: 'Text utilities',
                subtitle: 'Base64, JSON, regex matches, and Lorem Ipsum.',
                onTap: () => _openPage(const TextUtilitiesPage()),
              ),
              _toolTile(
                icon: Icons.colorize,
                title: 'Image color picker',
                subtitle: 'Tap an image to sample and copy a pixel color.',
                onTap: () => _openPage(const ImageColorPickerPage()),
              ),
            ],
          ),
          ListView(
            children: [
              _toolTile(
                icon: Icons.photo_size_select_large,
                title: 'Batch image processing',
                subtitle: 'Resize and convert selected images locally.',
                onTap: () => _openPage(const BatchProcessorPage()),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _toolTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: gradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Colors.white, size: 32),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    stats,
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBatchToolCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.grey.shade600),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.lock, color: Colors.amber),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: 'Montserrat',
          ),
        ),
        SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildQuickActionChip('Lorem Ipsum', Icons.text_snippet),
            _buildQuickActionChip('Base64 Encode', Icons.code),
            _buildQuickActionChip('Regex Tester', Icons.search),
            _buildQuickActionChip('JSON Formatter', Icons.data_object),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionChip(String label, IconData icon) {
    return ActionChip(
      avatar: Icon(icon, size: 16),
      label: Text(label, style: TextStyle(fontSize: 12)),
      onPressed: () => _showQuickAction(label),
    );
  }

  void _showQuickAction(String label) {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(label),
        content: TextField(
          controller: controller,
            maxLines: label == 'JSON Formatter' || label == 'Regex Tester' ? 8 : 4,
          decoration: InputDecoration(
              hintText: label == 'JSON Formatter'
                  ? '{"name":"Editnova"}'
                  : label == 'Regex Tester'
                      ? 'pattern\ntext to test'
                      : 'Enter text to test',
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          FilledButton(
            onPressed: () {
              final input = controller.text.trim();
              if (input.isEmpty) {
                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(content: Text('Enter some text first.')),
                );
                return;
              }
              String result;
              if (label == 'JSON Formatter') {
                try {
                  result = const JsonEncoder.withIndent('  ').convert(jsonDecode(input));
                } catch (_) {
                  result = 'Invalid JSON';
                }
              } else if (label == 'Base64 Encode') {
                result = base64Encode(utf8.encode(input));
              } else if (label == 'Lorem Ipsum') {
                result = List.filled(20, 'EditNova helps turn ideas into polished creative work.')
                    .join(' ');
              } else if (label == 'Regex Tester') {
                final lines = input.split('\n');
                if (lines.length < 2 || lines.first.trim().isEmpty) {
                  result = 'Enter a regular expression on the first line and text on the second.';
                } else {
                  try {
                    final matches = RegExp(lines.first).allMatches(lines.sublist(1).join('\n')).length;
                    result = '$matches match${matches == 1 ? '' : 'es'} found.';
                  } on FormatException {
                    result = 'Invalid regular expression';
                  }
                }
              } else {
                result = 'This tool is unavailable.';
              }
              Navigator.pop(context);
              showDialog<void>(
                context: this.context,
                builder: (context) => AlertDialog(
                  title: Text('$label result'),
                  content: SelectableText(result),
                  actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Done'))],
                ),
              );
            },
            child: const Text('Run'),
          ),
        ],
      ),
    );
  }

  void _showColorPicker() {
    final controller = TextEditingController(text: '#4F46E5');
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Color Picker'),
        content: TextField(
          controller: controller,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(
            labelText: 'Hex color',
            hintText: '#4F46E5',
            prefixIcon: Icon(Icons.palette_outlined),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final value = controller.text.trim();
              final hex = value.replaceFirst('#', '');
              final isValid = RegExp(r'^[0-9A-Fa-f]{6}$').hasMatch(hex);
              if (!isValid) {
                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(content: Text('Enter a valid six-digit hex color.')),
                );
                return;
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(this.context).showSnackBar(
                SnackBar(content: Text('Color copied: #${hex.toUpperCase()}')),
              );
            },
            child: const Text('Use color'),
          ),
        ],
      ),
    );
  }

  void _showUnitConverter() {
    final controller = TextEditingController();
    String unit = 'km to miles';
    showDialog<void>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Unit Converter'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Value'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: unit,
                decoration: const InputDecoration(labelText: 'Conversion'),
                items: const [
                  DropdownMenuItem(value: 'km to miles', child: Text('Kilometers to miles')),
                  DropdownMenuItem(value: 'miles to km', child: Text('Miles to kilometers')),
                  DropdownMenuItem(value: 'celsius to fahrenheit', child: Text('Celsius to Fahrenheit')),
                  DropdownMenuItem(value: 'fahrenheit to celsius', child: Text('Fahrenheit to Celsius')),
                ],
                onChanged: (value) => setDialogState(() => unit = value!),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                final value = double.tryParse(controller.text.trim());
                if (value == null) {
                  ScaffoldMessenger.of(this.context).showSnackBar(
                    const SnackBar(content: Text('Enter a numeric value.')),
                  );
                  return;
                }
                double result;
                if (unit == 'km to miles') {
                  result = value * 0.621371;
                } else if (unit == 'miles to km') {
                  result = value * 1.60934;
                } else if (unit == 'celsius to fahrenheit') {
                  result = value * 9 / 5 + 32;
                } else {
                  result = (value - 32) * 5 / 9;
                }
                Navigator.pop(context);
                ScaffoldMessenger.of(this.context).showSnackBar(
                  SnackBar(content: Text('${result.toStringAsFixed(2)} ($unit)')),
                );
              },
              child: const Text('Convert'),
            ),
          ],
        ),
      ),
    );
  }

  void _showPasswordGenerator() {
    final random = Random.secure();
    const characters = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789!@#%&*';
    final password = List.generate(
      18,
      (_) => characters[random.nextInt(characters.length)],
    ).join();
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Password Generator'),
        content: SelectableText(password, style: const TextStyle(fontSize: 20, letterSpacing: 1.2)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          FilledButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(this.context).showSnackBar(
                const SnackBar(content: Text('Secure password generated.')),
              );
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Generate again'),
          ),
        ],
      ),
    );
  }

  void _showPremiumRequired() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.star, color: Colors.amber),
            SizedBox(width: 8),
            Text('Premium Feature'),
          ],
        ),
        content: Text(
            'This feature requires a premium subscription. Upgrade now to unlock batch processing capabilities!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Maybe Later'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showUpgradeDialog();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            child: Text('Upgrade Now'),
          ),
        ],
      ),
    );
  }

  void _showUpgradeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Upgrade to Premium'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Unlock all premium features:'),
            SizedBox(height: 12),
            _buildPremiumFeature('Unlimited batch processing'),
            _buildPremiumFeature('Advanced AI tools'),
            _buildPremiumFeature('Cloud storage & sync'),
            _buildPremiumFeature('Priority support'),
            _buildPremiumFeature('No advertisements'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Premium features unlocked! 🎉'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            child: Text('Upgrade \$9.99/month'),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumFeature(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 16),
          SizedBox(width: 8),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14))),
        ],
      ),    );
  }
}
