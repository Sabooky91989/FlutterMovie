import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'global_data.dart';

class SelectSeatScreen extends StatefulWidget {
  @override
  _SelectSeatScreenState createState() => _SelectSeatScreenState();
}

class _SelectSeatScreenState extends State<SelectSeatScreen> {
  late DateTime selectedDate;
  late String selectedTime;

  Set<int> selectedSeats = {};
  Set<int> bookedSeats = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    if (args != null) {
      selectedDate = args['date'];
      selectedTime = args['time'];
      final key = generateKey(selectedDate, selectedTime);
      bookedSeats = globalBookedSeats[key] ?? {};
    } else {
      selectedDate = DateTime.now();
      selectedTime = '';
    }
  }

  int getSeatPrice(int index) {
    return (index % 6 == 0 || index % 6 == 5) ? 260 : 180;
  }

  String getSeatType(int index) {
    return (index % 6 == 0 || index % 6 == 5) ? 'Honeymoon' : 'ปกติ';
  }

  String getSeatCode(int index) {
    final row = String.fromCharCode(65 + (index ~/ 6));
    final col = (index % 6) + 1;
    return '$row$col';
  }

  Color getSeatColor(int index) {
    if (bookedSeats.contains(index)) return Colors.red;
    if (selectedSeats.contains(index)) return Colors.green;
    return (index % 6 == 0 || index % 6 == 5)
        ? Colors.deepPurple
        : Colors.grey.shade600;
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SizedBox(width: 6),
        Text(label, style: TextStyle(color: Colors.white70)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('เลือกที่นั่ง'),
        backgroundColor: Colors.black, // เปลี่ยนสีของ AppBar เป็นสีดำ
        foregroundColor: Colors.white, // สีตัวอักษรใน AppBar
        centerTitle: true,
        elevation: 0, // เอาความเงาของ AppBar ออก
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'วันที่: ${DateFormat('EEEE d MMMM', 'th').format(selectedDate)}',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            Text('เวลา: $selectedTime', style: TextStyle(fontSize: 16, color: Colors.white)),
            SizedBox(height: 16),

            // Seat grid
            Expanded(
              child: GridView.builder(
                itemCount: 30,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: bookedSeats.contains(index)
                        ? null
                        : () {
                      setState(() {
                        if (selectedSeats.contains(index)) {
                          selectedSeats.remove(index);
                        } else {
                          selectedSeats.add(index);
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: getSeatColor(index),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        getSeatCode(index),
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 16),

            // Legend
            Wrap(
              spacing: 16,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _buildLegend(Colors.grey.shade600, 'ปกติ (180)'),
                _buildLegend(Colors.deepPurple, 'Honeymoon (260)'),
                _buildLegend(Colors.green, 'เลือกแล้ว'),
                _buildLegend(Colors.red, 'จองแล้ว'),
              ],
            ),

            if (selectedSeats.isNotEmpty) ...[
              SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('ที่นั่งที่เลือก:',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 8),

              // Scrollable chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: selectedSeats.map((index) {
                    final code = getSeatCode(index);
                    final price = getSeatPrice(index);
                    return Container(
                      margin: EdgeInsets.only(right: 8),
                      child: Chip(
                        label: Text('$code - ฿$price'),
                        labelStyle: TextStyle(color: Colors.black),
                        backgroundColor: Colors.white,
                      ),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'รวมทั้งหมด: ฿${selectedSeats.fold(0, (sum, i) => sum + getSeatPrice(i))}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ],

            SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: selectedSeats.isEmpty
                  ? null
                  : () {
                final selectedDetails = selectedSeats.map((index) {
                  return {
                    'seat': getSeatCode(index),
                    'type': getSeatType(index),
                    'price': getSeatPrice(index),
                  };
                }).toList();
                Navigator.pushNamed(
                  context,
                  '/payment',
                  arguments: {
                    'date': selectedDate,
                    'time': selectedTime,
                    'seats': selectedDetails,
                    'booked': selectedSeats.toList(),
                  },
                );
              },
              child: Text(
                'ยืนยัน (${selectedSeats.length} ที่นั่ง)',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
