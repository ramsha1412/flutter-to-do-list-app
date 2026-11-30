import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  List<String> tasks = [];
  bool showController = false;
  bool showBtn = true;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text('To-Do List',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w500,
        ),),
        bottom: PreferredSize(preferredSize: Size.fromHeight(1.0), child: 
        Container(
          color: Colors.grey.shade400,
          height: 1.0,
        )),
      ),
      
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Write and Update your to-do list',
              style: TextStyle(
                fontSize: 20,
              ),),
              SizedBox(height: 20,),
              if(showBtn)...[
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      showController = true;
                      showBtn = false;
                  });
                },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    elevation: 6,
                    shadowColor: Colors.grey.shade500,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    )
                  ),
                  child: Text('Add new',
                    style: TextStyle(
                      fontSize: 16,
                    )),
                  
                ),
                
              ],
              SizedBox(height: 20,),
              if(showController)...[
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: 'New Task',
                    hintStyle: TextStyle(
                      fontSize: 18,
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade400)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.teal),
                      borderRadius: BorderRadius.circular(12),
                    )
                    
                  ),
                ),
                SizedBox(height: 20,),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if(_controller.text.trim().isNotEmpty){
                      tasks.add(_controller.text);
                      _controller.clear();
                      showBtn = true;
                      showController = false;
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    elevation: 6,
                    shadowColor: Colors.grey.shade500,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    )
                  ),
                    child: Text('Add',
                    style: TextStyle(
                      fontSize: 16,
                    )),
                  ),
                ],
              SizedBox(height: 20,),
              if(tasks.isNotEmpty) 
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: Colors.white,
                      elevation: 4,
                      shadowColor: Colors.grey.shade500,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                      child: ListTile(
                        leading: Icon(Icons.check_circle_outline),
                        title: Text(tasks[index],),
                        onTap: (){
                          print(tasks[index]);
                        },
                        trailing: IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            setState(() {
                              tasks.removeAt(index);
                            });
                          },
                          )
                      ),
                    );
                  },
              )
              ],
            ),
        ),
      ),
      );
  }
}