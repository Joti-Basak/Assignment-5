import 'package:flutter/material.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'conts/app_text_style.dart';

class TasbihCounterPage extends StatefulWidget {
  const TasbihCounterPage({super.key});

  @override
  State<TasbihCounterPage> createState() => _TasbihCounterPageState();
}

class _TasbihCounterPageState extends State<TasbihCounterPage> {
  final StopWatchTimer _stopWatchTimer = StopWatchTimer();
  int startClickCount = 0;
  bool isSwitched = false;

  @override
  void dispose() {
    _stopWatchTimer.dispose();
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      startClickCount++;
      isSwitched = true; //  increase count
    });
    _stopWatchTimer.onStartTimer();
  }

  void _stopTimer() {
    setState(() {
      isSwitched = false; //  turn switch OFF
    });
    _stopWatchTimer.onStopTimer();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: Image.asset("assets/images/arrow-back-outline.png"),
        title: Text(
          "Tasbih Counter",
          style: AppTextStyle.titleBlack16,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFCEC5D8).withOpacity(0.76),
                  image: DecorationImage(
                      image: AssetImage("assets/images/Layer 2.png"))),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 447,
               // width: 328,
               width: double.infinity,
             // width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                      image:
                          AssetImage("assets/images/tasbih_counter_img.png"),
                  fit: BoxFit.fitWidth)),
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 44),
                  Text(
                    "الله أكبر",
                    style: AppTextStyle.tasbihText1,
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                      height: 24,
                      width: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Color(0xFFFFFFFF).withOpacity(0.65),
                      ),
                      child: Center(
                        child: StreamBuilder<int>(
                          stream: _stopWatchTimer.rawTime,
                          initialData: 0,
                          builder: (context, snapshot) {
                            final displayTime = StopWatchTimer.getDisplayTime(
                              snapshot.data!,
                              milliSecond: false,
                            );
                            return Text(
                              displayTime,
                              style: AppTextStyle.tasbihText2,
                            );
                          },
                        ),
                        //Text("0:00:40", style: AppTextStyle.tasbihText2,),
                      )),
                  SizedBox(
                    height: 35,
                  ),
                  Text(
                    "Tasbih Counter",
                    style: AppTextStyle.tasbihText3,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    "$startClickCount",
                    style: AppTextStyle.tasbihText4,
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Transform.scale(
                    scale: 1.2,
                    child: Switch(
                       activeThumbColor: Color(0xFFCEC5D8),
                            activeTrackColor: Color(0xFF432960),
                           inactiveThumbColor: Color(0xFFCEC5D8),
                            inactiveTrackColor: Color(0xFF6A4B8E),
                      value: isSwitched,
                      onChanged: (value) {
                        setState(() {
                          isSwitched = value;
                        });


                        if (value) {
                          _stopWatchTimer.onStartTimer();
                          startClickCount++;
                        } else {
                          _stopWatchTimer.onStopTimer();
                        }
                      },
                    ),
                    // child:
                    //    Switch(
                    //      value: true,
                    //      onChanged: (value) {},
                    //      activeColor: Color(0xFFCEC5D8),
                    //      activeTrackColor: Color(0xFF432960),
                    //      inactiveThumbColor: Color(0xFFCEC5D8),
                    //      inactiveTrackColor: Color(0xFF6A4B8E),
                    //    )
                  ),
                  SizedBox(
                    height: 35,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Row(
                      children: [
                        ElevatedButton(
                          onPressed: () => _stopWatchTimer.onResetTimer(),
                          style: ElevatedButtonStyle.ElevatedButton1,
                          child: Image.asset(
                            'assets/images/refresh-outline.png',
                          ),
                        ),
                        Spacer(),
                        ElevatedButton(
                            onPressed: _stopTimer,
                            style: ElevatedButtonStyle.ElevatedButton1,
                            child: Text(
                              "Stop",
                              style: AppTextStyle.tasbihText5,
                            )),
                        Spacer(),
                        ElevatedButton(
                          onPressed: _startTimer,
                          style: ElevatedButtonStyle.ElevatedButton1,
                          child: Image.asset(
                            'assets/images/Vector (1).png',
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              "Add Theme",
              style: AppTextStyle.addTheme,
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 170,
                 // width: MediaQuery.of(context).size.width/2-16,
                  decoration: BoxDecorationStyle.BoxDecoration1,
                  child: Image.asset("assets/images/Group 15.png",fit: BoxFit.cover,),
                ),

                Container(
                  height: 170,

                 // width: MediaQuery.of(context).size.width/2-16,
                  decoration: BoxDecorationStyle.BoxDecoration1,
                  child: Image.asset("assets/images/Group 19.png",fit: BoxFit.cover,),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
