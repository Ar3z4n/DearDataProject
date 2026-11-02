String[] lines;
String[] Brand = {};
int[] Count = {};



void setup() {
  size(1400, 600);

  fill(100);
  textSize(14);
  textAlign(LEFT, CENTER);

  // Load the text file into an array
  lines = loadStrings("DearDatacarsdata.txt");
}

void draw() {
  background(255);

  // Loop through all elements in names[]
  //for (int lineNum = 1; lineNum < names.length; lineNum++) {

  //  // Display each name
  //  text(names[lineNum], 20 , 20 + lineNum * 20);
    

  //  // split()
  //  // float()
  //  // map()
  //}
  
  for (int i = 1; i < lines.length; i++){
    String[] cars = split(lines[i],",");
    
    println((cars[0]));
    
    boolean found = false;
    
    for(int num = 0; num < Brand.length; num++){
      if (Brand[num].equals(cars[0])){
        found = true;
        Count[num] = Count[num] + 1;
      }
    }
    
    
    if ( found == false){
      Count = append(Count,1);
      Brand = append(Brand, cars[0]);
    }  
  }
  
  
  for (int run = 0; run < Brand.length; run++){
    println(Brand[run]);
    println(Count[run]);
  }
  
  
  // Print the brands and their counts
  for (int run = 0; run < Brand.length; run++) {
      println(Brand[run]);
      println(Count[run]);
  }

// Draw the bar chart
  for (int shift = 0; shift < Brand.length; shift++) {
  
      int Blength = 20;
      int Bheight = Count[shift] * 10;
  
      int xLength = 10 + shift * 60;
      int yHeight = 250 - Bheight;
  
      rect(xLength, yHeight, Blength, Bheight);
  }
  // Stop the draw() loop
  noLoop();
}
