import 'package:flutter/material.dart';
/* the purpose of this syntax is to import the flutter material design library widgets
 tools for building the material to design a UI.
 import - dart keyword to include external libraries

 package:dart keyword to involve external library
 package:flutter - refers to the material package that come with flutter

 this is essential for building a flutter apps w/a standard UI:
 * **/

void main(){ // it is a entry point of a flutter app
   runApp(const MyApp()); // runApp() that initialize the app and attached the root widget(MyApp)to the
  // create an instance of the Myapp widget, that cont for compile-time (immutable)
}

class MyApp extends StatelessWidget {
  //MyApp is a custom that extends
  //statelesswidget - base class for widgers that do not
  const MyApp({super.key}); // construction

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:'Hmanga App',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const MyHomePage(),//initial screen
    );
  }

}


class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('HManga App'),
      ),
      backgroundColor: Colors.lightBlue,
      body: Center(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           Image.asset('assets/mangaImage.jpg',
            width:400,
            height: 300,
           ),
           const SizedBox(height:3),
           const Text(
               'The Greatest Estate Designer',
               style: TextStyle(fontSize:24,fontWeight: FontWeight.bold,)
           ),

           const Text(
               'Synopsis',
               style: TextStyle(fontSize:24,fontWeight: FontWeight.bold,)
           ),

           const Text(
               'There is no bigger scum of the earth than Lloyd Frontera. He is the eldest son, yet all he does is drink and intimidate others, depleting what little is left of his family\'s wealth. The Fronteras\' knight, Javier Asrahan, is destined to become a renowned swordmaster, '
                   'and Lloyd\'s family will face pitiful deaths as their entire land falls to ruin under insurmountable debt.Though at some point Kim Suho was an average civil engineering student in Korea, he suddenly wakes up on a dirt road as none other than Lloyd, an ungrateful '
                   'hooligan from the beginning of a book following Javier, the protagonist. While a sassy status window offers some clarity about his new identity, Suho is rather worried about his imminent downfall.To avoid becoming a beggar—and ultimately lead a sweet and comfortable '
                   'life—Suho decides to fix Lloyd\'s scumbag image. With his engineering expertise and magical construction skills boost, Suho introduces modern innovations and city developments to this medieval-like world, drastically improving the people\'s quality of life—all for a nice sum of money.',
               style: TextStyle(fontSize:19),
              textAlign: TextAlign.center,

           ),

         ],
        )
      ),
    );
  }
}

