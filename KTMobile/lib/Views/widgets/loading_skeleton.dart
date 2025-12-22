import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingSkeleton extends StatelessWidget {
  const LoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1. Logo Skeleton
              Container(width: 150, height: 40, color: Colors.red),
              const SizedBox(height: 20),

              // 2. Title Skeleton (THẺ SINH VIÊN)
              Container(width: 200, height: 25, color: Colors.red),
              const SizedBox(height: 30),

              // 3. Body Skeleton
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ảnh chân dung
                  Expanded(
                    flex: 3,
                    child: AspectRatio(
                      aspectRatio: 3 / 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  // Thông tin bên phải
                  Expanded(
                    flex: 7,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(width: double.infinity, height: 16, color: Colors.red), // Tên
                        const SizedBox(height: 15),
                        Container(width: 100, height: 14, color: Colors.red), // Ngày sinh
                        const SizedBox(height: 10),
                        Container(width: 80, height: 14, color: Colors.red), // MSSV
                        const SizedBox(height: 10),
                        Container(width: 60, height: 14, color: Colors.red), // Khóa
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 20),
              // Vạch màu dưới cùng
              Container(width: double.infinity, height: 12, color: Colors.red),
            ],
          ),
        ),
      ),
    );
  }
}