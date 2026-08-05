import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../services/recipe_storage.dart';



class AddRecipeScreen extends StatefulWidget {


  const AddRecipeScreen({
    super.key,
  });



  @override
  State<AddRecipeScreen> createState() =>
      _AddRecipeScreenState();


}




class _AddRecipeScreenState extends State<AddRecipeScreen> {


  final formKey =
      GlobalKey<FormState>();


  final nameController =
      TextEditingController();


  final categoryController =
      TextEditingController();


  final descriptionController =
      TextEditingController();


  final durationController =
      TextEditingController();





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title:
        const Text("Add Recipe"),

      ),





      body: Padding(


        padding:
        const EdgeInsets.all(16),



        child: Form(


          key: formKey,



          child: Column(


            children: [



              TextFormField(


                controller:
                nameController,


                decoration:
                const InputDecoration(

                  labelText:
                  "Recipe name",

                ),



                validator:(value){


                  if(value == null ||
                      value.isEmpty){

                    return "Enter recipe name";

                  }


                  return null;


                },


              ),





              TextFormField(


                controller:
                categoryController,


                decoration:
                const InputDecoration(

                  labelText:
                  "Category",

                ),



                validator:(value){


                  if(value == null ||
                      value.isEmpty){

                    return "Enter category";

                  }


                  return null;


                },


              ),






              TextFormField(


                controller:
                descriptionController,


                decoration:
                const InputDecoration(

                  labelText:
                  "Description",

                ),



                validator:(value){


                  if(value == null ||
                      value.length < 5){

                    return "Description too short";

                  }


                  return null;


                },


              ),






              TextFormField(


                controller:
                durationController,


                keyboardType:
                TextInputType.number,


                decoration:
                const InputDecoration(

                  labelText:
                  "Cooking time (minutes)",

                ),



                validator:(value){


                  if(value == null ||
                      value.isEmpty){

                    return "Enter duration";

                  }



                  if(int.tryParse(value)==null){

                    return "Enter a number";

                  }


                  return null;


                },


              ),






              const SizedBox(

                height:20,

              ),






              ElevatedButton(


                onPressed:() async {



                  if(formKey.currentState!
                      .validate()){



                    final recipe =
                    Recipe(


                      id:
                      DateTime.now()
                          .millisecondsSinceEpoch,



                      name:
                      nameController.text,



                      category:
                      categoryController.text,



                      description:
                      descriptionController.text,



                      duration:
                      int.parse(
                        durationController.text,
                      ),


                    );





                    final recipes =
                    await RecipeStorage.load();




                    recipes.add(recipe);




                    await RecipeStorage.save(
                      recipes,
                    );




                    if(context.mounted){

                      Navigator.pop(context);

                    }



                  }



                },



                child:
                const Text("Save Recipe"),


              ),




            ],


          ),


        ),


      ),


    );


  }



}