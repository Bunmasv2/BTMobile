import 'package:flutter/material.dart';
import '../Models/StudentModel.dart';

class SlideComponent extends StatelessWidget {
  final List<StudentModel> StudentList;

  const SlideComponent({
    super.key,
    required this.StudentList,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: StudentList.length,
        separatorBuilder: (_, __) => const SizedBox(width: 5),
        itemBuilder: (context, index) {
          final student = StudentList[index];

          return Container(
            width: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.black26),
              image: DecorationImage(
                image: AssetImage(student.img),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}