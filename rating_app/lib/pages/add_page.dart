import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../database/db_helper.dart';

class AddPage extends StatefulWidget {
  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final nameController = TextEditingController();
  final commentController = TextEditingController();
  final DBHelper db = DBHelper();

  int selectedRating = 0;
  File? selectedImage;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  void showFullImage(File image) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: EdgeInsets.zero,
        child: InteractiveViewer(child: Image.file(image, fit: BoxFit.contain)),
      ),
    );
  }

  Widget buildStarInput() {
    return Row(
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < selectedRating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 30,
          ),
          onPressed: () {
            setState(() {
              selectedRating = index + 1;
            });
          },
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tambah Film / Anime')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Judul Film / Anime',
                prefixIcon: Icon(Icons.movie),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            Text('Cover'),
            SizedBox(height: 8),
            GestureDetector(
              onTap: selectedImage == null
                  ? pickImage
                  : () => showFullImage(selectedImage!),
              child: Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: selectedImage == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.image, size: 50),
                          Text('Pilih Cover'),
                        ],
                      )
                    : Image.file(selectedImage!, fit: BoxFit.contain),
              ),
            ),

            SizedBox(height: 16),
            Text('Rating'),
            buildStarInput(),

            SizedBox(height: 16),
            TextField(
              controller: commentController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Komentar',
                prefixIcon: Icon(Icons.comment),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: Text('Simpan'),
                onPressed: () async {
                  if (selectedImage == null || selectedRating == 0) return;

                  await db.insertRating({
                    'name': nameController.text,
                    'score': selectedRating,
                    'comment': commentController.text,
                    'cover': selectedImage!.path,
                  });

                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
