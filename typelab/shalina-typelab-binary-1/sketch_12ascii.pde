import processing.sound.*;
SoundFile song; //holds song
Amplitude amp; //listens to song and measures vol
//-------------------------------------------------------------------------------------------------------variables
PImage img;
PFont font;
int cols = 70, rows = 70;  //initially the 1 was unclear so i increased number of rows and columns 
String chars = "./(0100011011";
float t = 0;
float volume = 0;
boolean[][] Pulse; // 2D grid of true(pulse)/false(no pulse), marking which cells react to music.


void setup() {
  size(800, 800);
  
  song = new SoundFile(this, "clubbed to death - Matrix soundtrack.mp3"); 
  song.loop();  
  song.jump(240);  //skipped to when it gets crazy
  img = loadImage("Artboard 9.png");
  font = createFont("VCR_OSD_MONO_1.001.ttf", 100);
  //------------------------------------------------------------------------------------------------------audio setup
  amp = new Amplitude(this);
  amp.input(song);
  
  //-----------------------------------------------------------------------------mark 1% of cells to pulse with music 
  Pulse = new boolean[cols][rows]; //creates  70 by 70 grid of booleans starting at false
  for (int x = 0; x < cols; x++) //loops through every column
  for (int y = 0; y < rows; y++) //loops through every row
      Pulse[x][y] = random(1) < 0.01; // gives each cell a 1% chance of being a pulse. random(1) gives a number between 0–1

//recap so I dont forget:  loops thru every cell in grid and generates num b/w 0 and 1, if num below 0.01 cell becomes pulse cell


}
void draw() {
  //---------------------------------------------------------------------------------------------------------ghosting 
  fill(0, 40);
  rect(0, 0, width, height);
  textFont(font);
  textAlign(CENTER, CENTER);
  noStroke();
  
  float cellW = width / (float)cols; //divide into 70 equal cell width and height
  float cellH = height / (float)rows; 
  
  t += 0.05; //speed of scroll
  volume = lerp(volume, amp.analyze(), 0.6); // smooths volume so it doesn't jump and make the numbers go crazy
  float pulse = map(volume, 0, 0.3, 5, 30); //map volume to font size
  
  //-----------------------------------------------------------------------------------------making grid 
  for (int x = 0; x < cols; x++) {
    for (int y = 0; y < rows; y++) {
      float yPos = (y * cellH + t) % height;  // scrolling position wrapping back to top
      // sample image brightness at this cell
      
  //----------------------------------------------------------------------------------------sampling image
      color c = img.get(int(x * cellW + cellW / 2), int(yPos));
      int selector = int(map(brightness(c), 0, 255, 0, chars.length() - 1));
      fill(#00FF41);
     
      if (Pulse[x][y] == true) {  //if this cell is a pulse cell, grow with the music, otherwise stay at size 10
      textSize(pulse);
      } else {
      textSize(10);
}
      text(chars.charAt(selector), x * cellW + cellW / 2, yPos);
    }
  } 
}
