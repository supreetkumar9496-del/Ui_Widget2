import 'package:flutter/material.dart';


class Day19 extends StatefulWidget {
  const Day19({super.key});

  @override
  State<Day19> createState() => _Day19State();
}

class _Day19State extends State<Day19> {

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Stack(
              children: [
                Positioned(
                    child:
                Container(
                  height: 500,
                  //color: Colors.yellow,
                  child: Stack(
                    children: [
                      Positioned(child:
                          Container(
                            decoration: BoxDecoration(
                                //color: Colors.red,
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                  image:
                                  NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEQnE44KMbJDrlWFeHZ_Cud7yp12vSTlr-4A&s")
                              )
                            ),

                            //color: Colors.red,
                            height: 450,
                          ),

                      ),

                      // 🔙 Back Arrow (Top Left)
                      Positioned(
                        top: 40,
                        left: 16,
                        child: CircleAvatar(
                          backgroundColor: Colors.black.withOpacity(0.5),
                          child: IconButton(
                            icon: Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ),

                      // ❤️ Heart Icon (Top Right)
                      Positioned(
                        top: 40,
                        right: 16,
                        child: CircleAvatar(
                          backgroundColor: Colors.black.withOpacity(0.5),
                          child: Icon(
                            Icons.favorite_border,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                          right: 24,
                          child:
                          CircleAvatar(
                            backgroundImage:NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlJLr4QVnDNDY6WIITLMSdmxO-acWeb5wfug&s"),
                            radius: 50,
                          )

                      ),
                    ],
                  ),
                )),

              ],
            ),
            Container(
              padding: EdgeInsets.all(10),
              //color: Colors.blue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Madrid City Tour For Designers',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10,),
                  Text('This a Random Description of the topic',
                    style: TextStyle(fontSize: 15, color: Colors.grey.shade200),
                  ),
                ],

              ),
            ),
            Container(
              height: 50,
              child:
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  rowIconText('20', Icons.favorite_rounded),
                  rowIconText('34', Icons.upload),
                  rowIconText('82', Icons.message),
                  rowIconText('295', Icons.face),




                ],
              ),
            ),
            Divider(),
            Container(
              padding: EdgeInsets.all(10),
              child: Text("Random texts usually refer to placeholder text like Lorem Ipsum design scam messages (smishing), or software-generated gibberish for testing, all designed to mimic real text without conveying meaning to focus on layout or test systems."),
            )
          ],
        ),
      ),
    );
  }

  Widget rowIconText(String text, IconData icon){
    return   Row(
      children: [
        Text(text,style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
        SizedBox(width: 5,),
        Icon(icon),

      ],
    );
  }
}


