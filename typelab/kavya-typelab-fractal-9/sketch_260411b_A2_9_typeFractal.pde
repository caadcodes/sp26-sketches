import geomerative.*;

RShape letter;
RPoint[][] points;

int x = 0;
float len = 20;
float a;
float angle;

void setup() {

  size(1000, 1000);

  RG.init(this);
  RG.setPolygonizerLength(3);

  letter = RG.getText("9", "ABCMarfaVariableVF-Trial.ttf", 800, CENTER);
  points = letter.getPointsInPaths();

  frameRate(100);
}

void draw() {

  background(0);

  translate(width/2-30, height/2+270);

  a = map(mouseX, 0, width, 0, 50); // makes fractal open and close
  angle = map(mouseY, height, 0, 0, 6.4);
  float c = map(mouseX, 0, width, 255, 0);


  noFill();
  stroke(c, 255, 100); // yellow to green

  for (int i = 0; i < points.length; i++) {
    beginShape();
    for (int j = 0; j < points[i].length; j+=7) {
      pushMatrix();
      translate(points[i][j].x, points[i][j].y);
      rotate(angle);
      line(0, 0, 0, -len);
      translate(0, -len);
      branch(len);
      popMatrix();
    }
    endShape();
  }
}

void branch(float l) {
  l = l*0.66;

  if (l > 2) { //to run only if length is more than 2 to avoid error
    pushMatrix();
    rotate(radians(a));

    line(0, 0, 0, -l);
    translate(0, -l);
    
    branch(l);
    popMatrix();


    pushMatrix();
    rotate(radians(-a));

    line(0, 0, 0, -l);
    translate(0, -l);

    branch(l);
    popMatrix();
  }
}
