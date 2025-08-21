import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path/path.dart' as path;

class UploadBox extends StatefulWidget {
  final String title;
  final Function(File file) onFileSelected;

  UploadBox({required this.title, required this.onFileSelected});

  @override
  _UploadBoxState createState() => _UploadBoxState();
}

class _UploadBoxState extends State<UploadBox> {
  File? selectedFile;
  String? fileName;

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      setState(() {
        selectedFile = file;
        fileName = path.basename(file.path);
      });

      widget.onFileSelected(file); // Send file to parent
    }
  }

  Widget _buildPreview() {
    if (selectedFile == null) return SizedBox.shrink();

    if (fileName!.toLowerCase().endsWith('.pdf')) {
      return Column(
        children: [
          Icon(Icons.picture_as_pdf, size: 60, color: Colors.red),
          Text(fileName!, style: TextStyle(fontSize: 12)),
        ],
      );
    } else {
      return Column(
        children: [
          Image.file(selectedFile!, width: 100, height: 100, fit: BoxFit.cover),
          Text(fileName!, style: TextStyle(fontSize: 12)),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.green.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(widget.title,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 10)),
          SizedBox(height: 4),
          Text("Document size has to be less than 5 MB",
              style: TextStyle(fontSize: 8, color: Colors.grey[600])),
          SizedBox(height: 10),

          // Upload or Re-upload button
          ElevatedButton.icon(
            onPressed: _pickFile,
            icon: Icon(Icons.upload_file),
            label: Text(
              selectedFile == null ? "Upload IMG or PDF" : "Re-upload File",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 8),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade200,
              foregroundColor: Colors.black,
              elevation: 0,
            ),
          ),

          SizedBox(height: 8),
          _buildPreview(),

          // View file button
          if (selectedFile != null)
            TextButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShowFilePage(file: selectedFile!),
                  ),
                );
              },
              icon: Icon(Icons.visibility, size: 16),
              label: Text(
                "View File",
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
              ),
            ),
        ],
      ),
    );
  }
}



class ShowFilePage extends StatelessWidget {
  final File file;


  const ShowFilePage({
    required this.file,

  });

  @override
  Widget build(BuildContext context) {
    final isPDF = file.path.toLowerCase().endsWith('.pdf');
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
        appBar: AppBar(
        leading: IconButton(
        icon: Icon(Icons.arrow_back_rounded),
    onPressed: () => Navigator.pop(context),
    ),
    title: Text(
    'Document Preview',
    style: TextStyle(
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    ),
    ),
    centerTitle: true,
    elevation: 2,
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
    bottom: Radius.circular(12),
    ),
    ),
        ),
    body: Column(
    children: [
    Expanded(
    child: Container(
    margin: EdgeInsets.all(16),
    decoration: BoxDecoration(
    color: isDarkMode ? Colors.grey[900] : Colors.grey[100],
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
    BoxShadow(
    color: Colors.black.withOpacity(0.1),
    blurRadius: 8,
    offset: Offset(0, 4),
    ),
    ],
    ),
    child: ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: isPDF
    ? PDFView(
    filePath: file.path,
    enableSwipe: true,
    swipeHorizontal: true,
    autoSpacing: true,
    pageFling: true,
    onRender: (_pages) => print('PDF Rendered'),
    onError: (error) => print(error.toString()),
    onPageError: (page, error) =>
    print('Error on page $page: ${error.toString()}'),
    )
        : Center(
    child: Image.file(
    file,
    fit: BoxFit.contain,
    ),
    ),
    ),
    ),
    ),
    Padding(
    padding: const EdgeInsets.all(16.0),
    child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
    _buildActionButton(
    context: context,
    text: 'Remove',
    icon: Icons.delete_outline,
    isPrimary: false,
    isDestructive: true,
    onPressed: (){
      Navigator.pop(context);
    },
    ),
    _buildActionButton(
    context: context,
    text: 'OK',
    icon: Icons.check_rounded,
    isPrimary: true,
    onPressed: (){
      Navigator.pop(context);
    },
    ),
    ],
    ),
    ),
    ],
    ),
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required String text,
    required IconData icon,
    required bool isPrimary,
    bool isDestructive = false,
    required VoidCallback onPressed,
  }) {
    final theme = Theme.of(context);

    Color? backgroundColor;
    Color? foregroundColor;

    if (isDestructive) {
      backgroundColor = theme.colorScheme.error.withOpacity(0.1);
      foregroundColor = theme.colorScheme.error;
    } else if (isPrimary) {
      backgroundColor = theme.primaryColor;
      foregroundColor = theme.colorScheme.onPrimary;
    } else {
      backgroundColor = theme.colorScheme.surface;
      foregroundColor = theme.colorScheme.onSurface;
    }

    return SizedBox(
      width: 140,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          foregroundColor: foregroundColor,
          backgroundColor: backgroundColor,
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: isPrimary || isDestructive
                ? BorderSide.none
                : BorderSide(color: theme.dividerColor),
          ),
          elevation: isPrimary ? 2 : 0,
          shadowColor: Colors.black.withOpacity(0.2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20),
            SizedBox(width: 8),
            Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
