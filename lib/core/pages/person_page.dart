import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_card.dart';
import 'package:crud_app/core/widgets/cutom_textfield.dart';

class PersonPage extends StatefulWidget {
  const PersonPage({super.key});

  @override
  State<PersonPage> createState() => _PersonPageState();
}

class _PersonPageState extends State<PersonPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final List<Map<String, String>> _persons = [];

  int? _editingIndex; // لتحديد العنصر الذي يتم تعديله

  void _addOrUpdatePerson() {
    String name = _nameController.text.trim();
    String age = _ageController.text.trim();

    if (name.isEmpty || age.isEmpty) return;

    setState(() {
      if (_editingIndex == null) {
        // إضافة عنصر جديد
        _persons.add({'name': name, 'age': age});
      } else {
        // تحديث العنصر الحالي
        _persons[_editingIndex!] = {'name': name, 'age': age};
        _editingIndex = null;
      }
      _nameController.clear();
      _ageController.clear();
    });
  }

  void _editPerson(int index) {
    setState(() {
      _editingIndex = index;
      _nameController.text = _persons[index]['name']!;
      _ageController.text = _persons[index]['age']!;
    });
  }

  void _deletePerson(int index) {
    setState(() {
      _persons.removeAt(index);
      if (_editingIndex == index) _editingIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Person Page'),
        backgroundColor: AppColors.primaryPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomCard(
              child: Column(
                children: [
                  CustomTextField(
                    controller: _nameController,
                    hintText: 'Name',
                  ),
                  const SizedBox(height: 12),
                  CustomTextField(
                    controller: _ageController,
                    hintText: 'Age',
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    text: _editingIndex == null ? 'Add' : 'Update',
                    onPressed: _addOrUpdatePerson,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _persons.isEmpty
                  ? const Center(
                child: Text(
                  'No data yet',
                  style: TextStyle(color: AppColors.textWhite),
                ),
              )
                  : ListView.builder(
                itemCount: _persons.length,
                itemBuilder: (context, index) {
                  final person = _persons[index];
                  return Card(
                    color: Colors.grey[800],
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(
                        person['name']!,
                        style: const TextStyle(color: AppColors.textWhite),
                      ),
                      subtitle: Text(
                        'Age: ${person['age']}',
                        style: const TextStyle(color: AppColors.textGray),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: AppColors.accentPurple),
                            onPressed: () => _editPerson(index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: () => _deletePerson(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
