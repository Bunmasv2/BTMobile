import 'package:flutter/material.dart';
import '../Models/StudentModel.dart';
import 'StudentDetail.dart';
import '../Components/ButtonBarItemComponent.dart';
import 'widgets/loading_skeleton.dart';

final List<Map<String, dynamic>> studentsData = [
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

class StudentView extends StatefulWidget {
  const StudentView({super.key});

  @override
  State<StudentView> createState() => _StudentViewState();
}

class _StudentViewState extends State<StudentView> {
  List<StudentModel> studentList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.delayed(const Duration(seconds: 3));

    final results = studentsData.map((item) {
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

    if (mounted) {
      setState(() {
        studentList = results;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("Danh sách sinh viên", style: TextStyle(color: Colors.white)),
      ),

      body: _isLoading
          ? _buildLoadingList()
          : _buildRealList(),

      bottomNavigationBar: ButtonBarItemComponent(),
    );
  }

  Widget _buildLoadingList() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: 4, // Hiển thị 6 item giả để lấp đầy màn hình
      itemBuilder: (context, index) {
        return const StudentListItemSkeleton();
      },
    );
  }

  Widget _buildRealList() {
    return ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: studentList.length,
        itemBuilder: (context, index) {
          final student = studentList[index];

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
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 3,
              child: Container(
                padding: const EdgeInsets.all(10),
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
                              children: const [
                                Icon(Icons.broken_image, color: Colors.grey),
                                Text("Lỗi ảnh", style: TextStyle(fontSize: 10)),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Họ tên: ${student.name}",
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text("Lớp: ${student.classCode}",
                              style:
                              const TextStyle(fontSize: 16, color: Colors.black54)),
                          Text("Điểm: ${student.score}",
                              style:
                              const TextStyle(fontSize: 16, color: Colors.black54)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
    );
  }
}