String[] lines;
String[] Brand = {};//array for the brands
int[] Count = {};//array for the no of cars with that brand 



void setup() {
  size(1400, 600);

  fill(100);//how dark font 
  textSize(14);//size of font
  textAlign(LEFT, CENTER);

  // Load the text file into an array
  lines = loadStrings("DearDatacarsdata.txt");//where txt file is being accessed from under variable name 
  for (int i = 1; i < lines.length; i++){
    String[] cars = split(lines[i],",");//splitting the cars so that each data point can be accessed inside the txt file 
    
    //println((cars[0]));//prints all the cars, not necessary for the main code 
    
    boolean found = false;//counter
    
    //if brand exsists then ensure the counter set to true when brand found and add one to the no of cars with that brand 
    for(int num = 0; num < Brand.length; num++){
      if (Brand[num].equals(cars[0])){
        found = true;
        Count[num] = Count[num] + 1;
      }
    }
    
    //if no brand of the same is found, create a new variable in array brand and initialise the new item
    if ( found == false){
      Count = append(Count,1);
      Brand = append(Brand, cars[0]);
    }  
  }
  
  //print the names of the brand and the no of cars with that brand name below it 
  for (int run = 0; run < Brand.length; run++){
    println(Brand[run]);
    println(Count[run]);
  }
}

void draw() {
  background(255);//reset the background

  // Loop through all elements in names[]
  //for (int lineNum = 1; lineNum < names.length; lineNum++) {

  //  // Display each name
  //  text(names[lineNum], 20 , 20 + lineNum * 20);
    

  //  // split()
  //  // float()
  //  // map()
  //}
  
  //for (int i = 1; i < lines.length; i++){
  //  String[] cars = split(lines[i],",");//splitting the cars so that each data point can be accessed inside the txt file 
    
  //  //println((cars[0]));//prints all the cars, not necessary for the main code 
    
  //  boolean found = false;//counter
    
  //  //if brand exsists then ensure the counter set to true when brand found and add one to the no of cars with that brand 
  //  for(int num = 0; num < Brand.length; num++){
  //    if (Brand[num].equals(cars[0])){
  //      found = true;
  //      Count[num] = Count[num] + 1;
  //    }
  //  }
    
  //  //if no brand of the same is found, create a new variable in array brand and initialise the new item
  //  if ( found == false){
  //    Count = append(Count,1);
  //    Brand = append(Brand, cars[0]);
  //  }  
  //}
  
  ////print the names of the brand and the no of cars with that brand name below it 
  //for (int run = 0; run < Brand.length; run++){
  //  println(Brand[run]);
  //  println(Count[run]);
  //}

// Draw the bar chart
  for (int shift = 0; shift < Brand.length; shift++) {
  
      int Blength = 30;
      int Bheight = Count[shift] * 10;
  
      int xLength = 10 + shift * 60;
      int yHeight = 250 - Bheight;
  
      rect(xLength, yHeight, Blength, Bheight);
      
      pushMatrix();//save from this point
      
      translate(xLength + Blength/2, 300);//used to write the text down to up
      rotate(-HALF_PI);//rotate the text by 90 degrees
      
      textAlign(CENTER, CENTER);// center it so it looks neat
      text(Brand[shift], 0,0);// this will print the name for every bar at that position
      
      popMatrix();// to this point
      
  }
  // Stop the draw() loop
  noLoop();
}
