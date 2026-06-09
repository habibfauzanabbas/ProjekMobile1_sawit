import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<Map<String, dynamic>> _farmInfo = [];
  String _userName = 'Habib Fauzan Abbas';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Load Name
    final String? savedName = prefs.getString('user_name');
    if (savedName != null && savedName.isNotEmpty) {
      _userName = savedName;
    }

    // Load Farm Info
    final String? data = prefs.getString('farm_info_v1');
    if (data != null && data.isNotEmpty) {
      final List<dynamic> decodedList = jsonDecode(data);
      setState(() {
        _farmInfo = decodedList.map((item) => Map<String, dynamic>.from(item)).toList();
        _isLoading = false;
      });
    } else {
      // Default data
      setState(() {
        _farmInfo = [
          {'id': 1, 'title': 'Detail Lahan Saya', 'subtitle': 'Belum diisi (Tap untuk isi)'},
          {'id': 2, 'title': 'Data Pohon & Varietas', 'subtitle': 'Belum diisi (Tap untuk isi)'},
          {'id': 3, 'title': 'Riwayat Panen', 'subtitle': 'Belum diisi (Tap untuk isi)'},
        ];
        _isLoading = false;
      });
      _saveFarmInfo();
    }
  }

  Future<void> _saveFarmInfo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('farm_info_v1', jsonEncode(_farmInfo));
  }

  Future<void> _saveUserName(String newName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', newName);
    setState(() {
      _userName = newName;
    });
  }

  void _addOrEditFarmInfo({Map<String, dynamic>? existingItem}) {
    String title = existingItem?['title'] ?? '';
    String subtitle = existingItem?['subtitle'] ?? '';
    bool isNew = existingItem == null;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isNew ? 'Tambah Info Kebun' : 'Edit Info Kebun', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: TextEditingController(text: title),
                decoration: const InputDecoration(labelText: 'Judul (Misal: Lahan Blok C)', labelStyle: TextStyle(fontSize: 14)),
                onChanged: (val) => title = val,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: TextEditingController(text: subtitle == 'Belum diisi (Tap untuk isi)' ? '' : subtitle),
                decoration: const InputDecoration(labelText: 'Detail (Misal: 2 Hektar)', labelStyle: TextStyle(fontSize: 14)),
                onChanged: (val) => subtitle = val,
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal', style: TextStyle(color: Colors.grey))),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () {
                if (title.isNotEmpty && subtitle.isNotEmpty) {
                  setState(() {
                    if (isNew) {
                      _farmInfo.add({
                        'id': DateTime.now().millisecondsSinceEpoch,
                        'title': title,
                        'subtitle': subtitle,
                      });
                    } else {
                      final index = _farmInfo.indexWhere((e) => e['id'] == existingItem['id']);
                      if (index != -1) {
                        _farmInfo[index]['title'] = title;
                        _farmInfo[index]['subtitle'] = subtitle;
                      }
                    }
                  });
                  _saveFarmInfo();
                  Navigator.pop(context);
                }
              },
              child: const Text('Simpan', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _deleteFarmInfo(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Informasi?'),
        content: const Text('Apakah Anda yakin ingin menghapus data ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal', style: TextStyle(color: Colors.grey))),
          TextButton(
            onPressed: () {
              setState(() {
                _farmInfo.removeWhere((item) => item['id'] == id);
              });
              _saveFarmInfo();
              Navigator.pop(context);
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _editUserName() {
    String newName = _userName;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Profil', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          content: TextField(
            controller: TextEditingController(text: newName),
            decoration: const InputDecoration(labelText: 'Nama Lengkap'),
            onChanged: (val) => newName = val,
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal', style: TextStyle(color: Colors.grey))),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () {
                if (newName.isNotEmpty) {
                  _saveUserName(newName);
                  Navigator.pop(context);
                }
              },
              child: const Text('Simpan', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildWeatherCard(context),
                  const SizedBox(height: 24),
                  
                  // Bagian Informasi Kebun Interaktif
                  _buildMenuSection(
                    context, 
                    'Informasi Kebun', 
                    _farmInfo.isEmpty 
                      ? [const Padding(padding: EdgeInsets.all(16.0), child: Text('Belum ada data. Silakan tambah.', style: TextStyle(color: Colors.grey, fontSize: 12)))]
                      : _farmInfo.map((info) {
                          return _interactiveMenuItem(
                            icon: Icons.grass, 
                            title: info['title'], 
                            subtitle: info['subtitle'],
                            onTap: () => _addOrEditFarmInfo(existingItem: info),
                            onDelete: () => _deleteFarmInfo(info['id']),
                          );
                        }).toList(),
                    onAdd: () => _addOrEditFarmInfo(),
                  ),
                  
                  const SizedBox(height: 16),
                  _buildMenuSection(
                    context, 
                    'Pengaturan Akun', 
                    [
                      _staticMenuItem(
                        Icons.person_outline, 
                        'Edit Profil', 
                        'Ubah nama pengguna',
                        onTap: _editUserName,
                      ),
                    ]
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    // Generate avatar URL safely
    final String formattedName = _userName.replaceAll(' ', '+');
    final String avatarUrl = 'https://ui-avatars.com/api/?name=$formattedName&background=2E7D32&color=fff&size=128';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, bottom: 30, left: 20, right: 20),
      decoration: BoxDecoration(
        color: Colors.green[800],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 46,
              backgroundImage: NetworkImage(avatarUrl),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _userName,
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.wb_sunny, color: Colors.orange, size: 30),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Cerah Berawan', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Lampung, Indonesia', style: TextStyle(fontSize: 10, color: Colors.grey)),
                    ],
                  ),
                ],
              ),
              Text('32°C', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
          const Divider(),
          const Text('Saran: Waktu ideal untuk pemupukan.', style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context, String title, List<Widget> items, {VoidCallback? onAdd}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8, right: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
              ),
              if (onAdd != null)
                InkWell(
                  onTap: onAdd,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(20)),
                    child: const Row(
                      children: [
                        Icon(Icons.add, color: Colors.green, size: 14),
                        SizedBox(width: 4),
                        Text('Tambah', style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _interactiveMenuItem({required IconData icon, required String title, required String subtitle, required VoidCallback onTap, required VoidCallback onDelete}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(10)),
                  child: Icon(icon, color: Colors.green[800], size: 20),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                      const SizedBox(height: 2),
                      Text(subtitle, style: TextStyle(fontSize: 12, color: subtitle.contains('Belum') ? Colors.orange : Colors.grey[600])),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                  onPressed: onDelete,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.edit, color: Colors.blue, size: 16),
              ],
            ),
          ),
          const Divider(height: 1, indent: 60),
        ],
      ),
    );
  }

  Widget _staticMenuItem(IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: Colors.grey[800], size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 18),
      onTap: onTap,
    );
  }
}
