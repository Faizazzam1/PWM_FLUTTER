import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PageBuahInsert extends StatefulWidget {
  const PageBuahInsert({super.key});

  @override
  State<PageBuahInsert> createState() => _PageBuahInsertState();
}

class _PageBuahInsertState extends State<PageBuahInsert> {
  final SupabaseClient supabase = Supabase.instance.client;
  List<Map<String, dynamic>> buah = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBuah();
  }

  Future<void> fetchBuah() async {
    try {
      final response = await supabase.from('buah').select();
      setState(() {
        buah = List<Map<String, dynamic>>.from(response);
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Error fetching buah: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> deleteBuah(int id) async {
    try {
      await supabase.from('buah').delete().eq('id', id);
      setState(() {
        buah.removeWhere((item) => item['id'] == id);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Buah deleted successfully')),
      );
    } catch (e) {
      debugPrint('Error deleting buah: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to delete buah')));
    }
  }

  Future<void> addBuah(String name) async {
    try {
      int newId = 1;
      if (buah.isNotEmpty) {
        newId =
            buah.map((e) => e['id'] as int).reduce((a, b) => a > b ? a : b) + 1;
      }

      await supabase.from('buah').insert({'id': newId, 'name': name});

      fetchBuah();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Buah added successfully')));
    } catch (e) {
      debugPrint('Error adding buah: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to add buah')));
    }
  }

  void showAddDialog() {
    final TextEditingController nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Buah'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(labelText: 'Nama Buah'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.trim().isNotEmpty) {
                addBuah(nameController.text.trim());
                Navigator.pop(context);
              }
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? email = supabase.auth.currentUser?.email;

    return Scaffold(
      appBar: AppBar(title: Text(email ?? 'Daftar Buah')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : buah.isEmpty
          ? const Center(child: Text('Tidak ada data buah'))
          : ListView.builder(
              itemCount: buah.length,
              itemBuilder: (context, index) {
                final item = buah[index];
                return ListTile(
                  leading: CircleAvatar(child: Text(item['id'].toString())),
                  title: Text(item['name']),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      deleteBuah(item['id']);
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
