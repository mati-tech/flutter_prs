import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Content Changer',
      theme: ThemeData(
        primarySwatch: Colors.lightBlue
      ),
      home: ContentManager(),
    );
  }
}
class ContentManager extends StatefulWidget {
  const ContentManager({super.key});


  @override
  State<ContentManager> createState() => _ContentManagerState();
}

class _ContentManagerState extends State<ContentManager> {
  int currentIndex = 0;

  List<Widget> MyWidgets = [
    firstWidget(),
    secondWidget(),
    thirdWidget(),
    fourthWidget(),
    fifthWidget(),
  ]
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Content Manager"),
      ),
      body: Center(
        child: ,
      ),

    );
  }
}

// class myhomePage extends StatefulWidget {
//   const myhomePage({super.key});
//   @override
//   State<myhomePage> createState() => _myhomePageState();
// }
//
// class _myhomePageState extends State<myhomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("my app"),
//         backgroundColor: Colors.red,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("Aziz Matiullah",
//               style: TextStyle(fontSize: 56),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Widget homepage() {
//   return Scaffold(
//     body: SingleChildScrollView(
//         child: Center(
//       child: Column(
//
//         mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.end,
//         children : [
//           Text(
//             "Mati",
//             style: TextStyle(
//                 fontSize: 45,
//                 fontWeight: FontWeight.bold
//             ),
//           ),
//           ElevatedButton(
//               onPressed: () {},
//               child: Text(
//                   "Elevated Button"
//               ),
//               style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green
//               )
//           ),
//           TextButton(onPressed: () {}, child: Text("Text Button")),
//           IconButton(onPressed: () {}, icon: Icon(Icons.add)),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children : [
//             Text(
//               "Mati",
//               style: TextStyle(
//                   fontSize: 45,
//                   fontWeight: FontWeight.bold
//               ),
//             ),
//             ElevatedButton(
//                 onPressed: () {},
//                 child: Text(
//                     "Elevated Button"
//                 ),
//                 style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green
//                 )
//             ),
//             TextButton(onPressed: () {}, child: Text("Text Button")),
//             IconButton(onPressed: () {}, icon: Icon(Icons.add)),
//             ]
//           ),
//         Row(
//             children: <Widget>[
//             Expanded(
//             child: Text('First Text', textAlign: TextAlign. center)
//             ),
//             Expanded(
//             child: Text('Second Text', textAlign: TextAlign. center)
//             ),
//             SizedBox(
//               width: 200,
//               height: 300,
//               child: Card(
//
//                 child: Padding(
//                     padding: EdgeInsetsGeometry.all(16.0),
//                     child: Text("hey world")),
//               ),
//             ),
//             Expanded(
//             child: FittedBox(
//               child: FlutterLogo()
//                )
//             ),
//           ]
//
//
//       ),
//           Container(
//             margin: EdgeInsetsGeometry.all(16.0),
//             width: 300,
//             height: 300,
//             color: Colors.red,
//           )
//       ]
//       )
//       )
//   )
//   );
// }


