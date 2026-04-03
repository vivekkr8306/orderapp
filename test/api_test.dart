// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// Future<void> main() async {
//   final url = Uri.parse('https://dummyjson.com/products');
//
//   try {
//     final response = await http.get(url);
//
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//
//       print("✅ API FETCH SUCCESS\n");
//
//       for (var product in data['products']) {
//         print(product['title']);
//       }
//     } else {
//       print("❌ Failed: ${response.statusCode}");
//     }
//   } catch (e) {
//     print("⚠️ Error: $e");
//   }
// }