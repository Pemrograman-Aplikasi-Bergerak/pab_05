import 'package:material_ui/material_ui.dart';

import 'app_drawer.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int jumlah = 0;

  void tambah() {
    setState(() {
      jumlah++;
    });
  }

  void kurang() {
    setState(() {
      jumlah--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      drawer: AppDrawer(selectedIndex: 3),
      body: Center(
        child: SizedBox(
          width: 300,
          height: 300,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: .max,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    Text('Jumlah: $jumlah'),
                    ElevatedButton(
                      onPressed: tambah,
                      child: const Text('Tambah'),
                    ),
                    ElevatedButton(
                      onPressed: kurang,
                      child: const Text('Kurang'),
                    ),
                    ElevatedButton(onPressed: tambah, child: const Text('Add')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
