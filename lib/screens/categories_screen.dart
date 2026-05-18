import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/category.dart';
import '../controllers/converter_controller.dart';
import 'converter_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String _searchQuery = '';

  /// Filters units categories layout using lowercase search parameters.
  List<ConverterCategory> get _filteredCategories {
    if (_searchQuery.isEmpty) return categories;
    final query = _searchQuery.toLowerCase();
    return categories.where((cat) {
      return cat.searchKeywords.any((kw) => kw.contains(query));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConverterController>();
    final isArabic = provider.isArabic;
    final isDark = provider.isDarkMode;

    /// Generates dynamic shortcuts of the top 5 recently accessed metrics.
    final recentCats = provider.recentCategoryIds
        .map((id) => categories.firstWhere((c) => c.id == id,
            orElse: () => categories.first))
        .toList();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('MarUnity',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () =>
                context.read<ConverterController>().toggleDarkMode(),
          ),
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () =>
                context.read<ConverterController>().toggleLanguage(),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Field Implementation Container
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: isArabic
                    ? 'ابحث عن وحدة أو فئة...'
                    : 'Search for category or unit...',
                prefixIcon: const Icon(Icons.search, color: Colors.deepPurple),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: isDark ? Colors.grey[800] : Colors.grey[100],
              ),
            ),
          ),

          // Recent Categories Section Horizontal List Builder
          if (_searchQuery.isEmpty && recentCats.isNotEmpty) ...[
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
              child: Text(
                isArabic ? 'استخدمت مؤخراً' : 'Recently Used',
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple),
              ),
            ),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: recentCats.length,
                itemBuilder: (context, idx) {
                  final cat = recentCats[idx];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        context
                            .read<ConverterController>()
                            .setCategory(cat.type);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => ConverterScreen(category: cat)),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Text(cat.icon,
                                style: const TextStyle(fontSize: 28)),
                            const SizedBox(width: 8),
                            Text(
                              isArabic ? cat.titleAr : cat.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
          ],

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
            child: Text(
              isArabic ? 'جميع الفئات' : 'All Categories',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // Main Categories Dynamic Grid Framework
          Expanded(
            child: _filteredCategories.isEmpty
                ? Center(
                    child: Text(isArabic
                        ? 'لا توجد نتائج مطابقة'
                        : 'No categories found'))
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.1,
                    ),
                    itemCount: _filteredCategories.length,
                    itemBuilder: (context, index) {
                      final cat = _filteredCategories[index];
                      return Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        child: InkWell(
                          onTap: () {
                            context
                                .read<ConverterController>()
                                .setCategory(cat.type);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      ConverterScreen(category: cat)),
                            );
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(cat.icon,
                                    style: const TextStyle(fontSize: 40)),
                                const SizedBox(height: 8),
                                Flexible(
                                  child: Text(
                                    isArabic ? cat.titleAr : cat.title,
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
