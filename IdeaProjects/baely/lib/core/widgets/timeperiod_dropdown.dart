import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class DurationDropDown extends StatefulWidget {
  const DurationDropDown({Key? key}) : super(key: key);

  @override
  _DurationDropDownState createState() => _DurationDropDownState();
}

class _DurationDropDownState extends State<DurationDropDown> {
  final List<String> items = [
    'Item1',
    'Item2',
    'Item3',

  ];
  String? _chosenValue;

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 100,
      width: 100.w,
      padding: const EdgeInsets.all(0.0),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2(
          value: _chosenValue,
          style: const TextStyle(color: Colors.black),
          items: items
              .map((item) => DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ))
              .toList(),
          hint: Row(
            children: const [
              Icon(
                Icons.list,
                size: 16,
                color: Colors.yellow,
              ),
              SizedBox(
                width: 4,
              ),
              Text(
                'Select Item',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          onChanged: (value) {
            setState(() {
              _chosenValue = value! as String?;
            });
          },
        ),
      ),
    );
  }
}