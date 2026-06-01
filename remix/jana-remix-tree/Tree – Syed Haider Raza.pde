//STARTING AND SETTLED STATE
boolean ordered = false;     // are we in chaos or order state? 
float settle = 0.0;          // 0 = chaos, 1 = fully ordered. Our starting value is 0, but it can change.
float settleSpeed = 0.03;    // animation speed

// Circle (bindu) position   // THIS IS WHERE MY CIRCLE IS
float cx = 300; 
float cy = 170;
float cd = 160;

// CHAOS STATE
float chaosAmount = 55;      // how messy it starts (pixels)
float wobbleAmount = 10;     
int chaosSeed = 12345;       // keeps chaos consistent frame-to-frame. makes random numbers repeat the same sequence!!

void setup() {
  size(600, 750);
  noStroke();
}

void draw() {
  
  float target;

if (ordered == true) {  //Is ordered equal to true? If ordered is true → we have a target value of 1, If ordered is false → target value 0
  target = 1.0;
} 
else {
  target = 0.0;
} 

  //Animation toward target. Min and max make sure settle never goes past the target.
  if (settle < target) settle = min(target, settle + settleSpeed);   //if settle is less than where we want to go, we need to increase settle, but never above "target". min controls that
  if (settle > target) settle = max(target, settle - settleSpeed);

  // BACKGROUND - big middle rect
  
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(254, 209, 82);
}
  rect(30, 30, 540, 690);

  // TRIANGLES AT THE BOTTOM
  
  //Bottom left 1/3
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(37, 47, 96);  // correct original color
}
  triangle(30, 720, 300, 720, 150, 573);

  //Bottom left 3/3
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(63, 23, 7); 
}
  triangle(30, 458, 30, 720, 150, 573);

  //Bottom left 2/3
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(26, 101, 162);  
}
  triangle(30, 573.5, 30, 720, 150, 573);

  //Bottom right 1/3
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(26, 101, 162);  
}
  triangle(570, 720, 300, 720, 450, 573);

  //Bottom right 3/3
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(234, 71, 18);
}
  triangle(570, 458, 570, 720, 450, 573);

  //Bottom right 2/3
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(36, 35, 53);
}
  triangle(570, 573.5, 570, 720, 450, 573);

  //TRIANGLE LOOP
  push();
  translate(0, 280);

  int firstTipY = 440;  //Y position of first triangle tip
  int firstTopY = 110;  //Y position of top edge
  int step = 40;        //how much each stripe moves up
  int stripes = 10;

  // Make random stable per frame
  randomSeed(chaosSeed);

  // How much chaos is left right now?
  float chaosNow = chaosAmount * (1.0 - settle);  //controls how messy things are when i'm not in settle mode

  for (int i = 0; i < stripes; i = i + 1) {   //i starts at 0, i < 10, increase by 1 each time

    int currentTipY = firstTipY - i * step;   //stripe keeps moving upward
    int currentTopY = firstTopY - i * step;

    // the colors
    if (i == 0) fill (149, 26, 23);
    else if (i == 1) fill(219, 86, 35);
    else if (i == 2) fill(0);
    else if (i == 3) fill(40, 70, 150);
    else if (i == 4) fill(30, 170, 170);
    else if (i == 5) fill(219, 86, 35);
    else if (i == 6) fill(224, 43, 36);
    else if (i == 7) fill(0);
    else if (i == 8) fill(40, 70, 150);
    else if (i == 9) fill(254, 209, 82);

 
    // TRIANGLE RANDOM OFFSETS (How much should each triangle corner wiggle?). Each triangle has 3 points, and each can move in 2 directions so we have 6 values. 
    float r1x = random(-5, 5) * chaosNow;   //we move each triangle point randomly. random is between -5 and 5.
    float r1y = random(-5, 5) * chaosNow;
    float r2x = random(-5, 5) * chaosNow;
    float r2y = random(-5, 5) * chaosNow;
    float r3x = random(-5, 5) * chaosNow;
    float r3y = random(-5, 5) * chaosNow;

    // subtle wave wobble 
    float wobble = sin(radians(frameCount * 2 + i * 25)) * wobbleAmount * (1.0 - settle);

    // Correct triangle coords (ordered)
    float x1 = 300;
    float y1 = currentTipY;

    float x2 = 650;
    float y2 = currentTopY;

    float x3 = -40;
    float y3 = currentTopY;

    // Apply chaos (0 when settle=1)
    triangle(
      x1 + r1x, y1 + r1y + wobble,
      x2 + r2x, y2 + r2y,
      x3 + r3x, y3 + r3y
    );
  }

  pop();

  //FRAMES
  
  //Top left
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(219, 86, 35);
}
  rect(0, 0, 30, 375);
  rect(0, 0, 300, 30);
  
  //
  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(113, 42, 26);
}
  rect(0, 375, 30, 375);
  rect(0, 720, 300, 30);

  if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(183, 39, 30);
}
  rect(300, 0, 300, 30);
  rect(570, 0, 30, 375);

if (!ordered) {
  fill(random (256), random (256), random (256));   
} else {
  fill(66, 28, 9);
}
  rect(570, 375, 30, 375);
  rect(300, 720, 300, 30);

  // PULSATING CIRCLE
  float pulse = (1.0 - settle) * (sin(radians(frameCount * 4)) * 4); //make the circle grow and shrink slightly over time
  fill(142, 35, 27);
  circle(cx, cy, cd + pulse);

  // RING AROUND CIRCLE
  if (!ordered) {
    noFill();
    stroke(254, 209, 82, 140);
    strokeWeight(3);
    circle(cx, cy, cd + 18 + pulse);
    noStroke();
  }
}

void mousePressed() {
  float d = dist(mouseX, mouseY, cx, cy); //calculate distance between my position on screen and centre of the circle
  if (d <= cd/2) {                       //If the distance from the click to the center is less than or equal to the radius, then the click was inside the circle
    ordered = !ordered;
  }
}
