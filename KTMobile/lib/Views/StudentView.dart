import 'package:flutter/material.dart';
import '../Models/StudentModel.dart';
import 'StudentDetail.dart';
import '../Components/ButtonBarItemComponent.dart';

final List<Map<String, dynamic>> students = [
  {
    "id": "2280601608",
    "name": "Bành Tuấn Kiệt",
    "classCode": "22DTHC6",
    "score": "8.5",
    "img": "assets/2280601608.jpg",
    "dob": "2004-05-18",
    "course": "K22"
  },
  {
    "id": "2280600213",
    "name": "Nguyễn Nguyễn Thái Bảo",
    "classCode": "22DTHC6",
    "score": "9.0",
    "img": "assets/2280600213.jpg",
    "dob": "2004-09-02",
    "course": "K22"
  },
  {
    "id": "2280601387",
    "name": "Dương Phúc Khang",
    "classCode": "22DTHC6",
    "score": "7.8",
    "img": "assets/2280601387.jpg",
    "dob": "2004-12-11",
    "course": "K22"
  },
  {
    "id": "2280600642",
    "name": "Trần Đạt",
    "classCode": "22DTHC6",
    "score": "8.2",
    "img": "assets/2280600642.jpg",
    "dob": "2004-03-27",
    "course": "K22"
  },
];

class StudentView extends StatelessWidget {
  List<StudentModel> StudentList;

  StudentView({super.key})
      : StudentList = students.map((item) {
    return StudentModel(
      item['id']?.toString() ?? '',
      item['name']?.toString() ?? '',
      item['classCode']?.toString() ?? '',
      item['score']?.toString() ?? '',
      item['img']?.toString() ?? '',
      item['dob']?.toString() ?? '',
      item['course']?.toString() ?? '',
    );
  }).toList();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("Danh sách sinh viên", style: TextStyle(color: Colors.white)),
      ),

      body: ListView.builder(
          padding: EdgeInsets.all(10),
          itemCount: StudentList.length,
          itemBuilder: (context, index) {
            final student = StudentList[index];

            final screenWidth = MediaQuery.of(context).size.width;
            final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
            final imageSize = isLandscape ? screenWidth * 0.15 : screenWidth * 0.3;

            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StudentDetail(student: student),
                  ),
                );
              },
              child: Card(
                margin: EdgeInsets.symmetric(vertical: 8),
                elevation: 3,
                child: Container(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          student.img,
                          width: imageSize,
                          height: imageSize,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: imageSize,
                              height: imageSize,
                              color: Colors.grey[300],
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.broken_image, color: Colors.grey),
                                  Text("Lỗi ảnh", style: TextStyle(fontSize: 10)),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Họ tên: ${student.name}",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            SizedBox(height: 6),
                            Text("Lớp: ${student.classCode}",
                                style:
                                TextStyle(fontSize: 16, color: Colors.black54)),
                            Text("Điểm: ${student.score}",
                                style:
                                TextStyle(fontSize: 16, color: Colors.black54)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
      ),

      bottomNavigationBar: ButtonBarItemComponent(),
    );
  }
}

