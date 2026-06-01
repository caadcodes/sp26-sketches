import geomerative.*;

RShape letter;
RPoint[] points;
RPoint[] ogPoints;

float s = 0;

void setup() {

  size(1000, 1000);
  //background(0);

  RG.init(this);
  RG.setPolygonizerLength(3);

  letter = RG.getText("#", "ABCMarfaVariableVF-Trial.ttf", 600, CENTER);
  points = letter.getPoints();

  ogPoints = new RPoint[points.length];

  for (int i = 0; i < points.length; i++) {
    ogPoints[i] = new RPoint(points[i].x, points[i].y);
  }

  frameRate(100);
  rectMode(CENTER);
}

void draw() {
  
  background(0);
  translate(width/2-130, height/2+100);

  for (int i = 0; i < points.length; i++) {
    float r = random(100, 110);
    float w = tan(radians(frameCount + i * 85));
    
    points[i].x = ogPoints[i].x + r + w;
    points[i].y = ogPoints[i].y + r + w;
  }

  noFill();
  strokeWeight(3);
  stroke(255);


  beginShape();
  
  for (int i = 0; i < frameCount%points.length; i+=2) {
    fill(s*5, s*15, s*25);
    noStroke();
    rect(points[i].x, points[i].y, 5, 5);
  }
  
  s += 0.02;
  
  endShape();
}
