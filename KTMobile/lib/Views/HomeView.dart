import 'package:ktmobile/Components/AppBarComponent.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../Components/ButtonBarItemComponent.dart';
import '../Components/SlideComponent.dart';
import '../Models/StudentModel.dart';
import '../Views/StudentDetail.dart';
import '../Utils.dart';


final List<Map<String, dynamic>> students = [
  {
    "id": "2280601608",
    "name": "Bành Tuấn Kiệt",
    "classCode": "22DTHC6",
    "score": "8.5",
    "img": "/images/2280601608.jpg",
    "dob": "2004-05-18",
    "course": "K22"
  },
  {
    "id": "2280600213",
    "name": "Nguyễn Nguyễn Thái Bảo",
    "classCode": "22DTHC6",
    "score": "9.0",
    "img": "https://example.com/images/2280600213.jpg",
    "dob": "2004-09-02",
    "course": "K22"
  },
  {
    "id": "2280601387",
    "name": "Dương Phúc Khang",
    "classCode": "22DTHC6",
    "score": "7.8",
    "img": "https://example.com/images/2280601387.jpg",
    "dob": "2004-12-11",
    "course": "K22"
  },
  {
    "id": "2280600642",
    "name": "Trần Đạt",
    "classCode": "22DTHC6",
    "score": "8.2",
    "img": "https://example.com/images/2280600642.jpg",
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
      appBar: AppBarComponent(),
      body: Center(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 150,
              margin: EdgeInsets.all(5),
              child: SlideComponent(
                StudentList: StudentList,
              ),
            ),
            Text(
              "Danh sách sinh viên",
              style: TextStyle(color: Colors.red, fontSize: 30),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(10.0),
                itemCount: StudentList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: 0.6,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return InkWell(
                    child: Card(
                      color: Colors.blueGrey[50],
                      child: SingleChildScrollView(
                        physics: NeverScrollableScrollPhysics(),
                        child: Column(
                          children: [
                            Container(
                              margin: EdgeInsets.all(5),
                              width: width * 0.495,
                              height: width * 0.35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                                border: Border.all(width: 1, color: Colors.black26),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    "${StudentList[index].img}",
                                  ),
                                  fit: BoxFit.cover,
                                  onError: (exception, stackTrace) {},
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4.0),
                              child: Column(
                                children: [
                                  Text(
                                    "${StudentList[index].name}",
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text("ID: ${StudentList[index].id}", style: TextStyle(fontSize: 12)),
                                  Text("Lớp: ${StudentList[index].classCode}", style: TextStyle(fontSize: 12)),
                                  Text("Điểm: ${StudentList[index].score}", style: TextStyle(fontSize: 12, color: Colors.red)),
                                  Text("${StudentList[index].dob}", style: TextStyle(fontSize: 10)),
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