PImage mushroomi; //background image of artwork 
PShape shroomz1; ///vectors 

boolean showSVG = false; //boolean to make true or false. It's like a switch. As of now it's turned off 

void setup() {
  size(950, 700);
  mushroomi = loadImage("mushroomi.jpg"); //make sure format name is the same
  shroomz1 = loadShape("shroomz1.svg");
}

void draw() {

  if (!showSVG) { //! makes it a not. so with the showSVG it becomes 'not flase' .
 //before the mouse press
    image(mushroomi, 0, 0, width, height);

    shroomz1.disableStyle();
    fill(random(255), random(255), random(255));
    noStroke();
    shape(shroomz1, 0, 0, width, height);

  } else {
// AFTER mouse press
    background(random(255), random(255), random(255));

    shroomz1.disableStyle();
    fill(random(255), random(255), random(255));
    noStroke();
    shape(shroomz1, 0, 0, width, height);
  }
}

void mousePressed() {
  showSVG = !showSVG; // if it was false it becomes true. switches back
}
