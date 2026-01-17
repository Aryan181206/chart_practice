import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Allchart extends StatelessWidget {
  const Allchart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(right: 18.0),
            child: AspectRatio(aspectRatio: 1.5,
              child: LineChart(
                LineChartData(
                  betweenBarsData: [
                    BetweenBarsData(fromIndex: 0, toIndex: 1 , color: Colors.white)
                  ],
                  titlesData: FlTitlesData(
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      axisNameWidget: Text("X Axis" , style: TextStyle(color: Colors.white , fontSize: 18),),
                      axisNameSize: 33,
                      sideTitles: SideTitles(
                        showTitles: true ,
                        reservedSize: 30,
                        interval: 2
                      )
                    ),
                    leftTitles: AxisTitles(
                      axisNameSize: 33,
                      axisNameWidget: Text("Y axis" , style: TextStyle(color: Colors.white , fontSize: 18),),
                      sideTitles: SideTitles(
                        showTitles: true ,
                        reservedSize: 30,
                        interval: 1
                      )
                    )
                  ),
                  extraLinesData: ExtraLinesData(
                    horizontalLines: [
                      HorizontalLine(y: 6 , color: Colors.white , dashArray: [18,18])
                    ],
                    verticalLines: [
                      VerticalLine(x: 6 , color: Colors.white , dashArray:[18,18] )
                    ]
                  ),
                  lineTouchData: LineTouchData(
                    enabled: true
                  ),
                  rangeAnnotations: RangeAnnotations(
                    horizontalRangeAnnotations: [
                      HorizontalRangeAnnotation(y1: 4, y2: 6 , color: Colors.yellow.withOpacity(0.5))
                    ],
                  ),
                  minX: 0,
                  maxX: 10,
                  minY: 0,
                  maxY: 10,
                  backgroundColor: Colors.teal.withOpacity(0.1),

                  borderData: FlBorderData(show: true , border: Border.all(color: Colors.white)),
                  gridData: FlGridData(show: true),
                  lineBarsData: [
                    //line 2
                    LineChartBarData(
                        color: Colors.white,
                        gradient: LinearGradient(colors: [
                          Colors.blue,
                          Colors.redAccent,
                          Colors.yellow
                        ]),
                        barWidth: 5,
                        isCurved: false,
                        isStrokeCapRound: true,
                        isStrokeJoinRound: true,
                        // belowBarData: BarAreaData(
                        //     show: true,
                        //     color: Colors.blue.withOpacity(0.3)
                        // ),
                        // aboveBarData: BarAreaData(
                        //     show: true,
                        //     color: Colors.yellow.withOpacity(0.2)
                        // ),
                        // dashArray: [18,18],
                        dotData: FlDotData(
                            show: true,
                            getDotPainter: (spot, percent, barData, index) => FlDotSquarePainter(
                                color: Colors.white,
                                size: 6
                            )
                        ),
                        // shadow: Shadow(color: Colors.white , blurRadius: 10),
                        isStepLineChart: false,
                        spots: [
                         FlSpot(0,5),
                          FlSpot(1, 2),
                        FlSpot(2, 4),
                          FlSpot(3, 2),
                        FlSpot(4, 4),
                          FlSpot(5, 3),
                        FlSpot(6, 5),
                        FlSpot(7, 3),
                          FlSpot(8, 7),
                        FlSpot(9, 2),
                        ]
                    ),

                    //line1
                    LineChartBarData(
                      color: Colors.white,
                      gradient: LinearGradient(colors: [
                        Colors.blue,
                        Colors.redAccent,
                        Colors.yellow
                      ]),
                      barWidth: 5,
                      isCurved: false,
                      isStrokeCapRound: true,
                      isStrokeJoinRound: true,
                      // belowBarData: BarAreaData(
                      //   show: true,
                      //   color: Colors.blue.withOpacity(0.3)
                      // ),
                      // aboveBarData: BarAreaData(
                      //   show: true,
                      //   color: Colors.yellow.withOpacity(0.2)
                      // ),
                     // dashArray: [18,18],
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) => FlDotSquarePainter(
                            color: Colors.white,
                            size: 6
                          )
                        ),
                     // shadow: Shadow(color: Colors.white , blurRadius: 10),
                      isStepLineChart: false,
                      spots: [
                        FlSpot(0, 0),
                        FlSpot(1, 1.5),
                        FlSpot(2, 1.4),
                        FlSpot(3, 3.2),
                        FlSpot(4, 2),
                        FlSpot(5, 4),
                        FlSpot(6, 3),
                        FlSpot(7, 5),
                        FlSpot(8, 3.1),
                        FlSpot(9, 7),
                      ]
                    )
                  ]
                )
              ),
            ),
          ),
        ),
      ),

    );
  }
}
