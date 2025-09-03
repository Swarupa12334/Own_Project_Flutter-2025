import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Kitchenstatus extends StatefulWidget {
  const Kitchenstatus({super.key});

  @override
  State<Kitchenstatus> createState() => _KitchenstatusState();
}

class _KitchenstatusState extends State<Kitchenstatus> {
  late String currentTime;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    currentTime = DateFormat('h.mm a').format(now).toUpperCase();
  }

  List<OrderItem> orderItems = [
    OrderItem(
      sNo: 1,
      itemName: 'Coke',
      itemCount: 2,
      amount: 400.0,
      discount: 50.0,
    ),
    OrderItem(
      sNo: 2,
      itemName: 'Coke',
      itemCount: 1,
      amount: 150.0,
      discount: 20.0,
    ),
    OrderItem(
      sNo: 3,
      itemName: 'Coke',
      itemCount: 3,
      amount: 140.0,
      discount: 10.0,
    ),
    OrderItem(
      sNo: 4,
      itemName: 'Coke',
      itemCount: 3,
      amount: 200.0,
      discount: 10.0,
    ),
    OrderItem(
      sNo: 5,
      itemName: 'Coke',
      itemCount: 3,
      amount: 150.0,
      discount: 10.0,
    ),
    OrderItem(
      sNo: 6,
      itemName: 'Coke',
      itemCount: 3,
      amount: 190.0,
      discount: 10.0,
    ),
    OrderItem(
      sNo: 7,
      itemName: 'Coke',
      itemCount: 3,
      amount: 100.0,
      discount: 10.0,
    ),
    OrderItem(
      sNo: 8,
      itemName: 'Coke',
      itemCount: 3,
      amount: 120.0,
      discount: 10.0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.55,
      height: MediaQuery.of(context).size.height * 0.70,
      padding: EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width * 0.55,
            height: MediaQuery.of(context).size.height * 0.64,
            padding: EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Color(0xFFECEEFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width * 0.12,
                      height: MediaQuery.of(context).size.height * 0.06,
                      padding: EdgeInsets.all(10.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "KOT#25876",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF000000),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            currentTime,
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF000000),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 18),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.09,
                      height: MediaQuery.of(context).size.height * 0.06,
                      padding: EdgeInsets.all(5.0),
                      decoration: BoxDecoration(
                        color: Color(0xFF125BCE),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Image.asset(
                            'assets/images/edit-pencil.png',
                            width: 25,
                            height: 25,
                          ),
                          Text(
                            "Void Items",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFFFFFFFF),
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 18),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.09,
                      height: MediaQuery.of(context).size.height * 0.06,
                      padding: EdgeInsets.all(5.0),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFD220),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Image.asset(
                            'assets/images/edit-pencil.png',
                            color: Color(0xFF000000),
                            width: 25,
                            height: 25,
                          ),
                          Text(
                            "Transfer KOT",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF000000),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 18),
                    Image.asset(
                      'assets/images/Printer.png',
                      width: 38,
                      height: 38,
                    ),
                    SizedBox(width: 120),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        height: 36,
                        width: 36,
                        decoration: BoxDecoration(
                          color: Color(0xFFF94438),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  width: MediaQuery.of(context).size.width * 0.50,
                  height: MediaQuery.of(context).size.height * 0.51,
                  padding: EdgeInsets.all(5.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.49,
                        child: ListView.builder(
                          itemCount: orderItems.length,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      orderItems[index].sNo.toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      orderItems[index].itemName.toString(),
                                      style:TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      orderItems[index].itemCount.toString(),
                                      style:TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          orderItems[index].amount.toString(),
                                          style:TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Text(
                                          orderItems[index].discount.toString(),
                                          style:TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                index != orderItems.length - 1
                                ? Divider() : SizedBox()
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OrderItem {
  int? sNo;
  String? itemName;
  int? itemCount;
  double? amount;
  double? discount;

  OrderItem({
    this.sNo,
    this.itemName,
    this.itemCount,
    this.amount,
    this.discount,
  });
}
