import 'package:flutter/material.dart';
import 'package:home_sample/src/widgets/paymentItem.dart';
import 'package:home_sample/src/widgets/pill.dart';

class PageOne extends StatelessWidget {
  const PageOne({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PaymentData> payments = [
      PaymentData(
        id: 'TXN-UC253F6BYH',
        date: 'Aug 01, 2024 11:04 AM',
        amount: 'GH¢ 50',
        status: 'Paid',
        statusColor: Color(0xffD8F2E3),
      ),
      PaymentData(
        id: 'TXN-UC253F6BYI',
        date: 'Aug 02, 2024 02:30 PM',
        amount: 'GH¢ 75',
        status: 'Pending',
        statusColor: Color(0xffF7F8CF),
      ),
      PaymentData(
        id: 'TXN-UC253F6BYJ',
        date: 'Jul 28, 2024 09:15 AM',
        amount: 'GH¢ 120',
        status: 'Paid',
        statusColor: Color(0xffD8F2E3),
      ),
      PaymentData(
        id: 'TXN-UC253F6BYH',
        date: 'Aug 01, 2024 11:04 AM',
        amount: 'GH¢ 50',
        status: 'Paid',
        statusColor: Color(0xffD8F2E3),
      ),
      PaymentData(
        id: 'TXN-UC253F6BYI',
        date: 'Aug 02, 2024 02:30 PM',
        amount: 'GH¢ 75',
        status: 'Pending',
        statusColor: Color(0xffF7F8CF),
      ),
      PaymentData(
        id: 'TXN-UC253F6BYJ',
        date: 'Jul 28, 2024 09:15 AM',
        amount: 'GH¢ 120',
        status: 'Paid',
        statusColor: Color(0xffD8F2E3),
      ),
      PaymentData(
        id: 'TXN-UC253F6BYH',
        date: 'Aug 01, 2024 11:04 AM',
        amount: 'GH¢ 50',
        status: 'Paid',
        statusColor: Color(0xffD8F2E3),
      ),
      PaymentData(
        id: 'TXN-UC253F6BYI',
        date: 'Aug 02, 2024 02:30 PM',
        amount: 'GH¢ 75',
        status: 'Pending',
        statusColor: Color(0xffF7F8CF),
      ),
      PaymentData(
        id: 'TXN-UC253F6BYJ',
        date: 'Jul 28, 2024 09:15 AM',
        amount: 'GH¢ 120',
        status: 'Paid',
        statusColor: Color(0xffD8F2E3),
      ),
    ];

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20, top: 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your shop',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'MarketMasters',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          PillWidget(
                            backgroundColor: Color(0xff1E3ABA),
                            child: Text('Rank A'),
                          ),

                          const SizedBox(width: 12),

                          PillWidget(
                            backgroundColor: Color(0xffF1F5F9),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.circle,
                                  color: Colors.green,
                                  size: 10,
                                ),
                                const SizedBox(width: 4),
                                Text('Active'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Color(0xffF1F5F9),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_sharp,
                      size: 16,
                      color: Color(0xff3B82F6),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 16,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Color(0xffF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amount due this month',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'GH¢ 100',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff3B82F6),
                          ),
                        ),
                        Text(
                          'Due by Jan 31 2026',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Payments',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  Row(
                    children: [
                      Text(
                        'View all',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff3B82F6),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_ios_sharp,
                        size: 16,
                        color: Color(0xff3B82F6),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: payments.length,
                  itemBuilder: (context, index) {
                    return payments[index].toPaymentItem();
                  },
                ),
              ),

              const SizedBox(height: 136),
            ],
          ),
        ),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 136,
            decoration: BoxDecoration(
              color: Color(0xff121C2D),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Last update: 2 minutes ago',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Image.asset('assets/images/Renew.png'),
                ],
              ),
            ),
          ),
        ),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 88,
            decoration: BoxDecoration(
              color: Color(0xff3B82F6),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 24.0,
                horizontal: 20,
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Make payment',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Color(0xff60A5FA),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Icon(
                      Icons.arrow_forward,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
