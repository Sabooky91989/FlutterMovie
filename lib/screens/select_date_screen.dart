import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SelectDateScreen extends StatefulWidget {
  @override
  _SelectDateScreenState createState() => _SelectDateScreenState();
}

class _SelectDateScreenState extends State<SelectDateScreen> {
  int selectedIndex = 0;

  List<DateTime> get next7Days {
    final now = DateTime.now();
    return List.generate(7, (i) => now.add(Duration(days: i)));
  }

  String getDayName(DateTime date) {
    const days = ['อา', 'จ', 'อ', 'พ', 'พฤ', 'ศ', 'ส'];
    return days[date.weekday % 7];
  }

  @override
  Widget build(BuildContext context) {
    final days = next7Days;
    final selectedDate = days[selectedIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('เลือกรอบหนัง'),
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
            // Movie Poster Placeholder
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.movie, size: 80, color: Colors.white38),
            ),
            SizedBox(height: 12),

            // Title & Description
            Text('ชื่อภาพยนตร์',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
            SizedBox(height: 4),
            Text(
              'คำอธิบายสั้น ๆ เกี่ยวกับหนัง',
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),

            SizedBox(height: 24),

            // วันที่
            Text('เลือกวันที่',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            SizedBox(height: 12),
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: days.length,
                itemBuilder: (context, index) {
                  final date = days[index];
                  final isSelected = index == selectedIndex;

                  return GestureDetector(
                    onTap: () => setState(() => selectedIndex = index),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 200),
                      margin: EdgeInsets.symmetric(horizontal: 6),
                      padding: EdgeInsets.symmetric(vertical: 10),
                      width: 70,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.red : Colors.white10,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: isSelected
                            ? [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.4),
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          )
                        ]
                            : [],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            getDayName(date),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            DateFormat('d').format(date),
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 24),
            Text('เลือกเวลาฉาย',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            SizedBox(height: 12),

            Wrap(
              spacing: 12,
              children: ['13:30', '14:30', '15:30'].map((time) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, // สีของปุ่มเป็นสีแดง
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/seats',
                      arguments: {
                        'date': selectedDate,
                        'time': time,
                      },
                    );
                  },
                  child: Text(
                    time,
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
