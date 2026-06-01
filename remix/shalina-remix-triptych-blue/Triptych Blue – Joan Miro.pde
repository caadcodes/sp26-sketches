
//-------------------------------------ELLIPSE VARIBLES
int ellX = 100;
int ellY = 400;

int ellX2 = 300;
int ellY2 = 430;

int ellX3 = 200;
int ellY3 = 630;

int ellX4 = 950;
int ellY4 = 50;

int ellX5 = 1000;
int ellY5 = 330;

int ellX6 = 1100;
int ellY6 = 230;

int ellX7 = 1050;
int ellY7 = 530;

//-------------------------------------REDLINE VARIABLEs

float strokew = 20;

float lineX1,lineY1,lineX2,lineY2;

//------------------------------------POSITION
int positionset = 0; //keeps track of which painting is being shown
boolean trigger = false; //makes sure red line reacts when mouse moves away

//-----------------------------------COLOR CYCLING
color[] palette = {
  color(36, 51, 192),
  color(54, 66, 230),
  color(42, 139, 215)};  //setting the color palette


int currentColor = 0;
int nextColor = 1;
float t = 0; //how far the colors are 
float speed = 0.03; // speed of colors changing


void setup() {
  size(1150, 750);
  frameRate(20);
setPosition(0); //setting position to first painting
}


void draw() {

  //--------------------------------BACKGROUND (ghosting)
  fill(lerpColor(palette[currentColor], palette[nextColor], t),50); 
  noStroke();
  rect(0, 0, width, height);
  
  t += speed;
  if (t > 1) {
    t = 0;
    currentColor = nextColor;
    nextColor = (nextColor + 1) % palette.length;
  }

  //-----------------------------------RED LINE
  stroke(#F10217);
  strokeWeight(strokew);
  strokeCap(ROUND);
  line(lineX1,lineY1,lineX2,lineY2);

  //------------------------------------ELLIPSES
  stroke(0);
  fill(0);
  strokeWeight(random(1, 5)); //randomize the stroke weight so they look like they're pulsing

  ellipse(ellX, ellY, 60, 40);
  ellipse(ellX2, ellY2, 60, 40);
  ellipse(ellX3, ellY3, 50, 40);
  ellipse(ellX4, ellY4, 70, 40);
  ellipse(ellX5, ellY5, 60, 40);
  ellipse(ellX6, ellY6, 50, 40);
  ellipse(ellX7, ellY7, 50, 40);

  //---------------------------SET TO MOVE 
  ellX += 15;
  ellX2 += 15;
  ellX3 += 7;
  ellX4 += 9;
  ellX5 += 9;
  ellX6 -= 10;
  ellX7 -= 10; //setting the ellipses to move always at different speeds
  
  
  //---------------------------------TRIGGER
  float threshold = 50;                            //mouse needs to be this close to red line to trigger
  float d1 = dist(mouseX,mouseY,lineX1, lineY1);   //calculates 1st end point of line
  float d2 = dist(mouseX, mouseY, lineX2, lineY2); //calculates 2nd endpoint of line
    
    if (d1 < threshold || d2 < threshold) {
    if (!trigger) {                                //checks whether trigger is off
      
      // advance to next position
      positionset = (positionset + 1) % 3; //makes sure to loop back to 0 after reaching 2 (cycles through 3 positions)
      setPosition(positionset); //updates ellipses and red line based on new position
      trigger = true; // switches trigger to on, lock until mouse moves away
    }
   } else {
    trigger = false;} // if mouse moves away, trigger turns off
}

    

void setPosition(int pos){ //tells sketch which arrangement to use
  if (pos == 0) {  
  
  //-----------------------------POSITION 0
    ellX = -1000; 
    ellY = -1000;
    
    ellX2 = -1000; 
    ellY2 = -1000;
    
    ellX3 = -1000; 
    ellY3 = -1000;
    
    ellX4 = -1000; 
    ellY4 = -1000;
    
    ellX5 = -1000; 
    ellY5 = -1000;
    
    ellX6 = -1000; 
    ellY6 = -1000;
    
    ellX7 = 1000; //all ellipses hidden except last one
    
    //for redline
      lineX1 = 1100; 
      lineY1 = 150;
      
    lineX2 = 1050; 
    lineY2 = 150;
   
    
    
  } else if (pos == 1) { 
  
  //-----------------------POSITION 1
    ellX = 100;  
    ellY = 450;
    
    ellX2 = 200; 
    ellY2 = 460;
    
    ellX3 = 300; 
    ellY3 = 470;
    
    ellX4 = 400; 
    ellY4 = 480;
    
    ellX5 = 500; 
    ellY5 = 490;
    
    ellX6 = 600; 
    ellY6 = 500;
    
    ellX7 = 700; 
    ellY7 = 550;
    
    //for redline
    lineX1 = 100; 
    lineY1 = 600;
    
    lineX2 = 150; 
    lineY2 = 250;
    
  } else if (pos == 2) { 
    
    //-------------------------------POSITION 2
   ellX = 100;   
    ellY = 400;
    
    ellX2 = 300;  
    ellY2 = 430;
    
    ellX3 = 200;  
    ellY3 = 630;
    
    ellX4 = 950;  
    ellY4 = 50;
    
    ellX5 = 1000; 
    ellY5 = 330;
    
    ellX6 = 1100; 
    ellY6 = 230;
    
    ellX7 = 1050; 
    ellY7 = 530;
    
    //for redline
    lineX1 = 250; 
    lineY1 = 200;
    
    lineX2 = 350; 
    lineY2 = 150;
    
  }
}
