import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../main_navigation_screen.dart';
import '../../../ui/widgets/glass_card.dart';
import '../../../ui/widgets/animated_counter.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  List<Map<String, dynamic>> _tasks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Gunakan Microtask agar pemuatan data tidak mengganggu rendering awal
    Future.microtask(() => _loadTasks());
  }


  // MEMUAT TUGAS DARI MEMORI HP DENGAN PENANGANAN ERROR LEBIH KUAT
  Future<void> _loadTasks() async {
    try {
      debugPrint('DEBUG: Memulai memuat tugas...');
      final prefs = await SharedPreferences.getInstance();
      final String? tasksJson = prefs.getString('saved_tasks_v2'); // Gunakan key baru
      
      if (tasksJson != null && tasksJson.isNotEmpty) {
        debugPrint('DEBUG: Data ditemukan di memori: $tasksJson');
        final List<dynamic> decodedList = jsonDecode(tasksJson);
        setState(() {
          _tasks = decodedList.map((item) => Map<String, dynamic>.from(item)).toList();
          _isLoading = false;
        });
        debugPrint('DEBUG: Berhasil memuat ${_tasks.length} tugas.');
      } else {
        debugPrint('DEBUG: Memori kosong, memuat data awal.');
        _loadDefaultData();
      }
    } catch (e) {
      debugPrint('DEBUG: ERROR saat memuat tugas: $e');
      _loadDefaultData();
    }
  }

  void _loadDefaultData() {
    setState(() {
      _tasks = [
        {
          'id': 1,
          'title': 'Pemupukan KCL Semester 1',
          'category': 'Pemeliharaan',
          'deadline': 'Sisa 5 Hari',
          'isDone': false,
          'priority': 'Tinggi',
          'requirements': ['Pupuk KCL', 'Ember Takar'],
        },
        {
          'id': 2,
          'title': 'Sensus Hama & Penyakit',
          'category': 'Monitoring',
          'deadline': 'Hari Ini',
          'isDone': true,
          'priority': 'Tinggi',
          'requirements': ['Buku Sensus', 'Alat Tulis'],
        },
      ];
      _isLoading = false;
    });
    _saveTasks();
  }

  // MENYIMPAN TUGAS KE MEMORI HP
  Future<void> _saveTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String tasksJson = jsonEncode(_tasks);
      await prefs.setString('saved_tasks_v2', tasksJson);
      debugPrint('DEBUG: Berhasil menyimpan data ke memori.');
    } catch (e) {
      debugPrint('DEBUG: Gagal menyimpan data: $e');
    }
  }

  double get _progress {
    if (_tasks.isEmpty) return 0.0;
    int doneCount = _tasks.where((t) => t['isDone'] == true).length;
    return doneCount / _tasks.length;
  }

  void _addTask() {
    showDialog(
      context: context,
      builder: (context) {
        String newTitle = '';
        return AlertDialog(
          title: const Text('Tambah Tugas Baru'),
          content: TextField(
            onChanged: (v) => newTitle = v,
            decoration: const InputDecoration(hintText: 'Nama kegiatan...'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            ElevatedButton(
              onPressed: () {
                if (newTitle.isNotEmpty) {
                  setState(() {
                    _tasks.add({
                      'id': DateTime.now().millisecondsSinceEpoch,
                      'title': newTitle,
                      'category': 'Umum',
                      'deadline': 'Baru',
                      'isDone': false,
                      'priority': 'Rutin',
                      'requirements': ['Persiapan Umum'],
                    });
                  });
                  _saveTasks();
                  Navigator.pop(context);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE8F5E9), // Light mint green
              Color(0xFFF1F8E9), // Very light lime-green
              Color(0xFFC8E6C9), // Soft mint green
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildAppBar(context),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selamat Pagi, Pekebun! 👋',
                      style: GoogleFonts.outfit(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[900],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Berikut pantauan kebun Anda hari ini.',
                      style: TextStyle(fontSize: 12, color: Colors.green[800]),
                    ),
                    const SizedBox(height: 16),
                    GlassCard(child: _buildWeatherCard(context)),
                    const SizedBox(height: 16),
                    GlassCard(child: _buildPriceSummary(context)),
                    const SizedBox(height: 24),
                    Text(
                      'Akses Cepat',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[900],
                      ),
                    ),
                    const SizedBox(height: 12),
                    GlassCard(child: _buildQuickActions(context, ref)),
                    const SizedBox(height: 24),
                    _buildChecklistHeader(),
                    const SizedBox(height: 16),
                    _buildActivityChecklist(),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        backgroundColor: Colors.green[700],
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildWeatherCard(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.wb_sunny, color: Colors.orange, size: 36),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cerah Berawan',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.green[900],
                      ),
                    ),
                    const Text(
                      'Lampung, Indonesia',
                      style: TextStyle(fontSize: 11, color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
            AnimatedCounter(
              value: 32,
              suffix: '°C',
              textStyle: GoogleFonts.outfit(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.green[900],
              ),
            ),
          ],
        ),
        const Divider(color: Colors.white24, height: 24),
        Row(
          children: [
            Icon(Icons.info_outline, size: 16, color: Colors.green[700]),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Saran: Waktu ideal untuk pemupukan dan penyemprotan.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.green[900],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 100,
      backgroundColor: Colors.green[800],
      elevation: 4,
      shadowColor: Colors.black12,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green[800]!, Colors.green[900]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
        title: Text(
          'SawitSehat',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
    );
  }

  Widget _buildPriceSummary(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Harga TBS Terkini',
              style: TextStyle(color: Colors.black54, fontSize: 12, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Text(
              'Rp 3.050 / kg',
              style: GoogleFonts.outfit(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green[800],
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.trending_up, color: Colors.green, size: 28),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _actionItem(ref, Icons.medical_services, 'Penyakit', 1, Colors.red[400]!),
        _actionItem(ref, Icons.eco, 'Budidaya', 3, Colors.green),
        _actionItem(ref, Icons.payments, 'Harga', 2, Colors.orange[600]!),
        _actionItem(ref, Icons.pie_chart, 'Produksi', 2, Colors.indigo[400]!),
      ],
    );
  }

  Widget _actionItem(WidgetRef ref, IconData icon, String label, int index, Color color) {
    return InkWell(
      onTap: () => ref.read(navigationIndexProvider.notifier).state = index,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
                border: Border.all(color: color.withOpacity(0.2), width: 1.5),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.green[900],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChecklistHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Manajemen Kebun',
          style: GoogleFonts.outfit(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.green[900],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '${(_progress * 100).toInt()}% Selesai',
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.green[800],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActivityChecklist() {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: _progress,
            backgroundColor: Colors.white24,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.green[700]!),
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 16),
        if (_tasks.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'Tidak ada tugas tersisa. Bagus sekali!',
              style: TextStyle(color: Colors.black54, fontStyle: FontStyle.italic),
            ),
          ),
        ..._tasks.map((task) => _taskCard(task)).toList(),
      ],
    );
  }

  Widget _taskCard(Map<String, dynamic> task) {
    final bool isDone = task['isDone'] == true;
    final String title = (task['title'] ?? 'Tugas').toString();
    final String deadline = (task['deadline'] ?? 'Segera').toString();
    final List<dynamic> reqs = task['requirements'] ?? [];

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            leading: Checkbox(
              value: isDone,
              activeColor: Colors.green[700],
              checkColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              onChanged: (v) {
                setState(() {
                  task['isDone'] = v ?? false;
                });
                _saveTasks();
              },
            ),
            title: Text(
              title,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: isDone ? Colors.black38 : Colors.green[900],
                decoration: isDone ? TextDecoration.lineThrough : null,
              ),
            ),
            subtitle: Text(
              deadline,
              style: TextStyle(
                fontSize: 11,
                color: isDone ? Colors.black38 : Colors.orange[800],
                fontWeight: FontWeight.w500,
              ),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(color: Colors.white24, height: 16),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: reqs.map((r) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.green.withOpacity(0.12)),
                        ),
                        child: Text(
                          r.toString(),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.green[800],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )).toList(),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () {
                          setState(() {
                            _tasks.removeWhere((t) => t['id'] == task['id']);
                          });
                          _saveTasks();
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          backgroundColor: Colors.red.withOpacity(0.08),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        icon: const Icon(Icons.delete_outline, color: Colors.red, size: 16),
                        label: const Text(
                          'Hapus',
                          style: TextStyle(color: Colors.red, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
