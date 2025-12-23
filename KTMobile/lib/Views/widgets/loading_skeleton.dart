import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';


class StudentDetailSkeleton extends StatelessWidget {
  const StudentDetailSkeleton({super.key});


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
              Container(width: 150, height: 40, color: Colors.white), // Logo
              const SizedBox(height: 20),
              Container(width: 200, height: 25, color: Colors.white), // Title
              const SizedBox(height: 30),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: AspectRatio(
                      aspectRatio: 3 / 4,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    flex: 7,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(width: double.infinity, height: 16, color: Colors.white),
                        const SizedBox(height: 15),
                        Container(width: 100, height: 14, color: Colors.white),
                        const SizedBox(height: 10),
                        Container(width: 80, height: 14, color: Colors.white),
                        const SizedBox(height: 10),
                        Container(width: 60, height: 14, color: Colors.white),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 20),
              Container(width: double.infinity, height: 12, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}


class StudentListItemSkeleton extends StatelessWidget {
  const StudentListItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    final imageSize = isLandscape ? screenWidth * 0.15 : screenWidth * 0.3;

    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        elevation: 0,
        child: Container(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Container(
                width: imageSize,
                height: imageSize,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: double.infinity, height: 18, color: Colors.white),
                    const SizedBox(height: 10),
                    Container(width: 150, height: 16, color: Colors.white),
                    const SizedBox(height: 5),
                    Container(width: 100, height: 16, color: Colors.white),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}