import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';


class AnimatedTextWidget extends StatelessWidget {
  const AnimatedTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animated Text'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedTextKit(

              animatedTexts: [
                TypewriterAnimatedText('Discipline is the best tool',textStyle: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold),
                ),

              ],
              totalRepeatCount: 4,
              pause: Duration(microseconds: 200),
              displayFullTextOnTap: true,
              stopPauseOnTap: true,

            ),

            AnimatedTextKit(

              animatedTexts: [
                RotateAnimatedText('HELLO',
                textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.w600,
                color: Colors.red),
                ),

                RotateAnimatedText('World',
                  textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),

                RotateAnimatedText('HELLO BEAUTIFULL',
                  textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
                  color: Colors.pink),
                ),


              ],
             // totalRepeatCount: 4,
             // pause: Duration(microseconds: 200),
              //displayFullTextOnTap: true,
             // stopPauseOnTap: true,

            ),

            AnimatedTextKit(animatedTexts: [
              WavyAnimatedText('HELLO WORLD',   textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
                  color: Colors.pink),),
              WavyAnimatedText('HELLO WORLD',   textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
                  color: Colors.pink),),
            ])

          ],
        ),
      ),
    );
  }
}
