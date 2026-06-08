import 'package:flutter/material.dart'; 
 
void main() { 
  runApp(MyApp()); 
} 
 
// Main App 
class MyApp extends StatelessWidget { 
  @override 
  Widget build(BuildContext context) { 
    return MaterialApp( 
      debugShowCheckedModeBanner: false, 
      title: 'CV Generator', 
      home: CvFormPage(), 
    ); 
  } 
} 
 
class CvFormPage extends StatefulWidget { 
  @override 
  _CvFormPageState createState() => _CvFormPageState(); 
} 
 
class _CvFormPageState extends State<CvFormPage> { 
  
  final _formKey = GlobalKey<FormState>(); 
 
  
  final TextEditingController nameController = TextEditingController(); 
  final TextEditingController sectionController = 
TextEditingController(); 
  final TextEditingController departmentController = 
TextEditingController(); 
  final TextEditingController idController = TextEditingController(); 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar( 
        title: Text("CV Generator"), 
        centerTitle: true, 
      ), 
      body: Padding( 
        padding: const EdgeInsets.all(16.0), 
        child: Form( 
          key: _formKey, 
          child: Column( 
            children: [ 
 
              // Name 
              TextFormField( 
                controller: nameController, 
                decoration: InputDecoration(labelText: "Name"), 
                validator: (value) { 
                  if (value == null || value.isEmpty) { 
                    return "Please enter your name"; 
                  } 
                  return null; 
                }, 
              ), 
 
              // Section 
              TextFormField( 
                controller: sectionController, 
                decoration: InputDecoration(labelText: "Section"), 
                validator: (value) { 
                  if (value == null || value.isEmpty) { 
                    return "Please enter section"; 
                  } 
                  return null; 
                }, 
              ), 
 
              // Department 
              TextFormField( 
                controller: departmentController, 
                decoration: InputDecoration(labelText: "Department"), 
                validator: (value) { 
                  if (value == null || value.isEmpty) { 
                    return "Please enter department"; 
                  } 
                  return null; 
                }, 
              ), 
 
              // National ID 
              TextFormField( 
                controller: idController, 
                decoration: InputDecoration(labelText: "National ID"), 
                keyboardType: TextInputType.number, 
                validator: (value) { 
                  if (value == null || value.length != 14) { 
                    return "National ID must be 14 digits"; 
                  } 
                  return null; 
                }, 
              ), 
 
              SizedBox(height: 20), 
 
              // Button 
              ElevatedButton( 
                child: Text("Generate CV"), 
                onPressed: () { 
                  if (_formKey.currentState!.validate()) { 
                    Navigator.push( 
                      context, 
                      MaterialPageRoute( 
                        builder: (context) => CvResultPage( 
                          name: nameController.text, 
                          section: sectionController.text, 
                          department: departmentController.text, 
                          nationalId: idController.text, 
                        ), 
                      ), 
                    ); 
                  } 
                }, 
              ), 
            ], 
          ), 
        ), 
      ), 
    ); 
  } 
} 
 
 
class CvResultPage extends StatelessWidget { 
  final String name; 
  final String section; 
  final String department; 
  final String nationalId; 
 
  CvResultPage({ 
    required this.name, 
    required this.section, 
    required this.department, 
    required this.nationalId, 
  }); 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar( 
        title: Text("Generated CV"), 
        centerTitle: true, 
      ), 
      body: Padding( 
        padding: const EdgeInsets.all(20.0), 
        child: Card( 
          elevation: 5, 
          child: Padding( 
            padding: const EdgeInsets.all(20.0), 
            child: Column( 
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [ 
                Center( 
                  child: Text( 
                    "CURRICULUM VITAE", 
                    style: TextStyle(fontSize: 22, fontWeight: 
FontWeight.bold), 
                  ), 
                ), 
                Divider(), 
 
                Text("Name: $name"), 
                Text("Section: $section"), 
                Text("Department: $department"), 
                Text("National ID: $nationalId"), 
              ], 
            ), 
          ), 
        ), 
      ), 
    ); 
  } 
} 