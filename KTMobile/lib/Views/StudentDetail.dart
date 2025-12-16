import 'package:flutter/material.dart';
import '../Models/StudentModel.dart';

class StudentDetail extends StatelessWidget {
  final StudentModel student;

  const StudentDetail({
    Key? key,
    required this.student,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandscape = size.width > size.height;
    final double cardMaxWidth =
    isLandscape ? size.width * 0.65 : size.width * 0.95;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Chi Tiết Sinh Viên',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0D47A1),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: cardMaxWidth),
            child: Card(
              elevation: 8,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final double parentWidth = constraints.maxWidth;
                      final double baseFontSize =
                      (parentWidth * 0.035).clamp(12.0, 16.0);

                      return Padding(
                        padding:
                        const EdgeInsets.fromLTRB(16, 20, 16, 0),
                        child: Column(
                          children: [
                            _buildHeader(parentWidth),
                            SizedBox(height: parentWidth * 0.02),
                            Text(
                              'THẺ SINH VIÊN',
                              style: TextStyle(
                                fontSize: baseFontSize * 1.6,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF0D47A1),
                              ),
                            ),
                            SizedBox(height: parentWidth * 0.04),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 20,
                                  child: AspectRatio(
                                    aspectRatio: 3 / 4,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.circular(4),
                                        border: Border.all(
                                            color: Colors.grey[300]!),
                                      ),
                                      child: ClipRRect(
                                        borderRadius:
                                        BorderRadius.circular(4),
                                        child: Image.asset(
                                          student.img,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (_, __, ___) => Container(
                                            color: Colors.grey[200],
                                            child: Icon(Icons.person,
                                                size:
                                                parentWidth * 0.1),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: parentWidth * 0.04),
                                Expanded(
                                  flex: 72,
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      _buildLabelValueRow(
                                        "Họ tên:",
                                        student.name.toUpperCase(),
                                        isBoldValue: true,
                                        valueColor:
                                        const Color(0xFF0D47A1),
                                        fontSize: baseFontSize,
                                      ),
                                      SizedBox(
                                          height: parentWidth * 0.02),
                                      Row(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            flex: 65,
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .start,
                                              children: [
                                                _buildLabelValueRow(
                                                  "Ngày sinh:",
                                                  _formatDate(
                                                      student.dob),
                                                  fontSize:
                                                  baseFontSize,
                                                ),
                                                SizedBox(
                                                    height:
                                                    parentWidth *
                                                        0.015),
                                                _buildLabelValueRow(
                                                  "MSSV:",
                                                  student.id,
                                                  fontSize:
                                                  baseFontSize,
                                                ),
                                                SizedBox(
                                                    height:
                                                    parentWidth *
                                                        0.015),
                                                _buildLabelValueRow(
                                                  "Khóa:",
                                                  student.course,
                                                  fontSize:
                                                  baseFontSize,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            flex: 28,
                                            child: AspectRatio(
                                              aspectRatio: 1,
                                              child: Image.asset(
                                                'assets/qrcode1.jpg',
                                                fit: BoxFit.contain,
                                                errorBuilder: (_, __,
                                                    ___) =>
                                                    Icon(Icons.qr_code_2,
                                                        size:
                                                        parentWidth *
                                                            0.1),
                                              ),
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: parentWidth * 0.05),
                          ],
                        ),
                      );
                    },
                  ),
                  SizedBox(
                    height: 12,
                    child: Row(
                      children: [
                        Expanded(
                            flex: 6,
                            child: Container(
                                color:
                                const Color(0xFF0D47A1))),
                        Expanded(
                            flex: 4,
                            child: Container(
                                color:
                                const Color(0xFFFF0000))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(double parentWidth) {
    return SizedBox(
      width: parentWidth * 0.8,
      child: Image.asset(
        'assets/logo.jpg',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
        const Icon(Icons.broken_image, color: Colors.grey),
      ),
    );
  }

  Widget _buildLabelValueRow(
      String label,
      String value, {
        bool isBoldValue = false,
        Color? valueColor,
        required double fontSize,
      }) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
            fontSize: fontSize,
            color: Colors.black87,
            height: 1.3),
        children: [
          TextSpan(
            text: "$label ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D47A1),
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              fontWeight:
              isBoldValue ? FontWeight.bold : FontWeight.normal,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dob) {
    try {
      final parts = dob.split('-');
      if (parts.length == 3) {
        return '${parts[2]}/${parts[1]}/${parts[0]}';
      }
    } catch (_) {}
    return dob;
  }
}
