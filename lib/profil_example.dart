import 'package:material_ui/material_ui.dart';

import 'profil_record.dart';
import 'app_drawer.dart';

class ProfilExample extends StatelessWidget {
  final ProfilRecord? record;

  const ProfilExample({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      drawer: AppDrawer(selectedIndex: 1),
      body: Center(
        child: Card(
          elevation: 10,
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
                    // mainAxisSize: .max,
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        child: Icon(Icons.person, size: 50),
                      ),
                      SizedBox(height: 20),
                      Text(
                        record?.nama ?? "-",
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        'NIM ${record?.nim ?? "-"}',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      Text(
                        'Program Studi ${record?.prodi ?? "-"}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: .end,
                    mainAxisSize: .max,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      const SizedBox(width: 8),
                      TextButton(
                        child: const Text('Edit'),
                        onPressed: () {
                          Navigator.pushNamed(context, "/profil_edit");
                        },
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
