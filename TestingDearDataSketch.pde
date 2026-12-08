//main 

//this is what runs at the very start, panel class is called so that it displays the data when pop up box selected
//global Variables
String[] lines;//accessing txt file with data 
float wave_motion = 0 ;//used for wave movement
float wave_direction = 1 ;//allows wave to move 
int road_motion = 0;//used for road movement

ArrayList<Car> allCars = new ArrayList<Car>();//hold all the car objects 
Panel[] panels = new Panel[4];

void setup() {
  size(1400, 800);

  fill(100);//how dark font 
  textSize(14);//size of font
  smooth(8);//attempt on making the text look smoother, 
  
//--------------------------------------
  // Load the text file into an array
  lines = loadStrings("DearDatacarsdata.txt");//where txt file is being accessed from under variable name 
  for (int i = 1; i < lines.length; i++){
    allCars.add(new Car(lines[i])); 
   }
   //label, x and y position of dots, inherited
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
  
  //road--
  //for the top path 
  stroke(0,200,0);
  line(0,500,1400,500);//lines around the tiles (up)
  line(0,550,1400,550);//lines around the tiles (down)  
  
  for (int road_line = road_motion; road_line < 1400; road_line+=50){
    strokeWeight(3);//increase thickness for visibility 
    line(road_line, 650, road_line + 20, 650);//lines between the roads
    
  }
  
  road_motion -= 2;
  if (road_motion <= -50){
    road_motion = 0;//this is to ensure the road with stripped lines keep moving ( - because its going to left side)
  }
  strokeWeight(2);//decreased thickness for clarity of the rest of the drawrings
  for (int tile_line = 0; tile_line < 1400; tile_line+=50){
    //draws the lines between to make it look like tiles
    line(tile_line,500,tile_line,550);
    line(tile_line,750,tile_line,800);//lines around the tiles
  }
 

  //for the bottom path 
  line(0,750,1400,750);
  //---
  
  //for the small box that states dear data project
  stroke(0,200,0);//light green outline
  fill(0,100,0);//box background dark
  rect(20,20,150,70);//box size 
  fill(0,200,0);//text colour
  text("Dear Data 100 Project",90,55);
 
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
  
