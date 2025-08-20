// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class PageInstrumentsInsert extends StatefulWidget {
//   const PageInstrumentsInsert({super.key});

//   @override
//   State<PageInstrumentsInsert> createState() => _PageInstrumentsInsertState();
// }

// class _PageInstrumentsInsertState extends State<PageInstrumentsInsert> {
//   final SupabaseClient supabase = Supabase.instance.client;
//   List<Map<String, dynamic>> instruments = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchInstruments();
//   }

//   Future<void> fetchInstruments() async {
//     try {
//       final response = await supabase.from('instruments').select();
//       setState(() {
//         instruments = List<Map<String, dynamic>>.from(response);
//         isLoading = false;
//       });
//     } catch (e) {
//       debugPrint('Error fetching instruments: $e');
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   Future<void> deleteInstrument(int id) async {
//     try {
//       await supabase.from('instruments').delete().eq('id', id);
//       setState(() {
//         instruments.removeWhere((item) => item['id'] == id);
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Instrument deleted successfully')),
//       );
//     } catch (e) {
//       debugPrint('Error deleting instrument: $e');
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Failed to delete instrument')),
//       );
//     }
//   }

//   Future<void> addInstrument(String name) async {
//     try {
//       // Cari id baru (id terbesar + 1)
//       int newId = 1;
//       if (instruments.isNotEmpty) {
//         newId =
//             instruments
//                 .map((e) => e['id'] as int)
//                 .reduce((a, b) => a > b ? a : b) +
//             1;
//       }

//       await supabase.from('instruments').insert({'id': newId, 'name': name});

//       // Refresh list
//       fetchInstruments();

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Instrument added successfully')),
//       );
//     } catch (e) {
//       debugPrint('Error adding instrument: $e');
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Failed to add instrument')));
//     }
//   }

//   void showAddDialog() {
//     final TextEditingController nameController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Add Instrument'),
//         content: TextField(
//           controller: nameController,
//           decoration: const InputDecoration(labelText: 'Instrument Name'),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               if (nameController.text.trim().isNotEmpty) {
//                 addInstrument(nameController.text.trim());
//                 Navigator.pop(context);
//               }
//             },
//             child: const Text('Add'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Instruments')),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : instruments.isEmpty
//           ? const Center(child: Text('No data found'))
//           : ListView.builder(
//               itemCount: instruments.length,
//               itemBuilder: (context, index) {
//                 final item = instruments[index];
//                 return ListTile(
//                   leading: CircleAvatar(child: Text(item['id'].toString())),
//                   title: Text(item['name']),
//                   trailing: IconButton(
//                     icon: const Icon(Icons.delete, color: Colors.red),
//                     onPressed: () {
//                       deleteInstrument(item['id']);
//                     },
//                   ),
//                 );
//               },
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: showAddDialog,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
