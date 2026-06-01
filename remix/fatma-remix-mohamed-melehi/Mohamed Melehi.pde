// note: -- (decrement) Substracts the value of an integer variable by 1.

//PShape redWave1;
//PShape greenWave1;
//PShape pinkWave1;
//PShape greenWave2;
//PShape pinkWave2;
//PShape greenWave3;
//PShape pinkWave3;
//PShape redWave2;
//PShape greenWave4;
//PShape pinkWave4;
//PShape greenWave5;
//PShape pinkWave5;
//PShape greenWave6;
//PShape pinkWave6;

//void setup (){
//  size (700, 805);
//  background (0);
//  redWave1 = loadShape("redWave1.svg");
//  greenWave1 = loadShape("greenWave1.svg");
//  pinkWave1 = loadShape("pinkWave1.svg");
//  greenWave2 = loadShape("greenWave2.svg");
//  pinkWave2 = loadShape("pinkWave2.svg");
//  greenWave3 = loadShape("greenWave3.svg");
//  pinkWave3 = loadShape("pinkWave3.svg");
//  redWave2 = loadShape("redWave2.svg");
//  greenWave4 = loadShape("greenWave4.svg");
//  pinkWave4 = loadShape("pinkWave4.svg");
//  greenWave5 = loadShape("greenWave5.svg");
//  pinkWave5 = loadShape("pinkWave5.svg");
//  greenWave6 = loadShape("greenWave6.svg");
//  pinkWave6 = loadShape("pinkWave6.svg");
//}

//void draw (){
//  push ();
//  noStroke();
//  fill (255);
//  translate (width/2, height/2);
//  ellipse (0, 0, 690,690);
//  pop ();
  
//  push ();
//  noStroke();
//  fill (#e8bd1f);
//  translate (width/2, height/2);
//  ellipse (0, 0, 615, 615);  
//  pop();
  
//  push ();
//  noStroke();
//  fill (#db9028);
//  translate (width/2, height/2);
//  ellipse (0, 0, 540, 540);  
//  pop();
  
//  push ();
//  noStroke();
//  fill (#da3832);
//  translate (width/2, height/2);
//  ellipse (0, 0, 470, 470);  
//  pop();
  
//  push ();
//  noStroke();
//  fill (#656f9d);
//  translate (width/2, height/2);
//  ellipse (0, 0, 395, 395);  
//  pop();
  
  
//  shape (redWave1, 0, 0);
//  shape (greenWave1, 0, 0);
//  shape (pinkWave1, 0, 0);
//  shape (greenWave2, 0, 0);
//  shape (pinkWave2, 0, 0);
//  shape (greenWave3, 0, 0);
//  shape (pinkWave3, 0, 0);
//  shape (redWave2, 0, 0);
//  shape (greenWave4, 0, 0);
//  shape (pinkWave4, 0, 0);
//  shape (greenWave5, 0, 0);
//  shape (pinkWave5, 0, 0);
//  shape (greenWave6, 0, 0);
//  shape (pinkWave6, 0, 0);
//}

// top left
PShape redWave1;
PShape greenWave1;
PShape pinkWave1;
PShape greenWave2;
PShape pinkWave2;
PShape greenWave3;
PShape pinkWave3;

// bottom right
PShape redWave2;
PShape greenWave4;
PShape pinkWave4;
PShape greenWave5;
PShape pinkWave5;
PShape greenWave6;
PShape pinkWave6;


//ENTRANCE: waves start offscreen then move into their position 0,0
int waveDuration = 120; // each wave takes 120 frames (2 secomds) to slide into place
int waveDelay  = 30; // delay between each wave starting its entrance
float startingDist  = 180; // starting offset distance, how far waves begin from final position

//CONTINUOUS MOTION
int inOutTime = 60; // duration of one in–out cycle in frames
float inOutDistance = 10; //maximum distance of movement
int startFrame = 0;


void setup() {
  size(700, 805);

  redWave1   = loadShape("redWave1.svg");
  greenWave1 = loadShape("greenWave1.svg");
  pinkWave1  = loadShape("pinkWave1.svg");
  greenWave2 = loadShape("greenWave2.svg");
  pinkWave2  = loadShape("pinkWave2.svg");
  greenWave3 = loadShape("greenWave3.svg");
  pinkWave3  = loadShape("pinkWave3.svg");

  redWave2   = loadShape("redWave2.svg");
  greenWave4 = loadShape("greenWave4.svg");
  pinkWave4  = loadShape("pinkWave4.svg");
  greenWave5 = loadShape("greenWave5.svg");
  pinkWave5  = loadShape("pinkWave5.svg");
  greenWave6 = loadShape("greenWave6.svg");
  pinkWave6  = loadShape("pinkWave6.svg");
}


void draw() {
  background(0);
  circles();

  int t = frameCount - startFrame; // how many frames passed since the animation started
  int totalPairs = 7; // total number of wave pairs that will enter together
  int entryEndT = (totalPairs - 1) * waveDelay + waveDuration; // when the entrance animation finishes, use to start next part of the animation

// if the entrance phase is not over, keep sliding in the waves
// else switch to the continuous in and out motion
  if (t < entryEndT) {
    drawEntrance(t);
  } else {
    drawInOutMotion(t - entryEndT);
  }
}


// WAVE ENTRANCE (newest drawn first so older sits on top)
// Draw the entrance using the current animation time t
void drawEntrance(int t) {
  // loop through the 7 wave pairs, start at 6 and go down to 0
  // so it draws thenewest waves first
  for (int pair = 6; pair >= 0; pair--) {
    
    // when this wave pair should begin entering
    int startT = pair * waveDelay;
    // wave entrance progress, 0 didnt started, 1 entered
    float p = constrain((t - startT) / float(waveDuration), 0, 1);
    if (p <= 0) continue; // if progress is 0 or negative, dont draw the pair yet

    // i dont want the motion to be at a constant speed
    // i want the waves to kind of ease in ans out
    float entranceProgress = 0.5-0.5* cos(PI*p); // (0.5-0.5*) IMPORTANT converts the cosine output so there is no negative so lerp can be used

    // draw the matching top and bottom waves 
    // slide them in from opposite diagonal offsets
    drawWave(getTopWave(pair), entranceProgress, -startingDist, -startingDist);
    drawWave(getBottomWave(pair), entranceProgress, startingDist, startingDist);
  }
}


// After entrance continuous loop
void drawInOutMotion(int afterT) { // after all waves entered

  float loop = (afterT %inOutTime) / float(inOutTime); // create a repeating 0–1 value that controls the continuous motion
  // same ease in and out motion as before
  float motionProgress = 0.5-0.5* cos(PI * loop); // (0.5-0.5*) IMPORTANT converts the cosine output so there is no negative so lerp can be used
  float back = -inOutDistance * sin(PI * motionProgress); // start 0, move to inoutdistance, then back to origin 0

  // top left
  // shift x and y back
  drawShiftedWave(redWave1,back,back); 
  drawShiftedWave(greenWave1,back,back);
  drawShiftedWave(pinkWave1,back,back);
  drawShiftedWave(greenWave2,back,back);
  drawShiftedWave(pinkWave2,back,back);
  drawShiftedWave(greenWave3,back,back);
  drawShiftedWave(pinkWave3,back,back);

  // bottom right 
  // -back because its the opposite direction
  drawShiftedWave(redWave2,-back,-back);
  drawShiftedWave(greenWave4,-back,-back);
  drawShiftedWave(pinkWave4,-back,-back);
  drawShiftedWave(greenWave5,-back,-back);
  drawShiftedWave(pinkWave5,-back,-back);
  drawShiftedWave(greenWave6,-back,-back);
  drawShiftedWave(pinkWave6,-back,-back);
}


// slide in, move a wave from its starting offset position into its final position
void drawWave(PShape waveShape, float entranceProgress, float startOffsetX, float startOffsetY) {
  pushMatrix();
  // move from startOffsetX toward 0 based on how much entranceProgress is
  // lerp(start, stop, amt)
  translate(lerp(startOffsetX, 0, entranceProgress), lerp(startOffsetY, 0, entranceProgress)); // using translate bc of svg already having coordinate constraints
  shape(waveShape, 0, 0);
  popMatrix();
}


// temporarily move the drawing position, draw the wave, and then move the drawing position back
// slight shift in movement
void drawShiftedWave(PShape waveShape, float shiftX, float shiftY) {
  pushMatrix();
  translate(shiftX, shiftY);
  shape(waveShape, 0, 0);
  popMatrix();
}


PShape getTopWave(int pair) { // identify the matching pairs from top
  if (pair == 0) return redWave1;
  if (pair == 1) return greenWave1;
  if (pair == 2) return pinkWave1;
  if (pair == 3) return greenWave2;
  if (pair == 4) return pinkWave2;
  if (pair == 5) return greenWave3;
  return pinkWave3;
}

PShape getBottomWave(int pair) { //identify the matching pairs with bottom
  if (pair == 0) return redWave2;
  if (pair == 1) return greenWave4;
  if (pair == 2) return pinkWave4;
  if (pair == 3) return greenWave5;
  if (pair == 4) return pinkWave5;
  if (pair == 5) return greenWave6;
  return pinkWave6;
}


void circles() {
  push();
  noStroke();
  fill(255);
  translate(width/2, height/2);
  ellipse(0, 0, 690, 690);
  pop();

  push();
  noStroke();
  fill(#e8bd1f);
  translate(width/2, height/2);
  ellipse(0, 0, 615, 615);
  pop();

  push();
  noStroke();
  fill(#db9028);
  translate(width/2, height/2);
  ellipse(0, 0, 540, 540);
  pop();

  push();
  noStroke();
  fill(#da3832);
  translate(width/2, height/2);
  ellipse(0, 0, 470, 470);
  pop();

  push();
  noStroke();
  fill(#656f9d);
  translate(width/2, height/2);
  ellipse(0, 0, 395, 395);
  pop();
}


void mousePressed() {
    startFrame = frameCount;
}
