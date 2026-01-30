import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../database/db_helper.dart';

class EditPage extends StatefulWidget {
  final Map data;
  EditPage({required this.data});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  final DBHelper db = DBHelper();

  late TextEditingController nameController;
  late TextEditingController commentController;
  late int selectedRating;
  File? selectedImage;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.data['name']);
    commentController = TextEditingController(text: widget.data['comment']);
    selectedRating = widget.data['score'];
    selectedImage = widget.data['cover'] != null
        ? File(widget.data['cover'])
        : null;
  }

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

  Widget buildStars() {
    return Row(
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < selectedRating ? Icons.star : Icons.star_border,
            color: Colors.amber,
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
      appBar: AppBar(title: Text('Edit')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // COVER
            Stack(
              children: [
                GestureDetector(
                  onTap: selectedImage == null
                      ? null
                      : () => showFullImage(selectedImage!),
                  child: Container(
                    height: 250,
                    width: double.infinity,
                    color: Colors.black12,
                    child: selectedImage == null
                        ? Center(child: Text('No Cover'))
                        : Image.file(selectedImage!, fit: BoxFit.contain),
                  ),
                ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: FloatingActionButton.small(
                    heroTag: 'editCover',
                    onPressed: pickImage, // ✅ GANTI COVER
                    child: Icon(Icons.photo_camera),
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Judul',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 12),
            Text('Rating'),
            buildStars(),

            SizedBox(height: 12),
            TextField(
              controller: commentController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: Text('Update'),
                onPressed: () async {
                  await db.updateRating({
                    'name': nameController.text,
                    'score': selectedRating,
                    'comment': commentController.text,
                    'cover': selectedImage?.path, // ⬅️ PENTING
                  }, widget.data['id']);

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
