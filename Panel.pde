class Panel{
  String label;//this is used to label each field e.g brand, times, ect.
  float x, y;//this will be used for the dot position
  float r = 14;// this is the radius size for each dot
  boolean isOpen = false;//used to open box 
  float boxW = 520;//this is the box width 
  float boxH = 290;
  
  String[] names; //name for each catagory
  color[] shades; //colour for each catagory 
  int[] counts; //cars in each catagory 
  int[] values;
  
  Panel(String label, float x, float y){
    this.label = label; 
    this.x = x;
    this.y = y; 
    setupCatagories();
    countCars();
  }
  color paintFor(String shade) {//this is used so that when a program calls this function, it can read what colour and return the actual RGB 
    if (shade.equals("Blue"))   return color(40, 90, 200);
    if (shade.equals("Black"))  return color(20);
    if (shade.equals("White"))  return color(245);
    if (shade.equals("Olive"))  return color(128, 128, 0);
    if (shade.equals("Grey"))   return color(140);
    if (shade.equals("Red"))    return color(210, 30, 40);
    if (shade.equals("Green"))  return color(30, 150, 60);
    if (shade.equals("Silver")) return color(192);
    return color(255, 0, 255);//if no colour found return pink (unlikely this would run)
  }
  
  color hourColour(int hour){
    if (hour == 13) return color(40,90,200); //blue
    if (hour == 14) return color(30,150,60);//green
    if (hour == 15) return color(210,30,40);//red
    return color(255,0,255);//pink, no colour found
  }
  
  color dayColour(int day){
    if (day == 19) return color(130, 180, 235);//blue
    if (day == 20) return color(128, 60, 170);//purple
    if (day == 21) return color(30, 150, 60);//green
    if (day == 22) return color(240, 140, 30);//orange
    return color(255, 0, 255);//pink, no colour found
  }
}

//--developing at the moment in testing area 
