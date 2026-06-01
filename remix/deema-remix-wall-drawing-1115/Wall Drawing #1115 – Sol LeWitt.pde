 color[] unicorn = {
  color(255, 30, 30),     // Red
  color(255, 127, 30),   // Orange
  color(255, 255, 30),   // Yellow
  color(30, 255, 30),     // Green
  color(30, 30, 255),     // Blue
  color(75, 30, 130),    // Indigo
  color(148, 30, 211)   // Violet
};

 float amount = 24;  // number of elements to distribute
 float step = 360 / amount; 
 int rings = 70;


void setup(){
  size(1000,1000);
  frameRate(15);
  rectMode(CENTER);
}

void draw(){
  
  float amountX = 35;      // amount of elements across the X
  float amountY = 20;       // amount of elements across the Y
 
  float amountW = width/35;   // amount distributed across the X, 1000/20
  float amountH = height/20;   // amount distributed across the Y, 1000/20
 
    for (int i = 0; i<amountX; i++) {    // controls the columns
    for (int j = 0; j<amountY; j++) {  // controls the rows
 
    rect(i*width/35, j*height/20, 30, random(30,150)); 

  noStroke();
  color selectedColor = unicorn[int(random(unicorn.length))];
  fill(selectedColor);
       
}
}

  translate(width/2, height/2); 
  
    for (int r = 0; r < rings; r++) {

    float radius = map(r, 0, 90, 10, 500); //distance from the center
    float size   = map(r, 0, 90, 15, 80); //amakes the boxes get bigger as they move outwards

    for (int i = 0; i < 40; i++) {
      drawCircle(i, radius, size, r);
    }
  
//  for (int i = 0; i < amount; i++) {   // i starts at 0, repeats 24 times, keeps going until we reach 24.
//   drawCircle(i);
  }
}




void drawCircle(int i, float radius, float size, int ring) {
  push();

rotate(radians(i * step));

  color selectedColor = unicorn[int(random(unicorn.length))];
  fill(selectedColor);
  rect(radius, 0, random(30,90), size); // (x, y, w, h)

  pop();
}

//void drawCircle(int i){
//  push();
//   noStroke();
//   color selectedColor = rainbow[int(random(rainbow.length))];
//   fill(selectedColor);
 
//   rectMode(CENTER);
//   rotate(radians(i * step));  //i is counting, * step sets the spacing (360/amount), and rotate!
//   rect (200, 0, random(30,90), random(30,90));  
//  pop();
//}


//push(); 

//   noStroke();
//   color selectedColor = rainbow[int(random(rainbow.length))];
//   fill(selectedColor);
 
//   rectMode(CENTER);
//   rotate(radians(i * step));  //i is counting, * step sets the spacing (360/amount), and rotate!
//   rect (200, 0, random(30,90), random(30,90));  

//pop();
//  }
