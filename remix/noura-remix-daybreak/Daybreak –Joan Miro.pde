// green 90, 190, 90
// blue 60, 120, 200
// yellow 255, 204, 0  
float angle = 0;
float spinBoost = 0;

void setup() {
size(800, 1000);
background(60, 120, 200); 
frameRate(20);
}

void draw() {
  rectMode(CENTER);
  fill(60, 120, 200);
rect(width/2, height/2, width,height); 

// BACKGROUND thing 
noStroke();
fill(90, 190, 90);
//ellipse(x, y, w, h) 
stroke(0);
strokeWeight(5);
ellipse(398,100,300,390);
noStroke();
rectMode(CENTER);
rect(600,1080/2,400,1080);


// RED BODY(?) shape part 
//rect(x, y, w, h) 
//ellipse(x, y, w, h) 
stroke(0);
strokeWeight(25);
fill(170, 0, 0);  
rect(400, 750, 350, 320,40);
rectMode(CENTER);
ellipse(400, 640, 350, 500); 
noStroke();
rect(400, 750, 325, 290,40);


//TRIANGLE(x1, y1, x2, y2, x3, y3)
stroke(0);
strokeWeight(5);
fill(255, 204, 0); 
triangle(300, 250, 600, 200, 450, 500); // 1 left  2  3 bottom(?)
// lines by head  
// line(x1, y1, x2, y2);
strokeCap(PROJECT);
strokeWeight(7);
line(450, 495, 610, 180); // right

//triangle the smaller one
noStroke();
fill(0);
triangle(380, 380, 490, 410, 450, 500); // 1 left  2  3 bottom(?)

//curve(x1, y1, x2, y2, x3, y3, x4, y4)  
//curve(x1, y1, z1, x2, y2, z2, x3, y3, z3, x4, y4, z4)

// CURVE IN TRIANGLE
noFill();
stroke(0);
strokeWeight(3);
curve(300, 200, 450, 150, 340, 340, -90, -30); // inside triangle head 

strokeCap(ROUND); // bring back to normal

// trapezoid on bottom
  fill(0); 
  beginShape();
  vertex(270, 900); //  left
  vertex(500, 900); //  right
  vertex(550, 1000); //  right
  vertex(250, 1000); //  left
  endShape(CLOSE);

// two lines by trapezoid inshallah   YES worked out 
// line(x1, y1, x2, y2);
strokeWeight(20);
line(550, 1000, 475, 850); // right
line(250, 1000, 285, 850); // left

noStroke();
// ellipse(x, y, width, height)
fill(0);
// by triangle
ellipse(525, 350, 30, 30); // right of face, slightly smaller than the rest 
ellipse(370, 280, 15, 15); // top middle

// line(x1, y1, x2, y2);
// line by dot
stroke(0);
strokeWeight(3);
line(370, 280, 450, 150); // dot to top
// line(x1, y1, x2, y2);
line(370, 350, 370, 320); // small under dot

// line on the side connecting circles i think - i know 
// line(x1, y1, x2, y2);
stroke(0);
strokeWeight(3);
line(96, 460, 96, 790);

// STAR SHAPE
  stroke(255);
  strokeWeight(2);
  
  // center star
  float cx = 170;
  float cy = 375;
  
  pushMatrix();
  translate(cx, cy);   
  rotate(radians(angle)); 
 
  line(0, -35, 0, 35);       // I 
  line(-20, -25, 20, 25);    // \ 
  line(20, -25, -20, 25);    // / 
  line(30, 0, -30, 0);       // - 
  
  popMatrix();
  angle += 2; 
  angle += spinBoost;




//CIRCLES

float minSize = 35;
float maxSize = mousePressed ? 120 : 55;
noStroke();
fill(0);
//  1 top
float d1 = map(cos(frameCount * 0.1), -1, 1, minSize, maxSize);
ellipse(95, 450, d1, d1);
//  2 bottom one
float d2 = map(sin(frameCount * 0.1), -1, 1, minSize, maxSize);
ellipse(95, 800, d2, d2);
// 3 green side
float d3 = map(cos(frameCount * 0.1), -1, 1, minSize, maxSize);
ellipse(700, 600, d3, d3);

if (mousePressed) {
  filter(INVERT);
}
}
  void mousePressed() {
  spinBoost = 15;   // fast spin
}
void mouseReleased() {
  spinBoost = 0;    // back to normal
}
