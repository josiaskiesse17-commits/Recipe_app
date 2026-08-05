import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';



class SettingsScreen extends StatelessWidget {


  const SettingsScreen({
    super.key,
  });



  @override
  Widget build(BuildContext context) {


    final provider =
        Provider.of<ThemeProvider>(context);



    return Scaffold(

      appBar: AppBar(
        title: const Text("Settings"),
      ),


      body: SwitchListTile(

        title: const Text("Dark mode"),


        value: provider.isDark,


        onChanged: (value){

          provider.toggleTheme(value);

        },


      ),

    );

  }

}