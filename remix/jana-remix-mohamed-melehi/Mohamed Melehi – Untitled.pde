PShape swirlies;

void setup() {
  size(570, 650);
  noStroke();
  swirlies = loadShape("Swirlies.svg");
}

void draw() {
  background(#e97325);

  float cx = width/2;
  float cy = height/2;

 float alpha = (sin(frameCount * 0.02) + 1) * 127.5;  //+1 to remove negatives. to stretch 0–2 into 0–255, we multiply by half of 255. we move 0.02 units each frame.

  fill(0, alpha);           
  circle(cx, cy, 430);
  
  fill(25,100,209, alpha);  
  circle(cx, cy, 360);
  
  fill(181,8,29, alpha);   
  circle(cx, cy, 300);
   
  fill(244,125,45, alpha);  
  circle(cx, cy, 240);
  
  fill(255,176,71, alpha); 
  circle(cx, cy, 180);
   
  fill(87,181,74, alpha);  
  circle(cx, cy, 110);

 //ROTATION
  float angle = sin(frameCount * 0.03) * radians(10);

  push();
  translate(cx, cy); //move origin to center.
  rotate(angle);     //rotate
  translate(-cx, -cy); //move origin back so swirl draws in correct position
  shape(swirlies, 0, 0, width, height);  //draw swirlies
  pop();
  
}
