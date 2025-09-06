import 'package:bmi/screens/result_screens.dart';
import 'package:flutter/material.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  bool isMale = false;
  int sliderValue = 150;
  int weight = 60;
  int age = 26;
  @override
  Widget build(BuildContext context) {
        return Scaffold(
          bottomNavigationBar:InkWell(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder: (context)=>ResultScreens(
                height: sliderValue,
                weight: weight,
              )));
            },

            child: Container(
              height: 100,
              alignment: Alignment.center,
              color: Color(0XFFE83D67),
              child: Text(
                "Calculate",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          appBar: AppBar(
            title: Text("BMI Calculator"),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          if (!isMale) {
                            setState(() {
                              isMale = true;
                            });
                          }
                        },
                        child: Container(
                          height: 180,
                          decoration: BoxDecoration(
                            color: isMale ? Color(0xffE83D67) : Color(0xff24263B),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Icon(Icons.male, color: Colors.white, size: 120),
                              Text(
                                "Male",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          if (isMale) {
                            setState(() {
                              isMale = false;
                            });
                          }
                        },
                        child: Container(
                          height: 180,
                          decoration: BoxDecoration(
                            color: !isMale ? Color(0xffE83D67) : Color(0xff24263B),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Icon(Icons.female, color: Colors.white, size: 120),
                              Text(
                                "Female",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  height: 189,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xff333244),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Height",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: sliderValue.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: "cm",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Slider(
                        activeColor: Color(0XFFE83D67),
                        min: 0,
                        max: 300,
                        value: sliderValue.toDouble(),
                        onChanged: (value) {
                          setState(() {
                            sliderValue = value.toInt();
                          });
                        },
                      )
                    ],
                  ),
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: 180,
                      width: 155,
                      decoration: BoxDecoration(
                        color: Color(0XFF24263B),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Weight",
                            style: TextStyle(
                              color: Color(0xff8B8C9E),
                              fontSize: 20,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          Text(
                            weight.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    weight--;
                                  });
                                },
                                child: CircleAvatar(
                                  backgroundColor: Color(0XFF8B8C9E),
                                  child: Icon(Icons.remove,
                                      color: Colors.white, size: 28),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    weight++;
                                  });
                                },
                                child: CircleAvatar(
                                  backgroundColor: Color(0XFF8B8C9E),
                                  child: Icon(Icons.add,
                                      color: Colors.white, size: 28),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 180,
                      width: 155,
                      decoration: BoxDecoration(
                        color: Color(0XFF24263B),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Age",
                            style: TextStyle(
                              color: Color(0xff8B8C9E),
                              fontSize: 20,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          Text(
                            age.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    age--;
                                  });
                                },
                                child: CircleAvatar(
                                  backgroundColor: Color(0XFF8B8C9E),
                                  child: Icon(Icons.remove,
                                      color: Colors.white, size: 28),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    age++;
                                  });
                                },
                                child: CircleAvatar(
                                  backgroundColor: Color(0XFF8B8C9E),
                                  child: Icon(Icons.add,
                                      color: Colors.white, size: 28),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
    );
  }
}
