//panel class, this has a lot of logic being used, allowing the data to be shown in its intended way 
//this also stores the drawing for the pop up box and the waffle diagram, as well as displaying the dots 
class Panel{
  String label;//this is used to label each field e.g brand, times, ect.
  float x_cord, y_cord;//this will be used for the dot position
  float radius = 14;// this is the radius size for each dot
  boolean isOpen = false;//used to open box 
  float box_Width = 480;//this is the box width 
  float box_Height = 300;
  
  String[] names; //name for each catagory
  color[] shades; //colour for each catagory 
  int[] counts; //cars in each catagory 
  int[] values;
  
  Panel(String label, float x_cord, float y_cord){//constructor class, inheriting from main 
    this.label = label; //label
    this.x_cord = x_cord;//x coordinates of where dots places
    this.y_cord = y_cord; //y coordinates of where the dot is placed ( uses the wave )
    setupCatagories();//initialise method
    countCars();//initialise method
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
  
  
    //------catagories--------
  
  void setupCatagories(){
    if (label.equals("Colour")){// if colour option has been selected/called
      names = new String[] {"Blue","Black","White","Olive","Grey","Red","Green","Silver"};//Theese are the options found within the array 
      shades = new color[names.length];//this is going to hold the rgb equivilent when fetched 
      for (int i = 0; i < names.length; i++){
        shades[i] = paintFor(names[i]);//this calls the method colour to fetch the RGB equivilent colour for the colours in the options
      }//used for output
    } 
    else if (label.equals("Brand")){// if brand option has been selected/called
    //used for output
    names = new String[] {"Porsche","Jaguar","Kia","MG","BMW","Tesla","Mercedes","Nissan","Volkswagen","Toyota","Range Rover","Audi","Rolls-Royce","Ford","Hyundai","Honda","Aston Martin","Mitsubishi","Bentley","Ferrari"};//all the brands that can be found
    shades = new color[] {color(0,181,200),color(68,5,3),color(30,60,110),color(110,110,110),color(0,102,177),color(232,33,39),color(158,158,158),color(39, 124, 224),color(255,165,0),color(255,255,255),color(59,74,60),color(197,179,60),color(40,20,50),color(164,200,228),color( 128, 128, 128),color(204, 0, 0),color(19, 130, 7),color(234, 200, 1),color(0, 0, 128),color(255,40,0)}; 
    }//colours for each cars, used for the grid 
    
    //
    else if (label.equals("Time") || label.equals("Date")){//if its any time/date related option called 
      values = new int[0];//intialised array values ,temporarily holds the values withint the time field
      for (int car_num = 0; car_num < allCars.size(); car_num++) {//goes through the file, 100 data points
        Car current_car = allCars.get(car_num);//
        int value_time_day = valueOf(current_car);//access time or date
        boolean found_value = false;//assuming the value hasnt been found first time
        for ( int pos = 0; pos < values.length; pos++){//checks through whats been stored
          if (values[pos] == value_time_day){
            found_value = true;// if value_time_day has been found again within 'values' array
          }
        }
        if(!found_value){//if first time value_time_day value has been found within the 'values' array
          values = append(values, value_time_day);//adds that value into the array 'values'
        }
      }
      values = sort(values);//putting the values in order
      
      //used for the output
      names = new String[values.length];//checks the lenght of the array 'values' used to see how long the loop needs to run
      shades = new color[values.length];//will be used to match the rgb of that specific time, defined in the method hourColour
      for(int loop = 0; loop < values.length; loop++){
        if (label.equals("Time")){//if time then 
          names[loop] = values[loop] +":00";//prints hour and then add ":00"
          shades[loop] = hourColour(values[loop]);//access the method to match colour to each hour
        }
        else{
          names[loop] = values[loop] + " oct ";//which days the cars collecetd + oct to the end
          shades[loop] = dayColour(values[loop]);// assigns the colour through the method dayColour
        }
      }
    }
    counts = new int[names.length];//
  }
  
  int valueOf(Car a_car){//access all values in the data, this is specific for time and dates
    if (label.equals("Time")){
      return a_car.hour;//returns the hours
    }
    return a_car.day;//else the days 
  }
  
  int catagoryOf(Car a_car){//access alll values in the data, specific to strinfs
    if (label.equals("Colour")){//specifically for colours
      return indexOfName(a_car.colour);//return the colour of the cars
    }
    if(label.equals("Brand")){//specifically for brands
      return indexOfName(a_car.brand);//return the name of the brand
    }
    //this is used for both hour(time) or day (Dates), will access the correct field depending by what label ( or field ) would be called
    int hour_or_day = valueOf(a_car);//accessing the one line of a_car, where time/hour related feild is accesed
    for(int index = 0; index< values.length; index++){
      if (values[index] == hour_or_day){
        return index;//return 
      }
    }
    return -1; 
  }
  
  int indexOfName(String name_to_find){
    for (int index = 0; index < names.length; index++){
      if (names[index].equals(name_to_find)){//finds where name is and returns the index positon its located at
        return index;
      }
    }
    println(" No match in " + label + " : " + name_to_find);//if nothing is found( fallback incase something in the code isnt working as intended)
    return -1;
  }
    
  void countCars() {//uses index no from indexOfName 
    for (int car_num = 0; car_num < allCars.size(); car_num++) {
      Car a_car = allCars.get(car_num);
      int index = catagoryOf(a_car);//picks up postion of one line in data of a car
      if (index >= 0) {
        counts[index]++;//counts how many time catagory found
      }
    }
  }
  
  //drawing--------

  void display() {
    float circle_Width = 10 ;
    float circle_Height = 10 ;
    if (isOpen) {
      drawBox();   // method for drawing box first so the dot sits on top
    }
    
    y_cord =waveY(x_cord);//coordinates of the dot is set to the y cord of the wave, allowing the dots to move the same height up and down
    stroke(50);//setting colour around border
    if (isOpen) {//if a dot is selected
      fill(139, 0, 0);//when clicked colour set red
    } else {
      fill(255, 127, 127);//when not clicked its light red
    }
    if (sq(mouseX - x_cord) / sq(circle_Width/2) + sq(mouseY - y_cord) / sq(circle_Height/2) <= 1){
      ellipse(x_cord, y_cord, (radius * 2)+circle_Width, (radius * 2)+circle_Height);//this makes it so when pressing the dots, ill increase size equally
    }else{
      ellipse(x_cord, y_cord, radius * 2, radius * 2);//drawring the circle
    }
    fill(255);//font colour on the dots ( which contains the data to related feild)
    textAlign(CENTER, CENTER);//setting the name above the circle 
    text(label, x_cord, y_cord - radius - 12);//label positioning 
  }

  void drawBox() {//method for drawing the pop up box
    float box_left = constrain(x_cord - box_Width / 2, 10, width - box_Width - 10);//top left corner of the pop up box(x axis)
    float box_top = constrain(y_cord + 60, 10, height - box_Height - 10);//top left corner of the pop up box (y axis)

    stroke(64,224,208);//colour of the border
    beginShape();
    strokeWeight(1.5);
    line(x_cord, y_cord + radius, constrain(x_cord, box_left + 10, box_left + box_Width - 10), box_top);   // joining line, ensures it sticks to the dot
    endShape();
    fill(34, 21, 57);//fill the background colour
    rect(box_left, box_top, box_Width, box_Height,15);//draws the box 

    fill(255);//text is white , used for '1 square = 1 car'
    textAlign(LEFT, CENTER);
    //println(label);
    //this section gives description of what each box contains, specific to the field
    if (label.equals("Colour")){
      line(box_left + 320, box_top+30,box_left+320,box_top+230);//splitter
      fill(11, 77, 140);
      circle(box_left+400,box_top+80,20);
      fill(255);
      text("i",box_left+399,box_top+80); //info sign
      text(" This box mentions \n all the colours of cars \n that were captured ",box_left+330,box_top + 140);
    } else if (label.equals("Time")){
      line(box_left + 320, box_top+30,box_left+320,box_top+230);//splitter
      fill(11, 77, 140);
      circle(box_left+400,box_top+80,20);//info sign
      fill(255);
      text("i",box_left+399,box_top+80); 
      text(" This box mentions \n the timings on when  \n the cars were captured",box_left+330,box_top + 140);       
    }
    else if (label.equals("Date")){//for the dates
      line(box_left + 320, box_top+30,box_left+320,box_top+230);//splitter
      fill(11, 77, 140);
      circle(box_left+400,box_top+80,20);//info sign
      fill(255);
      text("i",box_left+399,box_top+80); 
      text(" This box mentions all\n the Dates that cars \n  were captured in",box_left+330,box_top + 140); 
    }
    else{//for the car brands
      line(box_left + 30, box_top+260,box_left+450,box_top+260);//splitter
      fill(11, 77, 140);
      circle(box_left+120,box_top+280,20);//info sign
      fill(255);
      text("i",box_left+119,box_top+280);
      text("This box mentions car brands captured",box_left+140,box_top + 280);      
    }
    fill(255);
    text(label + " (1 square = 1 car)", box_left + 12, box_top + 22);//prints the label of the about specific feild of data with the indication of what it means

    
    drawWaffle(box_left + 10, box_top + 44, 18);//calling the subprocedure to make the cells of the waffle
    drawKey(box_left + 220, box_top + 44);// calling the subprocedure to display the key colour for each item
  }

  void drawWaffle(float waffle_x, float waffle_y, float cell) {
   int square_count = 0;//will loop till 100 
   for (int col_arr = 0; col_arr < names.length; col_arr++){//goes through the colours that've been stored in array, loops based of no of values in array
     for (int NoOfColour = 0; NoOfColour < counts[col_arr]; NoOfColour++){//this goes through the count array for colours and is used to access the no of times that colour shows up
        int col = square_count % 10;// col pos 0-9 of current square, worked out from remainer of square num/10
        int row = square_count / 10;//how many rows before drawring squares, based on how many times square count was able to be divided box_top 10 
        fill(shades[col_arr]);//calls the function to paint the colour of the cells based of whatever colour was found.
        stroke(100);// outline colour for each cell
        rect(waffle_x + col * cell, waffle_y + row * cell, cell - 2, cell - 2,15);// x increases box_top whetever values left box_top col, but row increases box_top y since an entire row takes 10 cells, so 2 rows would have 20 cells
        square_count++;//0-100, one colour fills certain no of cells, this helps track where the next colour will start from instead of making a new row
     }
   }
 }

  void drawKey(float key_x, float key_y) {
    textAlign(LEFT, CENTER);
    for (int loop = 0; loop < names.length; loop++) {//accesses all the stuff in the feilds and then loops by how many items there are 
      float cell_key_x = key_x + (loop / 10) * 140;// 10 rows per column, this ensures theres spaces between each key info in rows
      float cell_key_y = key_y + (loop % 10) * 22;// ensures theres spacing between each key in collums 
      fill(shades[loop]);//loops through the colours
      stroke(50);
      rect(cell_key_x, cell_key_y, 12, 12);//small box with the key colour inside
      fill(255);//text colour reset to white
      text(names[loop] + " (" + counts[loop] + ")", cell_key_x + 18, cell_key_y + 6);//writes the name of object alongside how many times it appears
    }
  }

  boolean isClicked() {
    return dist(mouseX, mouseY, x_cord, y_cord) < radius;//detects if mouse clicks 
  }
  
}
