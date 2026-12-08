//car class used for accessing and reading files
class Car{
  String brand;
  String colour;
  int day;
  int hour;
  
  Car(String line){
    String[] parts = split(line, ",");//accesses the file
    brand = trim(parts[0]);//access fields only related to brand
    hour = int(trim(parts[1]).substring(0,2));//access fields only related to hour(using Times)
    day = int(trim(parts[2]).substring(0,2));//access fields only related to days (Using dates)
    colour = trim(parts[3]);//accessing colours of car fields only related to the colours
  } 
}
