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

ArrayList<Car> allCars = new ArrayList<Car>();//hold all the car objects 
Panel[] panels = new Panel[4];

void setup() {
  size(1400, 600);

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
  background(255);//reset the background

// Draw the bar chart
  for (int shift = 0; shift < Brand.length ; shift++) {
  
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
