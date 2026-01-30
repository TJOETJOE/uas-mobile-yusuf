import 'dart:io';
import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import 'edit_page.dart';

class DetailPage extends StatelessWidget {
  final Map data;
  DetailPage({required this.data});

  final DBHelper db = DBHelper();

  Widget buildStars(int rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
        );
      }),
    );
  }

  void showFullImage(BuildContext context, String path) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: EdgeInsets.zero,
        child: InteractiveViewer(
          child: Image.file(File(path), fit: BoxFit.contain),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(data['name']),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EditPage(data: data)),
              );
              Navigator.pop(context);
            },
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () async {
              await db.deleteRating(data['id']);
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // COVER BESAR
          GestureDetector(
            onTap: () => showFullImage(context, data['cover']),
            child: Container(
              height: 320,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(File(data['cover']), fit: BoxFit.contain),
              ),
            ),
          ),

          SizedBox(height: 16),

          // TITLE
          Text(
            data['name'],
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 8),

          // RATING
          buildStars(data['score']),

          SizedBox(height: 16),

          // DESKRIPSI / KOMENTAR
          Text(
            'Deskripsi',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          Text(data['comment'], style: TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}
