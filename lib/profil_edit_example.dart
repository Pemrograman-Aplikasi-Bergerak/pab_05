import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import "profil_record.dart";
import 'app_drawer.dart';

class ProfilEditExample extends StatefulWidget {
  final ProfilRecord? initialValue;
  final ValueChanged<ProfilRecord> onChanged;

  const ProfilEditExample({
    super.key,
    this.initialValue,
    required this.onChanged,
  });

  @override
  State<ProfilEditExample> createState() => _ProfilEditExampleState();
}

class _ProfilEditExampleState extends State<ProfilEditExample> {
  final formKey = GlobalKey<FormState>();

  late final TextEditingController _namaController;
  late final TextEditingController _nimController;
  late final TextEditingController _prodiController;

  @override
  void initState() {
    super.initState();
    // Access the parent's passed value using 'widget.'
    _namaController = TextEditingController(
      text: widget.initialValue?.nama ?? '',
    );
    _nimController = TextEditingController(
      text: widget.initialValue?.nim ?? '',
    );
    _prodiController = TextEditingController(
      text: widget.initialValue?.prodi ?? '',
    );
  }

  void simpanData() {
    if (formKey.currentState!.validate()) {
      _notifyParent();
    }
  }

  void resetForm() {
    formKey.currentState!.reset();
    _namaController.clear();
    _nimController.clear();
    _prodiController.clear();

    _namaController.text = widget.initialValue?.nama ?? '';
    _nimController.text = widget.initialValue?.nim ?? '';
    _prodiController.text = widget.initialValue?.prodi ?? '';
  }

  void _notifyParent() {
    widget.onChanged((
      nama: _namaController.text,
      nim: _nimController.text,
      prodi: _prodiController.text,
    ));
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _prodiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profil')),
      drawer: AppDrawer(selectedIndex: 2),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 400,
          height: 400,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _namaController,
                    decoration: const InputDecoration(labelText: 'Nama'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama wajib diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    // 1. Show the numeric keyboard
                    keyboardType: TextInputType.number,

                    // 2. Prevent users from typing or pasting anything other than digits
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],

                    controller: _nimController,
                    decoration: const InputDecoration(labelText: 'NIM'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'NIM wajib diisi';
                      }

                      if (value.length != 10) {
                        return 'NIM harus berupa 10 karakter angka';
                      }

                      // Double-check with RegExp just in case
                      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return 'Only numbers are allowed';
                      }

                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    controller: _prodiController,
                    decoration: const InputDecoration(
                      labelText: 'Program studi',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Program studi wajib diisi';
                      }
                      return null;
                    },
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: .end,
                    spacing: 10,
                    children: [
                      ElevatedButton(
                        onPressed: simpanData,
                        child: const Text('Simpan'),
                      ),
                      TextButton(
                        onPressed: resetForm,
                        child: const Text('Reset'),
                      ),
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
