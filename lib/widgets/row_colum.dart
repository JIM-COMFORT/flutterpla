
import 'package:material_ui/material_ui.dart';

class Row_Column extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    var wid = MediaQuery.of(context).size.width;
    var hei = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text('Rows and Column'),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 241, 149, 12),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          )
        ),
      ),
      body: Container(
              height: hei,
              width: wid,
              color: Colors.green,
        child: Row(
          children: [
            Container(
              color: Colors.pink,
              height: 39,
              width: 60,
            ),
            Container(
              height: 30,
              width: 40,
              color: Colors.orange,
            )
          ],
        )
      ),
    );
  }
}