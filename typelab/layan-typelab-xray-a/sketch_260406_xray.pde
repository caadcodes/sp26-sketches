PImage imgA, imgB;

void setup() {
  size(1000, 1000);
  pixelDensity(1);
  imgA = loadImage("Untitled-4.png");  // bones image
  imgB = loadImage("Untitled-3.png");  // top image
  

}

void draw() {
  background(255);
 
  // bones image
  image(imgA, 0, 0, width, height);

  // mask
  PGraphics mask = createGraphics(width, height);
  mask.beginDraw();
  mask.background(0);  // black = hidden
  mask.fill(255);      // white = visible
  mask.noStroke();

  mask.rectMode(CENTER);
  mask.rect(mouseX, mouseY, 180, 150); 
  mask.endDraw();

 
  PImage maskedImg = imgB.copy();
  maskedImg.mask(mask);
  
  rectMode(CENTER);
  noFill();
  strokeWeight(10);
  stroke(255);
  rect(mouseX, mouseY, 180, 150);

  // image on top
  image(maskedImg, 0, 0, width, height);
}
