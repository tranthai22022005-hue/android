import 'package:flutter/material.dart';

void main() {
  runApp(const DartPracticeApp());
}

class DartPracticeApp extends StatelessWidget {
  const DartPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài thực hành Dart cơ bản',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class SinhVien {
  String name;
  int age;
  double gpa;

  SinhVien(this.name, this.age, this.gpa);

  String hienThiThongTin() {
    return '''
Tên sinh viên: $name
Tuổi: $age
Điểm trung bình: $gpa
''';
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class BaiTap {
  final String title;
  final String description;
  final String Function() run;

  BaiTap({
    required this.title,
    required this.description,
    required this.run,
  });
}

class _HomeScreenState extends State<HomeScreen> {
  String ketQua = 'Chọn một bài và bấm "Chạy bài" để xem kết quả.';

  late final List<BaiTap> danhSachBaiTap = [
    BaiTap(
      title: 'Bài 1: Khai báo và sử dụng biến',
      description:
      'Khai báo String, int, double, bool. Sử dụng var, final, const và in thông tin sinh viên.',
      run: bai1,
    ),
    BaiTap(
      title: 'Bài 2: Phép toán với số',
      description:
      'Khai báo int và double. Thực hiện cộng, trừ, nhân, chia.',
      run: bai2,
    ),
    BaiTap(
      title: 'Bài 3: Kiểm tra điều kiện với bool',
      description:
      'Kiểm tra sinh viên đậu hay rớt dựa trên điểm trung bình.',
      run: bai3,
    ),
    BaiTap(
      title: 'Bài 4: Làm việc với List',
      description:
      'Tạo List<int>, in danh sách, phần tử đầu, phần tử cuối và tính tổng.',
      run: bai4,
    ),
    BaiTap(
      title: 'Bài 5: Làm việc với Map',
      description:
      'Tạo Map lưu thông tin sinh viên và in từng giá trị.',
      run: bai5,
    ),
    BaiTap(
      title: 'Bài 6: Hàm không có tham số',
      description:
      'Viết hàm hello() in ra Hello Dart.',
      run: bai6,
    ),
    BaiTap(
      title: 'Bài 7: Hàm có tham số và trả về',
      description:
      'Viết hàm tinhTong(int a, int b) trả về tổng hai số.',
      run: bai7,
    ),
    BaiTap(
      title: 'Bài 8: Arrow function',
      description:
      'Viết lại hàm tính tổng bằng arrow function và ghi nhận xét.',
      run: bai8,
    ),
    BaiTap(
      title: 'Bài 9: Hàm xử lý danh sách',
      description:
      'Viết hàm tính tổng các phần tử trong List<int>.',
      run: bai9,
    ),
    BaiTap(
      title: 'Bài 10: Xây dựng lớp SinhVien',
      description:
      'Tạo class SinhVien, constructor, method và tạo 2 đối tượng.',
      run: bai10,
    ),
  ];

  String bai1() {
    String tenSinhVien = 'Nguyễn Văn An';
    int tuoi = 20;
    double diemTrungBinh = 8.2;
    bool daTotNghiep = false;

    var lop = 'CNTT01';
    final String truong = 'Trường Đại học Công nghệ';
    const String monHoc = 'Lập trình Dart';

    return '''
BÀI 1: KHAI BÁO VÀ SỬ DỤNG BIẾN

Tên sinh viên: $tenSinhVien
Tuổi: $tuoi
Điểm trung bình: $diemTrungBinh
Trạng thái tốt nghiệp: $daTotNghiep

Biến var:
Lớp: $lop

Biến final:
Trường: $truong

Biến const:
Môn học: $monHoc
''';
  }

  String bai2() {
    int soNguyen = 10;
    double soThuc = 3.5;

    double tong = soNguyen + soThuc;
    double hieu = soNguyen - soThuc;
    double tich = soNguyen * soThuc;
    double thuong = soNguyen / soThuc;

    return '''
BÀI 2: THỰC HIỆN PHÉP TOÁN VỚI SỐ

Số nguyên: $soNguyen
Số thực: $soThuc

Cộng: $soNguyen + $soThuc = $tong
Trừ: $soNguyen - $soThuc = $hieu
Nhân: $soNguyen × $soThuc = $tich
Chia: $soNguyen ÷ $soThuc = $thuong
''';
  }

  String bai3() {
    String hoTen = 'Trần Thị Bình';
    double diem = 7.0;

    bool isPassed = diem >= 5;

    return '''
BÀI 3: KIỂM TRA ĐIỀU KIỆN VỚI BOOL

Họ tên: $hoTen
Điểm: $diem

Kết quả kiểm tra:
${isPassed ? 'Sinh viên đậu' : 'Sinh viên rớt'}
''';
  }

  String bai4() {
    List<int> danhSachSo = [5, 8, 12, 3, 10];

    int phanTuDau = danhSachSo.first;
    int phanTuCuoi = danhSachSo.last;

    int tong = 0;
    for (int so in danhSachSo) {
      tong += so;
    }

    return '''
BÀI 4: LÀM VIỆC VỚI LIST

Danh sách số nguyên: $danhSachSo

Phần tử đầu tiên: $phanTuDau
Phần tử cuối cùng: $phanTuCuoi

Tổng các phần tử: $tong
''';
  }

  String bai5() {
    Map<String, dynamic> sinhVien = {
      'name': 'Lê Minh Hoàng',
      'age': 21,
      'gpa': 8.5,
    };

    return '''
BÀI 5: LÀM VIỆC VỚI MAP

Toàn bộ Map:
$sinhVien

Thông tin riêng biệt:
Tên sinh viên: ${sinhVien['name']}
Tuổi: ${sinhVien['age']}
Điểm trung bình: ${sinhVien['gpa']}
''';
  }

  String hello() {
    return 'Hello Dart';
  }

  String bai6() {
    return '''
BÀI 6: HÀM KHÔNG CÓ THAM SỐ

Khai báo hàm:

void hello() {
  print("Hello Dart");
}

Kết quả khi gọi hàm hello():
${hello()}
''';
  }

  int tinhTong(int a, int b) {
    return a + b;
  }

  String bai7() {
    int a = 15;
    int b = 20;
    int ketQuaTong = tinhTong(a, b);

    return '''
BÀI 7: HÀM CÓ THAM SỐ VÀ TRẢ VỀ

Hàm:
int tinhTong(int a, int b) {
  return a + b;
}

Giá trị a = $a
Giá trị b = $b

Kết quả:
$a + $b = $ketQuaTong
''';
  }

  int tinhTongArrow(int a, int b) => a + b;

  String bai8() {
    int a = 30;
    int b = 12;
    int ketQuaTong = tinhTongArrow(a, b);

    return '''
BÀI 8: ARROW FUNCTION

Hàm viết bằng arrow function:
int tinhTong(int a, int b) => a + b;

Giá trị a = $a
Giá trị b = $b

Kết quả:
$a + $b = $ketQuaTong

Nhận xét:
// Hàm thường nên dùng khi logic xử lý nhiều dòng,
// có nhiều điều kiện hoặc cần thao tác phức tạp.

// Arrow function nên dùng khi hàm chỉ có một biểu thức ngắn gọn,
// ví dụ tính tổng, trả về giá trị đơn giản.
''';
  }

  int tinhTongList(List<int> list) {
    int tong = 0;

    for (int so in list) {
      tong += so;
    }

    return tong;
  }

  String bai9() {
    List<int> numbers = [2, 4, 6, 8, 10];
    int tong = tinhTongList(numbers);

    return '''
BÀI 9: HÀM XỬ LÝ DANH SÁCH

Danh sách ban đầu:
$numbers

Hàm:
int tinhTongList(List<int> list) {
  int tong = 0;

  for (int so in list) {
    tong += so;
  }

  return tong;
}

Kết quả tổng danh sách:
$tong
''';
  }

  String bai10() {
    SinhVien sv1 = SinhVien('Nguyễn Văn Nam', 20, 8.0);
    SinhVien sv2 = SinhVien('Phạm Thị Hoa', 21, 8.7);

    return '''
BÀI 10: XÂY DỰNG LỚP SINHVIEN

Class SinhVien gồm:
- name: String
- age: int
- gpa: double

Đối tượng sinh viên 1:
${sv1.hienThiThongTin()}

Đối tượng sinh viên 2:
${sv2.hienThiThongTin()}
''';
  }

  void chayBaiTap(BaiTap baiTap) {
    setState(() {
      ketQua = baiTap.run();
    });
  }

  void chayTatCaBai() {
    StringBuffer buffer = StringBuffer();

    for (BaiTap baiTap in danhSachBaiTap) {
      buffer.writeln(baiTap.run());
      buffer.writeln('----------------------------------------');
    }

    setState(() {
      ketQua = buffer.toString();
    });
  }

  Widget buildBaiTapCard(BaiTap baiTap, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              baiTap.title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              baiTap.description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () => chayBaiTap(baiTap),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Chạy bài'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildResultBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(14),
      ),
      child: SingleChildScrollView(
        child: Text(
          ketQua,
          style: const TextStyle(
            color: Colors.white,
            fontFamily: 'monospace',
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text('Bài thực hành 1: Dart cơ bản'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isWideScreen = constraints.maxWidth >= 850;

            if (isWideScreen) {
              return Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: buildLeftPanel(),
                  ),
                  Expanded(
                    flex: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: buildResultBox(),
                    ),
                  ),
                ],
              );
            }

            return Column(
              children: [
                Expanded(
                  flex: 6,
                  child: buildLeftPanel(),
                ),
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: buildResultBox(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget buildLeftPanel() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: chayTatCaBai,
              icon: const Icon(Icons.play_circle_fill),
              label: const Text('Chạy tất cả 10 bài'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(14),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.builder(
              itemCount: danhSachBaiTap.length,
              itemBuilder: (context, index) {
                return buildBaiTapCard(danhSachBaiTap[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }
}