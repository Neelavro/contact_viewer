
class Contact{
  String? name;
  String? number;
  Contact({this.name, this.number});

  factory Contact.fromJson(Map<String,dynamic> json) =>
      Contact(name: json['name'],number: json['number']);

  toJson(){
    return {
      'name' : name,
      'number' : number
    };
  }
}