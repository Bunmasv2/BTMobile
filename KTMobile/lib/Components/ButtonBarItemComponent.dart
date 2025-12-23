import 'package:flutter/material.dart';
import '../Utils.dart';

class ButtonBarItemComponent extends StatelessWidget {

  void buttonBarItemClick(int index) {
    // Nếu đang ở trang đó rồi thì không làm gì cả
    if (Utils.selectIndex == index) {
      return;
    }

    Utils.selectIndex = index;
    BuildContext context = Utils.navigatorKey.currentContext!;

    if (index == 0) {
      // LOGIC KHI ẤN VỀ HOME:
      // (route) => false: Có nghĩa là xóa sạch sành sanh các trang đang có trong lịch sử.
      // Sau đó mới push trang '/' vào.
      // Kết quả: Stack chỉ còn [Home]. Ấn Back sẽ thoát App.
      Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
    }
    else if (index == 1) {
      // LOGIC KHI ẤN QUA STUDENT:
      // route.settings.name == '/': Giữ lại trang có tên là '/' (tức là Home) ở dưới đáy.
      // Xóa các trang lơ lửng ở giữa (nếu có).
      // Sau đó push trang '/student' lên trên cùng.
      // Kết quả: Stack luôn là [Home, Student]. Ấn Back sẽ về Home.
      Navigator.pushNamedAndRemoveUntil(context, '/student', (route) => route.settings.name == '/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
        onTap: (value) {
          buttonBarItemClick(value);
        },
        currentIndex: Utils.selectIndex,
        selectedItemColor: Colors.orange,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add_card), label: "Student"),
        ]);
  }
}