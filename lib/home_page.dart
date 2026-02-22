import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),

        title: Text('Lala'),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
         IconButton(onPressed: (){}, icon: Icon(Icons.notifications_active))
        ],
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: Container(
              decoration:BoxDecoration(
                borderRadius: BorderRadiusDirectional.only(
                 topStart:  Radius.circular(20.0,),
                ),
              ) ,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Stack(
                alignment:AlignmentDirectional.bottomEnd ,
                children: [
                  Image(
                    image: NetworkImage(
                    'https://images.pexels.com/photos/36753/flower-purple-lical-blosso.jpg?cs=srgb&dl=pexels-pixabay-36753.jpg&fm=jpg'
                ),
                  height: 200.0,
                  width: 200.0,
                  fit:BoxFit.cover,
                ),
                  Container(
                    padding:EdgeInsets.symmetric(
                      vertical: 10,
                    ) ,
                    width: 200,
                    color: Colors.blueAccent,
                    child: Text(
                      'Flower',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.0,
                      ),
                    ),
                  ),
                ]
              ),
            ),
          ),
        ],
      ),
    );
  }
}
