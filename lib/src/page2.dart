
import 'package:flutter/material.dart';

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

  @override
  Widget build(BuildContext context) {

    return Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20, ),
            child: Column(
              children: [

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(

                     children: [
                       Container(
                         padding: EdgeInsetsGeometry.symmetric(vertical: 16, horizontal: 12),
                         decoration: BoxDecoration(
                           color:  Color(0xffF1F5F9),
                           borderRadius: BorderRadius.circular(12),
                         ),
                         child: Row(
                           children: [
                             Container(
                               height: 56,
                               width: 56,
                               decoration: BoxDecoration(
                                 color:  Colors.white,
                                 borderRadius: BorderRadius.circular(10000),
                               ),
                               child: Image.asset('assets/images/Group.png'),
                             ),
                             const SizedBox(width: 16,),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text(
                                   'Total outlets registered',
                                   style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                                 ),
                                 const SizedBox(height: 8,),
                                 Text(
                                   '0',
                                   style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600,),
                                 ),
                               ],
                             ),
                           ],
                         ),
                       ),

                       const SizedBox(height: 16,),

                       Container(
                         padding: EdgeInsetsGeometry.symmetric(vertical: 16, horizontal: 12),
                         decoration: BoxDecoration(
                           color:  Color(0xffF1F5F9),
                           borderRadius: BorderRadius.circular(12),
                         ),
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text(
                                   'Tasks completion this week',
                                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                 ),
                                 Icon(Icons.arrow_forward_ios_sharp, size: 16, color: Color(0xff3B82F6),),
                               ],
                             ),
                             const SizedBox(height: 8,),
                             Text(
                               '0%',
                               style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600,),
                             ),

                             const SizedBox(height: 8,),

                             LinearProgressIndicator(
                               value: 0.0,
                               backgroundColor: Color(0xffE2E8F0),
                               color: Color(0xff3B82F6),
                               minHeight: 8,
                               borderRadius: BorderRadius.circular(4),
                             ),

                             const SizedBox(height: 8,),
                             Text(
                               'December 29 - January 4',
                               style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,),
                             ),
                           ],
                         ),
                       ),

                       const SizedBox(height: 16,),

                       Container(
                         padding: EdgeInsetsGeometry.symmetric(vertical: 16, horizontal: 12),
                         decoration: BoxDecoration(
                           color:  Color(0xffF1F5F9),
                           borderRadius: BorderRadius.circular(12),
                         ),
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text(
                                   'Total register outlets',
                                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                 ),
                                 Icon(Icons.arrow_forward_ios_sharp, size: 16, color: Color(0xff3B82F6),),
                               ],
                             ),
                             const SizedBox(height: 16,),

                             Row(
                               children: [
                                 Expanded(
                                   child: SizedBox(

                                     child: CustomPaint(
                                       painter: PieChartPainter(
                                         values: [0, 0, 0, 0], // A, B, C, D ranks all 0
                                         colors: [
                                           Color(0xff3B82F6), // Rank A - Blue
                                           Colors.green,      // Rank B - Green
                                           Colors.orange,     // Rank C - Orange
                                           Colors.black,      // Rank D - Black
                                         ],
                                       ),
                                       child: Center(
                                         child: Column(
                                           mainAxisAlignment: MainAxisAlignment.center,
                                           children: [
                                             Text(
                                               'Total',
                                               style: TextStyle(
                                                 fontSize: 12,
                                                 fontWeight: FontWeight.w400,
                                               ),
                                             ),
                                             Text(
                                               '0',
                                               style: TextStyle(
                                                 fontSize: 24,
                                                 fontWeight: FontWeight.w600,
                                               ),
                                             ),

                                           ],
                                         ),
                                       ),
                                     ),
                                   ),
                                 ),

                                 Expanded(
                                   child: Column(
                                     children: [
                                       Row(
                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                         children: [
                                           Row(
                                             children: [
                                               Icon(Icons.circle, color: Color(0xff3B82F6), size: 10,),
                                               const SizedBox(width: 6,),
                                               Text(
                                                 'Rank A',
                                                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,),
                                               ),
                                             ],
                                           ),
                                           Text(
                                             '0',
                                             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,),
                                           ),

                                         ],
                                       ),
                                       const SizedBox(width: 12,),
                                       Row(
                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                         children: [
                                           Row(
                                             children: [
                                               Icon(Icons.circle, color: Colors.green, size: 10,),
                                               const SizedBox(width: 6,),
                                               Text(
                                                 'Rank B',
                                                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,),
                                               ),
                                             ],
                                           ),
                                           Text(
                                             '0',
                                             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,),
                                           ),

                                         ],
                                       ),
                                       const SizedBox(width: 12,),
                                       Row(
                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                         children: [
                                           Row(
                                             children: [
                                               Icon(Icons.circle, color: Colors.orange, size: 10,),
                                               const SizedBox(width: 6,),
                                               Text(
                                                 'Rank C',
                                                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,),
                                               ),
                                             ],
                                           ),
                                           Text(
                                             '0',
                                             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,),
                                           ),

                                         ],
                                       ),
                                       const SizedBox(width: 12,),
                                       Row(
                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                         children: [
                                           Row(
                                             children: [
                                               Icon(Icons.circle, color: Colors.black, size: 10,),
                                               const SizedBox(width: 6,),
                                               Text(
                                                 'Rank D',
                                                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,),
                                               ),
                                             ]
                                           ),
                                           Text(
                                             '0',
                                             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,),
                                           ),

                                         ],
                                       ),
                                       const SizedBox(width: 12,),
                                     ],
                                   ),
                                 ),
                               ],
                             ),

                           ],
                         ),
                       ),

                       const SizedBox(height: 16,),

                       Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               Text(
                                 'Activity summery',
                                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                               ),
                               Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Text(
                                     'Friday, 02 January',
                                     style: TextStyle(fontSize: 8, fontWeight: FontWeight.w400),
                                   ),
                                   Text(
                                     '60 outlets',
                                     style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                   ),
                                 ],
                               ),
                             ],
                           ),
                           const SizedBox(height: 16,),

                           SizedBox(
                             height: 124,
                             child:  _buildBarChart(),
                           ),

                           const SizedBox(height: 16,),

                              SizedBox(
                              width: double.infinity, // Makes button take full width
                              child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Color(0xff3B82F6)),
                              shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              ),
                             child: Text('Create your end of day summary', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xff3B82F6)),),
                           )),
                           const SizedBox(height: 16,),

                         ],
                       ),
                     ],

                    ),
                  ),
                ),

                const SizedBox(height: 136,),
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
                    Text('Last update: 2 minutes ago', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white)),
                    const SizedBox(width: 16,),
                    Image.asset('assets/images/Renew.png',),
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
                    padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20),

                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Register an outlet', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Colors.white)),
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color:  Color(0xff60A5FA),
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Icon(Icons.arrow_forward, size: 16, color: Colors.white,),
                          ),
                        ]
                    )

                ),
              )
          ),
        ]

    );
  }
}

Widget _buildBarChart() {
  final weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  final data = [0, 0, 0, 0, 0, 0, 0]; // Sample data for Mon-Sun

  // Check if all data is zero (no data)
  final hasData = data.any((value) => value > 0);

  if (!hasData) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Center(
          child: Text(
            'No data to show yet',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff64748B),
            ),
          ),
        ),

        const SizedBox(height: 10),
        SizedBox(
          height: 80,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(weekDays.length, (index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Empty bar (just background color)
                  Container(
                    width: 16,
                    height: 1,
                    color: Color(0xffE2E8F0),
                  ),
                  const SizedBox(height: 8),
                  // Day label
                  Text(
                    weekDays[index],
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff64748B),
                    ),
                  ),
                ],
              );
            }),
          ),
        ),

      ],
    );
  }

  // Find max value for scaling
  final maxValue = data.reduce((a, b) => a > b ? a : b);

  return Column(
    children: [
      // Chart bars
      Container(
        height: 80,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(weekDays.length, (index) {
            final value = data[index];
            final heightPercentage = maxValue > 0 ? value / maxValue : 0;

            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Bar
                Container(
                  width: 16,
                  height: 60 * heightPercentage.toDouble(),
                  decoration: BoxDecoration(
                    color: Color(0xff3B82F6),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Day label
                Text(
                  weekDays[index],
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff64748B),
                  ),
                ),
                if (value > 0) const SizedBox(height: 4),
                if (value > 0)
                  Text(
                    '$value',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff1E293B),
                    ),
                  ),
              ],
            );
          }),
        ),
      ),
    ],
  );
}


class PieChartPainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;

  PieChartPainter({
    required this.values,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 4;

    double startAngle = -90 * (3.1415926535 / 180); // Start from top
    final total = values.fold(0.0, (sum, value) => sum + value);

    if (total == 0) {
      // Draw empty circle
      final paint = Paint()
        ..color = Color(0xffE2E8F0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12;
      canvas.drawCircle(center, radius - 4, paint);
      return;
    }

    for (int i = 0; i < values.length; i++) {
      final sweepAngle = 360 * (values[i] / total) * (3.1415926535 / 180);

      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - 4),
        startAngle,
        sweepAngle,
        false,
        paint,
      );

      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}