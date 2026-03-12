import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/task_card.dart';
import '../services/firebase_service.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget {

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  double? temperature;
  String? city;
  String? icon;

  @override
  void initState() {
    super.initState();
    loadWeather();
  }

  loadWeather() async {

    var weather = await getWeather();

    setState(() {
      temperature = weather["temp"];
      city = weather["city"];
      icon = weather["icon"];
    });
  }

  Stream<QuerySnapshot> getTasks(){
    return FirebaseFirestore.instance.collection("tasks").snapshots();
  }

  addNewTask(){

    if(titleController.text.isEmpty) return;

    addTask(
      titleController.text,
      descriptionController.text
    );

    titleController.clear();
    descriptionController.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Gestor de Tareas"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          /// TARJETA CLIMA
          Card(
            margin: EdgeInsets.all(15),

            child: Padding(
              padding: EdgeInsets.all(20),

              child: temperature == null
                  ? CircularProgressIndicator()
                  : Row(

                      mainAxisAlignment: MainAxisAlignment.spaceAround,

                      children: [

                        Image.network(
                          "https://openweathermap.org/img/wn/$icon@2x.png",
                          width: 60,
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              city ?? "",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold
                              ),
                            ),

                            Text(
                              "${temperature!.toStringAsFixed(1)} °C",
                              style: TextStyle(fontSize: 18),
                            )
                          ],
                        )
                      ],
                    ),
            ),
          ),

          /// TITULO
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),

            child: TextField(
              controller: titleController,

              decoration: InputDecoration(
                hintText: "Título de la tarea",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          SizedBox(height:10),

          /// DESCRIPCION
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),

            child: TextField(
              controller: descriptionController,

              decoration: InputDecoration(
                hintText: "Descripción",
                border: OutlineInputBorder(),

                suffixIcon: IconButton(
                  icon: Icon(Icons.add),
                  onPressed: addNewTask,
                )
              ),
            ),
          ),

          SizedBox(height:10),

          /// LISTA TAREAS
          Expanded(
            child: StreamBuilder<QuerySnapshot>(

              stream: getTasks(),

              builder:(context,snapshot){

                if(!snapshot.hasData){
                  return Center(child:CircularProgressIndicator());
                }

                var tasks = snapshot.data!.docs;

                if(tasks.isEmpty){
                  return Center(
                    child: Text("No hay tareas todavía"),
                  );
                }

                return ListView.builder(

                  itemCount: tasks.length,

                  itemBuilder:(context,index){

                    var task = tasks[index];

                    return Dismissible(

                      key: Key(task.id),

                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.only(left:20),
                        child: Icon(Icons.delete,color:Colors.white),
                      ),

                      direction: DismissDirection.startToEnd,

                      onDismissed: (direction){
                        deleteTask(task.id);
                      },

                      child: TaskCard(

                        title: task["title"],
                        description: task["description"],
                        date: (task["date"] as Timestamp).toDate(),

                        onEdit: (){

                          titleController.text = task["title"];
                          descriptionController.text = task["description"];

                          showDialog(
                            context: context,

                            builder:(context){

                              return AlertDialog(

                                title: Text("Editar tarea"),

                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [

                                    TextField(
                                      controller: titleController,
                                      decoration: InputDecoration(
                                        labelText: "Título"
                                      ),
                                    ),

                                    TextField(
                                      controller: descriptionController,
                                      decoration: InputDecoration(
                                        labelText: "Descripción"
                                      ),
                                    ),
                                  ],
                                ),

                                actions: [

                                  TextButton(
                                    child: Text("Cancelar"),
                                    onPressed: (){
                                      Navigator.pop(context);
                                    },
                                  ),

                                  ElevatedButton(
                                    child: Text("Guardar"),

                                    onPressed: (){

                                      updateTask(
                                        task.id,
                                        titleController.text,
                                        descriptionController.text
                                      );

                                      Navigator.pop(context);
                                    },
                                  )
                                ],
                              );
                            }
                          );
                        },
                      ),
                    );
                  }
                );
              }
            ),
          )
        ],
      ),
    );
  }
}