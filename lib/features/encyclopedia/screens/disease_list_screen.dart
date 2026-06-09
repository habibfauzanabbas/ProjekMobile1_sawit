import 'package:flutter/material.dart';
import '../models/disease.dart';
import 'disease_detail_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DiseaseListScreen extends StatefulWidget {
  const DiseaseListScreen({super.key});

  @override
  State<DiseaseListScreen> createState() => _DiseaseListScreenState();
}

class _DiseaseListScreenState extends State<DiseaseListScreen> {
  DiseaseCategory? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final filteredDiseases = selectedCategory == null
        ? diseaseData
        : diseaseData.where((d) => d.category == selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ensiklopedia Penyakit'),
      ),
      body: Column(
        children: [
          _buildCategoryFilter(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredDiseases.length,
              itemBuilder: (context, index) {
                final disease = filteredDiseases[index];
                return _buildDiseaseCard(context, disease);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _filterChip(null, 'Semua'),
          _filterChip(DiseaseCategory.leaf, 'Daun'),
          _filterChip(DiseaseCategory.stem, 'Batang'),
          _filterChip(DiseaseCategory.pest, 'Hama'),
        ],
      ),
    );
  }

  Widget _filterChip(DiseaseCategory? category, String label) {
    final isSelected = selectedCategory == category;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        selected: isSelected,
        label: Text(label),
        onSelected: (val) => setState(() => selectedCategory = val ? category : null),
        selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
        checkmarkColor: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildDiseaseCard(BuildContext context, Disease disease) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DiseaseDetailScreen(disease: disease),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Hero(
                tag: 'disease_image_${disease.name}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: disease.imageUrl != null
                      ? (disease.imageUrl!.startsWith('http')
                          ? CachedNetworkImage(
                              imageUrl: disease.imageUrl!,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: Colors.grey[200],
                                child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: Theme.of(context).primaryColor.withOpacity(0.1),
                                child: Center(
                                  child: Icon(
                                    _getCategoryIcon(disease.category),
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                              ),
                            )
                          : Image.asset(
                              disease.imageUrl!,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                color: Theme.of(context).primaryColor.withOpacity(0.1),
                                child: Center(
                                  child: Icon(
                                    _getCategoryIcon(disease.category),
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                              ),
                            ))
                      : Container(
                          width: 80,
                          height: 80,
                          color: Theme.of(context).primaryColor.withOpacity(0.1),
                          child: Center(
                            child: Icon(
                              _getCategoryIcon(disease.category),
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      disease.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      disease.cause,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getSeverityColor(disease.severity).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Tingkat: ${disease.severity}',
                        style: TextStyle(
                          color: _getSeverityColor(disease.severity),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(DiseaseCategory category) {
    switch (category) {
      case DiseaseCategory.leaf: return Icons.eco;
      case DiseaseCategory.stem: return Icons.park;
      case DiseaseCategory.pest: return Icons.bug_report;
    }
  }

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'Tinggi': return Colors.red[700]!;
      case 'Sedang': return Colors.orange[700]!;
      default: return Colors.green[700]!;
    }
  }
}
