import 'package:flutter/material.dart';
import 'global_data.dart';

class PaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final selectedDate = args?['date'];
    final selectedTime = args?['time'];
    final seats = args?['seats'] as List?;
    final bookedSeats = args?['booked'] as List?;

    if (selectedDate == null || selectedTime == null || seats == null) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text('ชำระเงิน'),
          foregroundColor: Colors.white, // กำหนดสีของตัวอักษรใน AppBar
          elevation: 0, // เอาความเงาของ AppBar ออก
        ),
        body: Center(
          child: Text('ไม่พบข้อมูล', style: TextStyle(color: Colors.white)),
        ),
      );
    }

    int total = seats.fold(0, (sum, seat) => sum + (seat['price'] as int));
    List<String> seatCodes = seats.map((s) => s['seat'].toString()).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('ชำระเงิน'),
        backgroundColor: Colors.black, // เปลี่ยนสีของ AppBar เป็นสีดำ
        foregroundColor: Colors.white, // สีตัวอักษรใน AppBar
        centerTitle: true,
        elevation: 0, // เอาความเงาของ AppBar ออก
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('โรงภาพยนตร์: เมเจอร์ ซีนีเพล็กซ์',
                style: TextStyle(fontSize: 16, color: Colors.white)),
            SizedBox(height: 4),
            Text(
              'วันที่: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            Text('เวลา: $selectedTime',
                style: TextStyle(fontSize: 16, color: Colors.white)),
            SizedBox(height: 12),
            Text('ที่นั่ง: ${seatCodes.join(', ')}',
                style: TextStyle(fontSize: 16, color: Colors.white)),
            SizedBox(height: 12),
            Text(
              'ยอดที่ต้องชำระ: ฿$total',
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 24),
            Center(
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  'QR CODE',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 16),
            Center(
              child: Text(
                'กรุณาสแกนเพื่อชำระเงิน',
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
            ),
            Spacer(),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  final key = generateKey(selectedDate, selectedTime);
                  globalBookedSeats[key] =
                      (globalBookedSeats[key] ?? {}).union(bookedSeats?.cast<int>().toSet() ?? {});
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                        (route) => false,
                  );
                },
                child: Text(
                  'ยืนยันการชำระเงินและกลับหน้าหลัก',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
