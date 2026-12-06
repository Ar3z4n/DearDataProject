String[] lines;
String[] Brand = {};//array for the brands
String[] times = {};
String[] Dates = {};
String[] Colours = {};

int[] RecDates = {};
int[] noTimes_days = {};
int[] Count = {};//array for the no of cars with that brand 
int[] colour_count = {};
int[] Hours = {};
int[] HourCount = {};
float wave_motion = 0 ;
float wave_direction = 1 ;

ArrayList<Car> allCars = new ArrayList<Car>();//hold all the car objects 
Panel[] panels = new Panel[4];

void setup() {
  size(1400, 800);

  fill(100);//how dark font 
  textSize(14);//size of font
  smooth(8);
  textAlign(LEFT, CENTER);
//--------------------------------------
  // Load the text file into an array
  lines = loadStrings("DearDatacarsdata.txt");//where txt file is being accessed from under variable name 
  for (int i = 1; i < lines.length; i++){
    String[] cars = split(lines[i],",");//splitting the cars so that each data point can be accessed inside the txt file 
    
    //println((cars[0]));//prints all the cars, not necessary for the main code 
    
    //Below is for the brands and how many cars found for each brand 
    //----------------------------------------------------------------------
    boolean found_Brand = false;//counter
    
    //if brand exsists then ensure the counter set to true when brand found and add one to the no of cars with that brand 
    for(int num = 0; num < Brand.length ; num++){
      if (Brand[num].equals(cars[0])){
        found_Brand = true;
        Count[num] = Count[num] + 1;
      }
    }
    
    //if no brand of the same is found, create a new variable in array brand and initialise the new item
    if ( found_Brand == false){
      Count = append(Count,1);
      Brand = append(Brand, cars[0]);
    }  

    
    //to count how many cars passed in how many hours 
  //-------------------------------------------------------------------  
    String time = trim(cars[1]);//this only gets the data for the time in cars
    int hour = int(time.substring(0, 2));// i had to do this to obtain the hour, making it easier to then design something for the drawing in later development of code
    
    boolean found_Hour = false;//this is counter used to check if that value already exsist within array
    
    //this for loop is used to 1. create an array with a new time in one array ( so hour 13) and 2. create another array which holds the no of times that hour has appeared. both exists only when program runs
    for (int num_hour = 0; num_hour < Hours.length; num_hour++){
      
      if(Hours[num_hour] == hour){
        found_Hour = true;// counter set to true showing that the hour has been found in the array
        HourCount[num_hour]++; //increases the count, which is used to determine how many times that hour has appeared
      }
    }
      if (found_Hour == false){
        Hours = append(Hours, hour);// if that specific hour is not found its added onto the array that contains the other hours found 
        HourCount = append(HourCount, 1);//and 2. then adds a value in the count array so it can show the no of times that hour has appeared 
      }
        
      
      
    //to count the data collected on a day  
   //-------------------------------------------------------------------
   
    String Dates = trim(cars[2]);//this only gets the data for the dates in cars
   
    int day = int(Dates.substring(0, 2));// i had to do this to obtain the day date, making it easier to then design something for the drawing in later development of code
    
   
    boolean day_found = false;//this is counter used to check if that value already exsist within array
   
   //this loop is similar to the 'hour' loop
    for (int num_days = 0; num_days < RecDates.length; num_days++){
      if(RecDates[num_days] == day){
        day_found = true;//day has been found so that will increase the no of times array. this array will count the amount of data collected 
        noTimes_days[num_days]++;
      }
    }
   
    if (day_found == false){
      RecDates = append(RecDates, day);
      noTimes_days = append(noTimes_days, 1);
    }
    
    
   //----------------------------------------------------
   
   String car_colours = trim(cars[3]);
   
   allCars.add(new Car(lines[i]));
   
   boolean colours_found = false;
   
   for (int index = 0; index < Colours.length; index++){
     if (Colours[index].equals(car_colours)){
       colours_found = true;
       colour_count[index] = colour_count[index] +1; 
     }
   }
     
     if (colours_found == false){
       colour_count = append(colour_count,1);
       Colours = append(Colours, car_colours);
     }
     
   
     
     
     
     
   }
      
  
  //outputs the final outputs in the terminal, used for debugging
  
  //time 
    println("THE HOURS AND NO OF TIMES CAR COLLECTED WITHIN THAT HOUR");
    for (int loop = 0; loop < Hours.length; loop++){
      println("This hour: "+Hours[loop]);
      println("NO of times cars shows up: " + HourCount[loop]);
    }
    
    //car brands
    println(""); 
    for (int run = 0; run < Brand.length; run++){
      println(Brand[run]);
      println(Count[run]);
    }
    
    //output for cars collected on what day
    println("");
    for (int loop2 = 0; loop2 < RecDates.length; loop2++){
      println("AT this day ( on the " + RecDates[loop2] + " of october)");
      println("This many cars were collected: " + noTimes_days[loop2]);  
    }
    
    //outputs for colour fields
    println("");
    for (int run2 = 0; run2 < Colours.length; run2++){
      println(" The colour is : " + Colours[run2]);
      println(" And this colour showed up : " + colour_count[run2] + " Times");
    }
    panels[0] = new Panel("Brand", 250, waveY(250));
    panels[1] = new Panel("Time", 520, waveY(250));
    panels[2] = new Panel("Date", 790, waveY(250));
    panels[3] = new Panel("Colour", 1060, waveY(250));


    
    
}



//-------Draw method--------------------------------------
void draw() {
  background(0,80,10);//green colour set as the background

  // temporary wave
  noFill();//required so the wave doesnt remove the background, ensures that the background isnt being removed
  stroke(125,125,125);//grid line colours
  strokeWeight(2);//thickness 
  beginShape();//remember from here-------------
  for (int x_graph = 0; x_graph <= width; x_graph += 50){//draws the line for the graphs (specifically horizontal lines)
    line(x_graph,0,x_graph,height);//specifically for the vertical lines
  }
  for (int y_graph = 0; y_graph <= height; y_graph+= 50){//draws the line for the graphs
    line(0,y_graph,width,y_graph);//specifically horizontal lines
  }
  for (int pWave_x = 0; pWave_x <= width; pWave_x += 10) {
    vertex(pWave_x, waveY(pWave_x));//wave 1 , dots follow this wave
    vertex(pWave_x,waveY2(pWave_x));//wave 2
  }
  
  wave_motion = wave_motion + wave_direction * 0.05;//might be implementing some future stuff
  endShape();//to here---------------
  //ensures that the wave is remebered, allowing it to regenarte and give it that motion look
  stroke(255, 127, 127);//the border colour
  //strokeWeight(2);//thickness of the border
  //final road look 
  for (int road_line = 0; road_line < 1400; road_line+=50){
    stroke(0,200,0);
    for (int tile_line = 0; tile_line < 1400; tile_line+=50){
      //draws the lines between to make it look like tiles
      line(tile_line,500,tile_line,550);
      line(tile_line,750,tile_line,800);//lines around the tiles
      line(0,750,1400,750);
    }
    line(0,500,1400,500);//lines around the tiles (up)
    line(0,550,1400,550);//lines around the tiles (down)
    line(road_line, 650, road_line + 20, 650);//lines between the roads
  }
  
  // dots, plus the open box
  for (int index = 0; index < panels.length; index++) {
    panels[index].display();//
  }
}

//middle wave(most points here 
float waveY(float wave_x) {
  stroke(0,100,0);//prints wave with a green colour(this gets ignored tho since waveY2 colour overlaps
  return 325 + 25 * sin(wave_x * 0.03 + wave_motion);//part that draw the wave, using sin
}
float waveY2(float wave_x){
  stroke(0,200,0);//green colour
  return 400 + 25 * cos(wave_x * 0.03 + wave_motion);//part that draws wave but uses cos 
}

void mousePressed() {
  for (int run = 0; run< panels.length; run++) {// 0< 4 
    if (panels[run].isClicked()) {//when one of the dots are clicked (run being = opt 1 to 10)
      boolean wasOpen = panels[run].isOpen;//boolean to checks if box opened
      for (int check = 0; check < panels.length; check++) {
        panels[check].isOpen = false;
      }//loop checks if atleats one option is open, prevents multiple boxes opening so that user is forced to only choose 1 option
      panels[run].isOpen = !wasOpen;//open one if others arent open
      break;//quit 
    }
  }
}
  
