import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class SendComplaintScreen extends StatefulWidget {
  const SendComplaintScreen({super.key});

  @override
  State<SendComplaintScreen> createState() => _SendComplaintScreenState();
}

class _SendComplaintScreenState extends State<SendComplaintScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController detailsController = TextEditingController();

  final List<String> _complaintTypes = [
    "المكابح ",
    "المكابح ",
    "المكابح ",
  ];
  String? _selectedComplaint;

  final ImagePicker _picker = ImagePicker();
  List<XFile> _selectedImages = [];

  Future<void> _pickImages() async {
    try {
      final List<XFile> pickedFiles = await _picker.pickMultiImage();
      if (pickedFiles.isNotEmpty) {
        setState(() {
          _selectedImages.addAll(pickedFiles);
        });
      }
    } catch (e) {
      debugPrint("Error picking images: $e");
    }
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFloatingLabelInput(
                        label: "عنوان الشكوى",
                        child: _buildTextField(titleController),
                      ),
                      const SizedBox(height: 24),
                      _buildFloatingLabelInput(
                        label: "اختر المشكلة",
                        child: _buildDropdown(),
                      ),
                      const SizedBox(height: 24),
                      _buildFloatingLabelInput(
                        label: "تفاصيل الشكوى",
                        child: _buildTextArea(
                            detailsController, "اكتب شكواك بالتفصيل هنا"),
                      ),
                      const SizedBox(height: 24),
                      GestureDetector(
                        onTap: _pickImages,
                        child: CustomPaint(
                          painter: DashedRectPainter(
                              color: const Color(0xFF26A9E0),
                              strokeWidth: 1.0,
                              gap: 5.0),
                          child: Container(
                            width: double.infinity,
                            height: 140,
                            padding: const EdgeInsets.all(10),
                            child: _selectedImages.isEmpty
                                ? _buildEmptyUploadState()
                                : _buildSelectedImagesList(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            debugPrint(
                                "عدد الصور المختارة: ${_selectedImages.length}");
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF26A9E0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "إرسال",
                            style: TextStyle(
                              fontFamily: "Norsal",
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyUploadState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF26A9E0),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.file_upload_outlined, color: Colors.white),
        ),
        const SizedBox(height: 12),
        const Text(
          "قم برفع الصور هنا",
          style: TextStyle(
            fontFamily: "Norsal",
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF58667E),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "JPG, JPEG, PNG اقل من 3 ميجا",
          style: TextStyle(
            fontFamily: "Norsal",
            fontSize: 12,
            color: Color(0xFFA0A4A8),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectedImagesList() {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: _selectedImages.length,
      separatorBuilder: (context, index) => const SizedBox(width: 10),
      itemBuilder: (context, index) {
        return Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              width: 100,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: FileImage(File(_selectedImages[index].path)),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => _removeImage(index),
              child: Container(
                margin: const EdgeInsets.all(4),
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, size: 14, color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const SizedBox(
            width: double.infinity,
            child: Text(
              "إرسال شكوى او استفسار",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: "Norsal",
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF030712)),
            ),
          ),
          Positioned(
            right: 0,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: const Color(0xFFF2F2F2), width: 1)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset("assets/images/arrow_r.png"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingLabelInput(
      {required String label, required Widget child}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: -10,
          right: 20,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.white,
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: "Norsal",
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8286AB),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(TextEditingController controller) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFF2F2F2)),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        style: const TextStyle(
            fontFamily: "Norsal", fontSize: 14, fontWeight: FontWeight.w600),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFF2F2F2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedComplaint,
          isExpanded: true,
          hint: const Text(
            "حدد نوع المشكلة",
            style: TextStyle(
                fontFamily: "Norsal", fontSize: 14, color: Color(0xFFC4C4C4)),
          ),
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFFC4C4C4)),
          items: _complaintTypes.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(
                  fontFamily: "Norsal",
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF8286AB),
                ),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedComplaint = newValue;
            });
          },
        ),
      ),
    );
  }

  Widget _buildTextArea(TextEditingController controller, String hint) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF2F2F2)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: TextField(
        controller: controller,
        maxLines: 5,
        textAlign: TextAlign.right,
        style: const TextStyle(
            fontFamily: "Norsal", fontSize: 14, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFFA0A4A8), fontSize: 12),
          suffixIcon: const Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.edit_note, color: Color(0xFFC4C4C4), size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class DashedRectPainter extends CustomPainter {
  final double strokeWidth;
  final Color color;
  final double gap;

  DashedRectPainter(
      {this.strokeWidth = 1.0, this.color = Colors.black, this.gap = 5.0});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    Path path = Path();
    path.addRRect(RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(20),
    ));

    Path dashPath = Path();
    double dashWidth = 5.0;
    double distance = 0.0;

    for (PathMetric pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        dashPath.addPath(
          pathMetric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + gap;
      }
    }
    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
