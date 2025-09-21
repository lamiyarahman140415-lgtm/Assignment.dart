abstract class Role{
  void displayRole();

}
class Person implements Role{
  String name;
  String  age;
  String address;
  Person(this.name,this.age,this.address);
  String get getname => name;
  String get getage => age;
  String get getaddress => address;

  void displayRole(){
    print('something');
  }
}
class  Student  extends  Person{
  String studentId;
  String grade;
  String list;
  Student(super.name,super.age,super.address,this.studentId,this.grade,this.list);
  List<int> score = [90,85,82];
  @override
  void displayRole() {
    print('Role:Student');
  }
  calculateAverage() {
    if (score.isEmpty)
      return 0;
    int sum = 0;
    for (var score in score) {
      sum += score;
    }
    return sum / score.length;
  }
}

class Teacher extends Person{
  String teacherId;
  List<String> coursesTaught;
  Teacher(super.name,super.age,super.address,this.coursesTaught,this.teacherId);
  void displayRole(){
    print('Role:Teacher');

  }
  void displayCourse(){
    print('Courses Taught:' );
    for(var course in coursesTaught){
      print('- $course');
    }
  }
}
class StudentManagementSystem {

  static void main() {
    Student fahim = Student(
        'John Doe', '20', '123 Main St', '222', 'A', 'abcd');
    print("Student Information:");
    fahim.displayRole();
    print('Name: ${fahim.name}');
    print('Age: ${fahim.age}');
    print('Address: ${fahim.address}');
    print('Avarage Score :${fahim.calculateAverage()}');

    Teacher karim = Teacher('Mrs. Smith', '35', '456 Oak st', ['Math','English','Bangla'], '2334');
    print('Teacher Information:');
    karim.displayRole();
    print('Name: ${karim.name}');
    print('Age: ${karim.age}');
    print('Address: ${karim.address}');
    karim.displayCourse();
  }
}
main(){
  StudentManagementSystem.main();
}
