
import 'package:contact_viewer/model/contact.dart';
import 'package:contact_viewer/provider/contact_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class ContactViewScreen extends StatefulWidget {
  const ContactViewScreen({super.key});

  @override
  State<ContactViewScreen> createState() => _ContactViewScreenState();
}

class _ContactViewScreenState extends State<ContactViewScreen> {

  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();


  @override
  Widget build(BuildContext context) {
    final contactProvider = context.watch<ContactProvider>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Contact Viewing App"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(

              children: [
                Expanded(child: SizedBox()),
                InkWell(
                    onTap: ()async{
                      showDialog<void>(
                          context: context,
                          builder: (BuildContext context){
                            return AlertDialog(
                              title: const Text('Please provide the following details to add a contact'),
                              content: Container(
                                height: 200,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Name"),
                                    TextFormField(
                                      controller: name,
                                      decoration: InputDecoration(

                                          hint: Text('Enter your name')
                                      ),
                                    ),
                                    SizedBox(height: 12,),
                                    Text("Phone"),
                                    TextFormField(
                                      controller: phone,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly
                                      ],
                                      decoration: InputDecoration(
                                          hint: Text('Enter your number')
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              actions: [
                                TextButton(
                                    onPressed: (){
                                      Navigator.pop(context);
                                    }, child: Text("Cancel")),
                                TextButton(
                                    onPressed: ()async{
                                      if(name.text.isNotEmpty && phone.text.isNotEmpty){
                                        final contact =  Contact(number: phone.text, name: name.text);
                                        contactProvider.contacts.add(contact);
                                        await contactProvider.saveContacts();
                                        await contactProvider.getContacts();
                                        name.clear();
                                        phone.clear();

                                        Navigator.pop(context);
                                      }
                                      else{
                                        SnackBar(content: Text('Please enter all the data'),);
                                      }

                                    }, child: Text("Add"))
                              ],
                            );
                          });
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.add, color: Colors.white,),
                          SizedBox(width: 8,),
                          Text("Add Contacts",style: TextStyle(color: Colors.white),),
                        ],
                      ),

                    ),

                ),
                SizedBox(width: 8,),
              ],
            ),
            SizedBox(height: 20,),
            if(contactProvider.isLoading)
              Center(child: CircularProgressIndicator(),),
            if(contactProvider.contacts.isNotEmpty)...[
              Text("All Contacts"),
              SizedBox(height: 10,),
              Expanded(
                  child: ListView.builder(
                      itemCount: contactProvider.contacts.length,
                      itemBuilder: (BuildContext context,i){
                        return ListTile(
                          tileColor: Colors.blue,
                          title: Text(contactProvider.contacts[i].name!,style: TextStyle(color: Colors.white,),),
                          subtitle: Text(contactProvider.contacts[i].number!,style: TextStyle(color: Colors.white,),),
                        );
                      })
              )
            ]

            else
              Center(child: Text("No contacts saved at this moment"),)
          ],
        ),
      ),
    );
  }
}
