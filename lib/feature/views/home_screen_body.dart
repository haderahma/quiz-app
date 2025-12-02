import 'package:flutter/material.dart';
import 'package:quiz_app/core/theme/colors_app.dart';
import 'package:quiz_app/feature/models/model.dart';

class HomeScreenBody extends StatefulWidget {
   int index;

   HomeScreenBody({super.key, required this.index});
 
  @override
  State<HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<HomeScreenBody> {
  int? selectedIndex;
  int score = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.ColorBlack,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Simple Quiz App",style: TextStyle(
                color: ColorsApp.ColorWhite,
                fontSize: 23,
                fontWeight: FontWeight.bold
              ),),
              const SizedBox(height: 20,),

              Row(
                children: [
                  Text("Question ${widget.index + 1} / ${question.length}",
                  style: TextStyle(
                    color: ColorsApp.ColorWhite,
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),),
                ],
              ),
              Spacer(),
              Stack(clipBehavior: Clip.none,
                children: [
                Container(
                  alignment: Alignment.center,
                  height: 100,
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: ColorsApp.ColorWhite,
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child:  Text("${question[widget.index].question} ",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ColorsApp.ColorBlack,
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),),
                ),
                Positioned(
                  left: -35,
                  top: 14,
                  child: CircleAvatar(radius: 35,
                  backgroundColor: ColorsApp.ColorBlack,)),
                  Positioned(
                  right: -35,
                  top: 14,
                  child: CircleAvatar(radius: 35,
                  backgroundColor: ColorsApp.ColorBlack,)),
                  Positioned(
                  left: MediaQuery.of(context).size.width / 2 - 45,
                  top: -35,
                  child: CircleAvatar(radius: 35,
                  backgroundColor: ColorsApp.ColorWhite,
                  child: Icon(Icons.check, color: ColorsApp.Colorgreen,),))

              ],),
              const SizedBox(height: 100,),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) { 
                return InkWell(onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                  
                },
                  child: Container(height: 60,
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: selectedIndex == index 
                    ? ColorsApp.Coloramber
                    : ColorsApp.ColorWhite
                  ),
                  child: Center(
                    child: Text("${question[widget.index].answer.keys.toList()[index]} ",
                    textAlign: TextAlign.center,
                        style: TextStyle(
                          color: selectedIndex == index 
                         ? ColorsApp.ColorWhite
                         : ColorsApp.ColorBlack,
                          fontSize: 20,
                          fontWeight: FontWeight.bold
                        ),),
                  ),
                  ),
                ); }, separatorBuilder: (BuildContext context, int index) {
                  return const SizedBox(height: 10,);
                  },
                 itemCount: question[widget.index].answer.length,
              ),
              const SizedBox(height: 40,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsApp.ColorWhite,
                  fixedSize: Size(MediaQuery.of(context).size.width, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)
                  )
                ),
                onPressed: (){
                  setState(() {
                    question[widget.index].answer.values.toList()[selectedIndex!] == true
                    ? score++
                    : score;
                    if(widget.index < question.length -1){
                      widget.index++; 
                    }else{
                       showDialog(context: context, builder: (context){
                        return AlertDialog(
                          title: Text("answer",style: TextStyle(
                          color: ColorsApp.ColorBlack,
                         fontSize: 18,
                         fontWeight: FontWeight.bold
                        ),),
                        content: Text("your score is $score",style: TextStyle(
                          color: ColorsApp.ColorBlack,
                         fontSize: 18,
                         fontWeight: FontWeight.bold
                        ),),
                        actions: [
                          TextButton(onPressed: (){
                            Navigator.pop(context);
                            selectedIndex = null;
                            widget.index = 0;
                            score = 0;
                          }, 
                          child:Text("OK",style: TextStyle(
                          color: ColorsApp.Colorgreen,
                         fontSize: 18,
                         fontWeight: FontWeight.bold
                        ),), )
                        ],
                        );
                       });
                    }
                    selectedIndex = null;

                  });
                 
              }, 
              child: Text( question.length -1 == widget.index ? "S u b m i t" : "N e x t",
                  style: TextStyle(
                    color: ColorsApp.ColorBlack,
                    fontSize: 26,
                    fontWeight: FontWeight.bold
                  ),),
              ),
              Spacer()
            ],
          ),
        ),
      ),
    );
  }
}