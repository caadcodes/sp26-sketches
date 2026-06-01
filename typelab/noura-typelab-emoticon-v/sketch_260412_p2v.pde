PGraphics pg;
PFont font;

boolean flipped = false;
boolean invert = false;

float t = 0;

void setup () {
  size(850, 850, P3D);
  frameRate(5);

  font = createFont("arial_narrow_7", 100);

  pg = createGraphics(width, height);
}

void draw() {

  t += 0.1;

  pg.beginDraw();
  pg.background(0);
  pg.fill(255);
  pg.textFont(font);
  pg.textAlign(CENTER, CENTER);
  pg.textSize(200);

  // click invert
  if (invert) {
   // pg.background);
    pg.fill(random(100), random(200), random(200));
  } else {
    pg.background(0);
    pg.fill(255);
  }

  float shift = invert ? sin(t) * 20 : 0;

  // v flipped
  if (!flipped) {

    pg.pushMatrix();
    pg.translate(200 + shift, 500 + shift);
    pg.rotate(-HALF_PI);
    pg.text("V", 0, 0);
    pg.popMatrix();

    pg.pushMatrix();
    pg.translate(350 - shift, 650 + shift);
    pg.text("V", 0, 0);
    pg.popMatrix();

    pg.pushMatrix();
    pg.translate(500 + shift, 650 - shift);
    pg.text("V", 0, 0);
    pg.popMatrix();

    pg.pushMatrix();
    pg.translate(650 - shift, 500 - shift);
    pg.rotate(HALF_PI);
    pg.text("V", 0, 0);
    pg.popMatrix();

  } else {

    pg.pushMatrix();
    pg.translate(200 - shift, 500 - shift);
    pg.rotate(HALF_PI);
    pg.text("V", 0, 0);
    pg.popMatrix();

    pg.pushMatrix();
    pg.translate(350 + shift, 650 - shift);
    pg.text("V", 0, 0);
    pg.popMatrix();

    pg.pushMatrix();
    pg.translate(500 - shift, 650 + shift);
    pg.text("V", 0, 0);
    pg.popMatrix();

    pg.pushMatrix();
    pg.translate(650 + shift, 500 + shift);
    pg.rotate(-HALF_PI);
    pg.text("V", 0, 0);
    pg.popMatrix();

  }

  pg.endDraw();
  image(pg, 0, 0);
}

void mousePressed() {
  flipped = !flipped;
  invert = !invert;  
}
