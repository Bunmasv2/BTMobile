import 'package:flutter/material.dart';
import '../Components/AppBarComponent.dart'; // Giả sử bạn có component này
import '../Components/ButtonBarItemComponent.dart';
import '../Components/SlideComponent.dart'; // Lưu ý: SlideComponent cũng cần hỗ trợ AssetImage nhé
import '../Models/StudentModel.dart';
import '../Views/StudentDetail.dart';

// 1. CẬP NHẬT DỮ LIỆU: Dùng đường dẫn assets cục bộ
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

class HomeView extends StatelessWidget {
  final List<StudentModel> StudentList;

  HomeView({super.key})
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
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBarComponent(), // Đảm bảo component này không bị lỗi import
      body: Center(
        child: Column(
          children: [
            // Slide Show
            Container(
              width: double.infinity,
              height: 150,
              margin: const EdgeInsets.all(5),
              child: SlideComponent(
                StudentList: StudentList,
              ),
            ),

            const Text(
              "Danh sách sinh viên",
              style: TextStyle(color: Colors.red, fontSize: 30, fontWeight: FontWeight.bold),
            ),

            // Grid View
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(10.0),
                itemCount: StudentList.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: 0.6, // Tỷ lệ khung hình
                ),
                itemBuilder: (BuildContext context, int index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StudentDetail(student: StudentList[index]),
                        ),
                      );
                    },
                    child: Card(
                      color: Colors.blueGrey[50],
                      elevation: 3,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      child: SingleChildScrollView(
                        physics: const NeverScrollableScrollPhysics(),
                        child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.all(5),
                              width: width * 0.495,
                              height: width * 0.35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(width: 1, color: Colors.black26),
                              ),
                              // Sử dụng ClipRRect để bo góc ảnh
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(7), // Bo góc nhỏ hơn border ngoài 1 chút
                                child: Image.asset(
                                  StudentList[index].img,
                                  fit: BoxFit.cover,
                                  // Xử lý lỗi nếu không tìm thấy ảnh trong assets
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey[300],
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: const [
                                          Icon(Icons.broken_image, color: Colors.grey),
                                          Text("Lỗi ảnh", style: TextStyle(fontSize: 10)),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 5.0),
                              child: Column(
                                children: [
                                  Text(
                                    StudentList[index].name,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text("ID: ${StudentList[index].id}", style: const TextStyle(fontSize: 12)),
                                  Text("Lớp: ${StudentList[index].classCode}", style: const TextStyle(fontSize: 12)),
                                  Text("Điểm: ${StudentList[index].score}", style: const TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 2),
                                  Text(StudentList[index].dob, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: ButtonBarItemComponent(),
    );
  }
}