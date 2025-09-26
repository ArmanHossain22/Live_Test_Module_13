import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController numberController = TextEditingController();
    List<Map<String, dynamic>> contactList = [
      {
        "name" : "Arman",
        "number" : "01776284952"
      },
      {
        "name" : "Nijhum",
        "number" : "01728831295"
      },
      {
        "name" : "Abir",
        "number" : "01913334225"
      },
      {
        "name" : "Kamran",
        "number" : "01674409919"
      },
      {
        "name" : "Aditya",
        "number" : "01688806633"
      }
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Contact List",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color: Colors.blueGrey,
                      width: 0.5
                    )
                  ),
                  hintText: "Name"
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: numberController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide(
                          color: Colors.blueGrey,
                          width: 0.5
                      )
                  ),
                  hintText: "Number"
                ),
                maxLength: 11,
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                  onPressed: (){

                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white
                  ),
                  child: Center(
                    child: Text(
                      "Add",
                      style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  )
              ),
              const SizedBox(height: 8),
              contactList.length > 1 ? contactContainer(contactList) : const SizedBox()
            ],
          ),
        ),
      ),
    );
  }

  Widget contactContainer(List<Map<String, dynamic>> contactList)
  {
    return Column(
      children: contactList.map((contact) {
        return Container(
          margin: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(4)
          ),
          child: ListTile(
            leading: Icon(Icons.person),
            title: Text(
              contact['name'],
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold
              ),
            ),
            subtitle: Text(contact['number']),
            trailing: Icon(Icons.phone, color: Colors.blue),
          ),
        );
      }).toList()
    );
  }
}
