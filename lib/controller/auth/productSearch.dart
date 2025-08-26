import 'package:flutter/material.dart';

class ProductSearch extends SearchDelegate<String> {
  // واجهة شريط البحث العلوي مع أيقونة الرجوع
  @override
  Widget buildLeading(BuildContext context) => IconButton(
    icon: Icon(Icons.arrow_back),
    onPressed: () => close(context, ''), // يغلق شاشة البحث عند الضغط
  );

  // واجهة الشريط السفلي
  @override
  PreferredSizeWidget buildBottom(BuildContext context) {
    return const PreferredSize(
      preferredSize: Size.fromHeight(56.0),
      child: Text('Bottom Content'),
    );
  }

  // بناء قائمة الاقتراحات أثناء الكتابة
  @override
  Widget buildSuggestions(BuildContext context) => const Text('Suggestions appear here');

  // بناء قائمة نتائج البحث
  @override
  Widget buildResults(BuildContext context) => const Text('Results appear here');

  // واجهة إجراءات الشريط العلوي (إزالة النص)
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () => query = '', // يمسح النص المكتوب
      ),
    ];
  }
}
 //////////////////////////////////////////////////import 'package:flutter/material.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text("Product Search Example"),
//           actions: [
//             IconButton(
//               icon: Icon(Icons.search),
//               onPressed: () {
//                 showSearch(
//                   context: context