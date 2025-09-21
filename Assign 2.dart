abstract class Animal{
  String _name ;
  Animal(this._name){
  }
  void makesound();

  String  get name{
    return _name;}

  void set Newname(String newName){
    _name= newName;
  }
}

///Creating different class
class Lion extends Animal{
  double ? _maneSize;
  Lion(super._name,this._maneSize);

  double? get maneSize{
    return _maneSize;
  }
  void set newmaneSize(double newmaneSize){
    _maneSize = newmaneSize;
  }
  void makesound(){
    print('lion is the king ');
  }
}
class Parrot extends Animal{
  int ? _vocabularySize ;
  Parrot(super._name,this._vocabularySize);
  int  ? get  vocabularySize{
    return _vocabularySize;
  }
  set vocabularySize(int size) {
    if (size >= 0) {
      _vocabularySize = size;
    } else {
      print("Vocabulary size can't be negative!");
      _vocabularySize = 0;
    }
  }
  void makesound(){
    print('Parrot is green ');
  }
}
class Elephant extends Animal{
  String ? _trunklength;
  Elephant(super._name,this._trunklength);
  String ? get trunklength{
    return _trunklength;
  }
  void set newtrunklength(String newtrunklength){
    _trunklength= newtrunklength;
  }
  void makesound(){
    print('Eliphant is big ');
  }
}

void main(){
  List<Animal> Animals =[
    Lion('African lion',26.5),
    Parrot(' Green Grey',100),
    Elephant('African elephant', '2.5 meter'),
  ];
  for(var Animal in Animals) {
    print("name : ${Animal.name}");

    if (Animal is Lion) {
      print("Mane Size: ${Animal.maneSize}");
    } else if (Animal is Parrot) {
      print("Vocabulary Size: ${Animal.vocabularySize} words");
    } else if (Animal is Elephant) {
      print("Trunk Length: ${Animal.trunklength}");
    }
    Animal.makesound();
  }
}
