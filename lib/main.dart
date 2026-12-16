import 'package:material_ui/material_ui.dart';

import 'app_drawer.dart';
import 'profil_record.dart';
import 'profil_example.dart';
import 'profil_edit_example.dart';
import 'counter.dart';

void main() => runApp(const MyAppExamples());
// void main() => runApp(const MyApp());

class MyAppExamples extends StatefulWidget {
  const MyAppExamples({super.key});

  @override
  State<MyAppExamples> createState() => _MyAppExamplesState();
}

class _MyAppExamplesState extends State<MyAppExamples> {
  ProfilRecord? _record;

  void onProfilChanged(ProfilRecord data) {
    setState(() {
      _record = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PAB 03',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      // initialRoute: '/home',
      routes: {
        '/': (context) => const HomePage(),
        '/profil_example': (context) => ProfilExample(record: _record),
        '/profil_edit': (context) => ProfilEditExample(
          initialValue: _record,
          onChanged: (data) {
            onProfilChanged(data);
            Navigator.pushNamed(context, "/profil_example");
          },
        ),
        '/counter': (context) => CounterPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      drawer: const AppDrawer(selectedIndex: 0),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('PAB Pertemuan 04', style: TextStyle(fontSize: 20)),
            Text(
              'Gunakan menu navigasi untuk melihat contoh',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
