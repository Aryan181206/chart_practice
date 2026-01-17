import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Bar extends StatelessWidget {
  const Bar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AspectRatio(aspectRatio: 1.6 ,
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.center,
            groupsSpace: 60,
            titlesData: FlTitlesData(
              rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                axisNameWidget: Text("X Axis" , style: TextStyle(color: Colors.white , fontSize: 18),),
                axisNameSize: 33,
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  interval: 1
                )
              ),
              leftTitles: AxisTitles(
                axisNameWidget: Text("X Axis" , style: TextStyle(color: Colors.white , fontSize: 18),),
                axisNameSize: 33,
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  interval: 1
              )
            ),
            ),
            backgroundColor: Colors.redAccent.withOpacity(0.1),
            gridData: FlGridData(show: true),
            borderData: FlBorderData(show: true , border: Border.all(color: Colors.white)),
            barTouchData: BarTouchData(
                enabled: true ,
                touchTooltipData: BarTouchTooltipData(
                  tooltipBgColor: Colors.black,
                  tooltipBorder: BorderSide(color: Colors.white , width: 2),
                )
           ),
            minY: 0,
            maxY: 6,
            extraLinesData: ExtraLinesData(
              horizontalLines: [
                HorizontalLine(y: 5)
              ]
            ),


            barGroups: [
              BarChartGroupData(x: 0 ,
              barsSpace: 5,
              barRods: [
                BarChartRodData(
                  toY: 5 ,
                  fromY: 0 ,
                  color: Colors.white ,
                  width: 14,
                  // borderRadius: BorderRadius.all(Radius.circular(0)),
                  // borderSide: BorderSide(color: Colors.yellow ,width: 8),
                  // borderDashArray: [18,18]
                  rodStackItems: [
                    BarChartRodStackItem(0, 3, Colors.green ) ,
                    BarChartRodStackItem(3, 5, Colors.redAccent)
                  ]
                ) ,
                BarChartRodData(toY: 2 , fromY: 0 , color: Colors.white , width: 14)
              ]
              ),
              BarChartGroupData(x: 1 , 
              barRods: [
                BarChartRodData(toY: 4  , fromY: 0 , color: Colors.white , width: 14),
                BarChartRodData(toY: 2 , fromY: 0 , color: Colors.white , width: 14),
              ])
            ]
          )
        ),),
      ),

    );
  }
}
