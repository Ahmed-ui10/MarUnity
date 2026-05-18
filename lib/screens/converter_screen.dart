import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/category.dart';
import '../controllers/converter_controller.dart';
import '../widgets/reference_guide_card.dart';

class ConverterScreen extends StatefulWidget {
  final ConverterCategory category;
  const ConverterScreen({super.key, required this.category});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  // Controller to capture and update the numeric input values
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    // Standard memory cleanup for the text controller
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Establish a reactive connection to the primary state controller
    final provider = context.watch<ConverterController>();
    final isArabic = provider.isArabic;
    final isDark = provider.isDarkMode;

    // Formatting utility to clip unnecessary trailing zeros and limit fraction accuracy to 6 decimals
    final finalResult = provider.result
        .toStringAsFixed(6)
        .replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), "");

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('MarUnity',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          // Toggle interface display between Dark and Light mode
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () =>
                context.read<ConverterController>().toggleDarkMode(),
          ),
          // Toggle localization between English and Arabic languages
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () =>
                context.read<ConverterController>().toggleLanguage(),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Category Icon and Title Header Layout Placement
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.category.icon,
                    style: const TextStyle(fontSize: 32)),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    isArabic ? widget.category.titleAr : widget.category.title,
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            // Renders a linear loading indicator exclusively while active API synchronization takes place
            if (provider.isFetchingCurrency)
              const Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: LinearProgressIndicator(color: Colors.deepPurple),
              ),
            // Contextual conditional layer rendered uniquely during physical Gold evaluation procedures
            if (widget.category.type == UnitType.gold) ...[
              Row(
                children: [
                  // Gold Buy (Ask Rate) Option Selection Button
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: !provider.isGoldSell
                            ? Colors.deepPurple
                            : (isDark
                                ? Colors.grey[800]
                                : Colors.grey.shade200),
                        foregroundColor: !provider.isGoldSell
                            ? Colors.white
                            : (isDark ? Colors.white70 : Colors.grey.shade800),
                        elevation: !provider.isGoldSell ? 4 : 0,
                      ),
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        context
                            .read<ConverterController>()
                            .setGoldTransactionType(false);
                      },
                      child: Text(
                        isArabic ? 'شراء (أنت تشتري)' : 'Buy (You buy)',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Gold Sell (Bid Rate) Option Selection Button
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: provider.isGoldSell
                            ? Colors.deepPurple
                            : (isDark
                                ? Colors.grey[800]
                                : Colors.grey.shade200),
                        foregroundColor: provider.isGoldSell
                            ? Colors.white
                            : (isDark ? Colors.white70 : Colors.grey.shade800),
                        elevation: provider.isGoldSell ? 4 : 0,
                      ),
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        context
                            .read<ConverterController>()
                            .setGoldTransactionType(true);
                      },
                      child: Text(
                        isArabic ? 'بيع (أنت تبيع)' : 'Sell (You sell)',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
            ],
            // Primary Data Input Capture Field Component
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: isArabic ? 'أدخل القيمة' : 'Enter Value',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.edit),
              ),
              onChanged: (val) {
                final double? value = double.tryParse(val);
                context.read<ConverterController>().setInputValue(value ?? 0);
              },
            ),
            const SizedBox(height: 20),
            // Source measurement standard configuration dropdown element
            Row(
              children: [
                Text(isArabic ? 'من: ' : 'From: ',
                    style: const TextStyle(fontSize: 16)),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: provider.fromUnit.isNotEmpty
                        ? provider.fromUnit
                        : widget.category.units.first,
                    items: widget.category.units.asMap().entries.map((entry) {
                      final index = entry.key;
                      final unit = entry.value;
                      final unitAr = widget.category.unitsAr[index];
                      return DropdownMenuItem(
                        value: unit,
                        child: Text(isArabic ? unitAr : unit,
                            overflow: TextOverflow.ellipsis),
                      );
                    }).toList(),
                    onChanged: (val) =>
                        context.read<ConverterController>().setFromUnit(val!),
                    decoration:
                        const InputDecoration(border: OutlineInputBorder()),
                  ),
                ),
              ],
            ),
            // Interactive Unit Swap Button Mechanism Layer
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: IconButton(
                icon: const Icon(Icons.swap_vert_circle,
                    size: 36, color: Colors.deepPurple),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  context.read<ConverterController>().swapUnits();
                },
              ),
            ),
            // Target measurement standard configuration dropdown element
            Row(
              children: [
                Text(isArabic ? 'إلى: ' : 'To: ',
                    style: const TextStyle(fontSize: 16)),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    isExpanded: true,
                    value: provider.toUnit.isNotEmpty
                        ? provider.toUnit
                        : (widget.category.units.length > 1
                            ? widget.category.units[1]
                            : widget.category.units.first),
                    items: widget.category.units.asMap().entries.map((entry) {
                      final index = entry.key;
                      final unit = entry.value;
                      final unitAr = widget.category.unitsAr[index];
                      return DropdownMenuItem(
                        value: unit,
                        child: Text(isArabic ? unitAr : unit,
                            overflow: TextOverflow.ellipsis),
                      );
                    }).toList(),
                    onChanged: (val) =>
                        context.read<ConverterController>().setToUnit(val!),
                    decoration:
                        const InputDecoration(border: OutlineInputBorder()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            // Conversion evaluation results displaying module sheet
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[800] : Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        isArabic ? 'النتيجة' : 'Result',
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        finalResult,
                        style: const TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  // Clipboard Copying mechanism layout placement
                  Positioned(
                    right: 0,
                    top: 0,
                    child: IconButton(
                      icon: const Icon(Icons.copy, color: Colors.deepPurple),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: finalResult));
                        HapticFeedback.mediumImpact();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isArabic
                                ? 'تم نسخ النتيجة'
                                : 'Result copied to clipboard!'),
                            duration: const Duration(seconds: 2),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Expandable mathematical standard reference card widget invocation
            ReferenceGuideCard(
              type: widget.category.type,
              isArabic: isArabic,
            ),
          ],
        ),
      ),
    );
  }
}
