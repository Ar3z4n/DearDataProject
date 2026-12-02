class Car{
  String brand;
  String colour;
  int day;
  int hour;
  
  Car(String line){
    String[] parts = split(line, ",");
    brand = trim(parts[0]);
    hour = int(trim(parts[1]).substring(0,2));
    day = int(trim(parts[2]).substring(0,2));
    colour = trim(parts[3]);
  } 
}
