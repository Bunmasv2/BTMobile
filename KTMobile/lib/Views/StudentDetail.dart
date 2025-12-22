import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../Models/StudentModel.dart';

// Import 2 file widget vừa tách
import 'widgets/loading_skeleton.dart';
import 'widgets/real_info_card.dart';

class StudentDetail extends StatefulWidget {
  final StudentModel student;

  const StudentDetail({
    Key? key,
    required this.student,
  }) : super(key: key);

  @override
  State<StudentDetail> createState() => _StudentDetailState();
}

class _StudentDetailState extends State<StudentDetail> {
  bool _isLoading = true;
  String _appVersion = "";

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // 1. Giả lập delay 2 giây
    await Future.delayed(const Duration(seconds: 4));

    // 2. Lấy version
    final packageInfo = await PackageInfo.fromPlatform();

    if (mounted) {
      setState(() {
        _appVersion = "${packageInfo.version} (${packageInfo.buildNumber})";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandscape = size.width > size.height;
    final double cardMaxWidth = isLandscape ? size.width * 0.65 : size.width * 0.95;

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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: cardMaxWidth),
                child: _isLoading
                    ? const LoadingSkeleton() // Widget từ file loading_skeleton.dart
                    : RealInfoCard(student: widget.student), // Widget từ file real_info_card.dart
              ),

              const SizedBox(height: 20),

              // Hiển thị Version
              Text(
                _isLoading ? "Đang tải dữ liệu..." : "Version: $_appVersion",
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}