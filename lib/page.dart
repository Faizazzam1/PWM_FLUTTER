// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class PageInstrumentsFetchDelete extends StatefulWidget {
//   const PageInstrumentsFetchDelete({super.key});

//   @override
//   State<PageInstrumentsFetchDelete> createState() => _PageInstrumentsFetchDeleteState();
// }

// class _PageInstrumentsFetchDeleteState extends State<PageInstrumentsFetchDelete> {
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
//     );
//   }
// }
