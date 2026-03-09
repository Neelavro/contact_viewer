

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/contact.dart';

class ContactProvider extends ChangeNotifier{



  List<Contact> contacts = [];
  bool contact = false;
  bool isLoading = false;

  Future<void>saveContacts()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    List map = contacts.map(
            (contact) => contact.toJson()
    ).toList();
    print(map);
    String data = jsonEncode({"data": map});
    print(data);
   await sharedPreferences.setString('contact_list', data);

  }


  Future getContacts()async{
    isLoading = true;
    notifyListeners();
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    contact = sharedPreferences.containsKey('contact_list');
    if(contact){
      final x = await sharedPreferences.getString('contact_list');
      List<dynamic> data = jsonDecode(x!)['data'];
      contacts = data.map((c) => Contact.fromJson(c)).toList();

    }
    else{
      contacts=[];
    }
    isLoading = false;
    notifyListeners();

  }


}