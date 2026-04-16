import 'package:flutter/material.dart';

class Page2 extends StatefulWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE5DD),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEDE5DD),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('images/profil.jpg'),
            ),

            const SizedBox(height: 10),

            const Text(
              "Ucup Gans",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Card About dengan warna kuning
            card(
              "About",
              "Saya adalah murid SMK Wikrama yang masih menduduki bangku kelas XI saat ini dalam menempuh pelajaran.",
              color: const Color.fromRGBO(252, 219, 138, 1),
            ),

            // Card History tetap putih
            card(
              "History",
              "Officia ullamco esse fugiat ipsum incididunt ad laboris. Fugiat consectetur minim velit aliqua enim officia do fugiat exercitation velit cillum. Aliqua do officia exercitation enim cillum velit ipsum minim excepteur ipsum. Et occaecat quis laborum dolor. Sit ut eiusmod aliqua ullamco excepteur consequat dolore. Reprehenderit do deserunt duis enim pariatur aute excepteur.",
            ),

            // Card Skill juga kuning
            card(
              "Skill",
              "HTML\nCSS\nJavascript",
              color: const Color.fromRGBO(252, 219, 138, 1),
            ),
          ],
        ),
      ),
    );
  }

  Widget card(String title, String isi, {Color color = Colors.white}) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(15),
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(isi),
        ],
      ),
    );
  }
}
