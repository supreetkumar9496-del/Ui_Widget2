import 'package:flutter/material.dart';


class NetflixWidget extends StatelessWidget {
  const NetflixWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(child:
          SingleChildScrollView(
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Image.asset(
                    "assets/netflix.png",
                    height: 50,
                    fit: BoxFit.contain,
                  ),

                      Row(
                        children: [
                          Icon(Icons.search, color: Colors.white,),
                          SizedBox(width: 15,),
                          CircleAvatar(
                            backgroundColor: Colors.grey,
                            radius: 12,
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Stack(
                  children: [
                    Image.asset(
                      "assets/banner2.jpg",
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    Container(
                      height: 230,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Colors.black, Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 20,
                        left: 16,
                        child: Column(
                          children: [
                            Text(
                              "Your Next Watch",
                              style: TextStyle(color: Colors.white70),
                            ),
                            SizedBox(height: 2,),
                            Text(
                              "REBEL MOON",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            SizedBox(height: 10,),
                            Row(
                              children: [
                                ElevatedButton(
                                    onPressed: (){

                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                    ),
                                     child: Text(
                                       "Play",
                                       style: TextStyle(color: Colors.black),
                                     ),
                                ),
                                SizedBox(width: 10,),
                                OutlinedButton(
                                    onPressed: (){},
                                    style: OutlinedButton.styleFrom(
                                      side: BorderSide(color: Colors.white)
                                    ),
                                    child: Text(
                                      "More Info",style: TextStyle(color: Colors.white),
                                    ),
                                ),
                              ],
                            )
                          ],
                        )
                    )
                  ],
                ),

                SizedBox(height: 20,),

                movieRow("Continue Watching"),
                movieRow("Trending Now"),
                movieRow("Top 10"),
              ],
            ),
          )
      ),
    );
  }
}

Widget movieRow(String title){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      SizedBox(height: 10,),
      SizedBox(
        height: 160,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            movieCard("assets/movie1.jpg"),
            movieCard("assets/movie2.jpg"),
            movieCard("assets/movie3.jpg"),
            movieCard("assets/movie4.jpg"),
          ],
        ),
      ),
      SizedBox(height: 20,)
    ],
  );

  }

Widget movieCard(String image){
  return Padding(
    padding: EdgeInsetsGeometry.only(left: 16),
    child: ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(8),
      child: Image.asset(
        image,
        width: 110,
        height: 160,
        fit: BoxFit.cover,
      ),
    ),
  );
}
