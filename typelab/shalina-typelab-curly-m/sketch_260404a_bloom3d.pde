import geomerative.*;

RShape letterShape;
RPoint[] points;
RPoint[] originalPoints;

float spreadAmount = 0;

void setup() {
  
  size(800, 600, P3D); 

  RG.init(this);
  RG.setPolygonizerLength(1);

  letterShape = RG.getText("m", "Sandra.ttf", 200, CENTER);
  points = letterShape.getPoints();

  // store original positions
  originalPoints = new RPoint[points.length];
  for (int i = 0; i < points.length; i++) {                         
    originalPoints[i] = new RPoint(points[i].x, points[i].y);
  }
}

void draw() {
  background(0);

  lights(); 

  //-------------------------------------------------------------------------------------control spread
  if (mousePressed) {
    spreadAmount = lerp(spreadAmount, 10, 0.07); 
  } else {
    spreadAmount = lerp(spreadAmount, 0, 0.07);
  }

  // move points
  for (int i = 0; i < points.length; i++) {

    float angle = i * 50;

    float targetX = originalPoints[i].x + cos(angle) * spreadAmount;
    float targetY = originalPoints[i].y + sin(angle) * spreadAmount;

    points[i].x = lerp(points[i].x, targetX, 0.2);
    points[i].y = lerp(points[i].y, targetY, 0.2);
  }

  //-------------------------------- POSITION + ROTATION
  translate(width/2, height/2+60 );

  //rotateY(frameCount * 0.01); 

  //-------------------------------- DRAW SPHERES
  noStroke();
  fill(#F62DAE);

  for (int i = 0; i < points.length; i++) {
    pushMatrix();
    translate(points[i].x, points[i].y, 0);
    sphere(2);
    popMatrix();
  }
}
