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
  ];
  void nextWidget() {
    setState(() {
      currentIndex = (currentIndex + 1) % MyWidgets.length;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        title: Text("Content Manager"),
      ),
      body: Center(
        child: MyWidgets[currentIndex],

      ),
      floatingActionButton: FloatingActionButton(
        onPressed: nextWidget,
        tooltip: 'Next Widget',
        backgroundColor: Colors.red,

        child: Icon(Icons.navigate_next, color: Colors.white,),
      ),
    );
  }




}
class firstWidget extends StatelessWidget {
  const firstWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("This is First Widget", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        Text("I am a column widget", style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: Colors.grey)),
        SizedBox(height: 20),
        Text("We are placed on the top of each other", style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: Colors.grey)),
        SizedBox(height: 20),

        ElevatedButton(
          onPressed: () {},
          child: Text("Click Me, Anyways I can't do anything!"),
        ),
      ],
    );
  }
}
class secondWidget extends StatelessWidget {
  const secondWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(width: 20), // spacing at start
          Text("I am a Row\n, Second Widget", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          SizedBox(width: 20),
          Container(
            width: 160,
            height: 120,
            color: Colors.blue,
            child: Center(child: Text("A Hello from Box 1",
                style: TextStyle(
                    color: Colors.white)
            )
            ),
          ),
          SizedBox(width: 20),
          Container(
            width: 160,
            height: 120,
            color: Colors.green,
            child: Center(child: Text("A Greeting from Box 2",
                style: TextStyle(color: Colors.white))),
          ),
          SizedBox(width: 20),
          Container(
            width: 160,
            height: 120,
            color: Colors.orange,
            child: Center(child: Text("A Good bye! from Box 3",
                style: TextStyle(color: Colors.white))),
          ),
          SizedBox(width: 20),
        ],
      ),
    );
  }
}
class thirdWidget extends StatelessWidget {
  const thirdWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Container(
        color: Colors.purple.shade200,
        child: Center(
          child: Text(
            "This 3rd widget has padding of 30 all around! ",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
class fourthWidget extends StatelessWidget {
  const fourthWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(   // 👈 using Margin + Container
      margin: const EdgeInsets.all(40.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.teal,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Fourth Widget: Container with margin & padding", style:
          TextStyle(fontSize: 18, color: Colors.white)),
          SizedBox(height: 20),
          Icon(Icons.star, size: 50, color: Colors.yellow),
          SizedBox(height: 20),
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(

              child:
                Text("I am inside a container!", textAlign: TextAlign.center )
            )
          )
        ],
      ),
    );
  }
}
class fifthWidget extends StatelessWidget {
  const fifthWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(   // 👈 mixing widgets
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Fifth Widget", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {},
            child: Text("I am a TextButton"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: Text("I am an ElevatedButton"),
          ),
        ],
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


