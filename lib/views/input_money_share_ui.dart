import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class InputMoneyShareUi extends StatefulWidget {
  const InputMoneyShareUi({super.key});

  @override
  State<InputMoneyShareUi> createState() => _InputMoneyShareUiState();
}

class _InputMoneyShareUiState extends State<InputMoneyShareUi> {
  // สร้างตัวแปรสําหรับเก็บค่าที่กรอกในช่อง TextField
  bool tipStatus = false;
  // ควบคุมการแสดงผลของ TextField
  TextEditingController moneyController = TextEditingController();
  TextEditingController peopleController = TextEditingController();
  TextEditingController tipController = TextEditingController();
  // เมธอดแสดงป๊อปอัพที่แสดงผลไว้ในแอป
  Future<void> _showDialog(title, message) async {
    await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
              title: Text(title),
              content: Text(message),
              actions: [
                TextButton(
                  child: const Text('ตกลง'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ]);
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 85, 93, 206),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 25, 9, 109),
        title: const Text(
          'แชร์เงินกันเถอะ',
          style: TextStyle(
              fontSize: 24.0, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 55.0,
          right: 55.0,
        ),
        child: Center(
          child: Column(
            children: [
              Image.asset(
                'assets/images/money.png',
                width: MediaQuery.of(context).size.width * 0.4,
                height: MediaQuery.of(context).size.height * 0.4,
                fit: BoxFit.contain,
              ),
              TextField(
                controller: moneyController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'จํานวนเงิน (บาท) ',
                  labelStyle: TextStyle(color: Colors.amber),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: '0.00',
                  prefixIcon: Icon(
                    FontAwesomeIcons.moneyBillTrendUp,
                    color: Colors.amber,
                  ),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.amber)),
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.amber)),
                ),
              ),
              SizedBox(height: 5),
              TextField(
                controller: peopleController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'จํานวนคน',
                  labelStyle: TextStyle(color: Colors.amber),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: '0',
                  prefixIcon: Icon(
                    FontAwesomeIcons.person,
                    color: Colors.amber,
                  ),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.amber)),
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.amber)),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Checkbox(
                    onChanged: (value) {
                      setState(() {
                        tipStatus = value!;
                        if (tipStatus == false) {
                          tipController.text = '';
                        }
                      });
                    },
                    value: tipStatus,
                    checkColor: Colors.black,
                    activeColor: Colors.amber,
                    side: BorderSide(color: Colors.amber),
                  ),
                  Text(
                    'Tip Box',
                    style: TextStyle(color: Colors.amber),
                  ),
                ],
              ),
              SizedBox(height: 10),
              TextField(
                controller: tipController,
                enabled: tipStatus,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'จํานวนเงินTip (บาท) ',
                  labelStyle: TextStyle(color: Colors.amber),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: '0.00',
                  prefixIcon: Icon(
                    FontAwesomeIcons.coins,
                    color: Colors.amber,
                  ),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.amber)),
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.amber)),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 48, 181, 71),
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    50.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                onPressed: () {
                  // คำนวณเงินที่หารกัน
                  double money = 0, people = 0, tip = 0;
                  if (moneyController.text == '') {
                    _showDialog('คำเตือน', 'ป้อนจํานวนเงิน');
                  } else if (peopleController.text == '') {
                    _showDialog('คำเตือน', 'ป้อนจํานวนคน');
                  } else if (peopleController.text == '') {
                    _showDialog('คำเตือน', 'ป้อนจํานวนTIip');
                  } else {
                    money = double.parse(moneyController.text);
                    people = double.parse(peopleController.text);
                    // Ternary operator_______?_____:_______
                    tip = tipController.text == ''
                        ? 0
                        : double.parse(tipController.text);
                    var result = (money + tip) / people;
                    _showDialog('ผลลัพธ์',
                        'หารกันคนละ ${result.toStringAsFixed(2)} บาท');
                  }
                },
                child: Text(
                  'คํานวณ',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 240, 41, 81),
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    50.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    moneyController.text = '';
                    peopleController.text = '';
                    tipController.text = '';
                    tipStatus = false;
                  });
                },
                icon: Icon(
                  Icons.refresh,
                  color: Colors.amber,
                ),
                label: Text(
                  'ยกเลิก',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Created by Teerawut',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
