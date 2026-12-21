import 'package:material_ui/material_ui.dart';

class Container_Sized extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cash App'),
        centerTitle: true, // Centers the title on both Android and iOS
        backgroundColor: Color.fromARGB(255, 241, 149, 12), // Bar background color
        foregroundColor: Colors.white, // Default color for title text and icons
        elevation: 14, // Shadow depth below the bar (use 0 for a flat look)
        shadowColor: Colors.black54,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(16), // Rounded bottom corners
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
              onPressed: (){},
              icon: const Icon(Icons.settings)),
        ],
      ),
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.amber,
           borderRadius: .circular(20),
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                spreadRadius: 2
              )
            ],
          ),
          width: 300,
          height: 203,

          child: Center(child: Text('Uli Nzinga?', style: TextStyle(fontSize: 39, fontWeight: FontWeight.w500),)),
        ),
      ),
    );
  }
}
