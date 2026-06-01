import geomerative.*;

RShape letter;
RPoint[][] allPoints;

void setup() {
  size(800, 800);
  RG.init(this);
  RG.setPolygonizerLength(5);

  letter = RG.getText("7", "Arial Black.ttf", 500, CENTER);
  allPoints = letter.getPointsInPaths();
}

void draw() {
  background(0);
  translate(width/2, height/2 + 150);

  float stretch = map(mouseX, 0, width, 0.5, 1.5);
  float waveAmount = map(mouseY, 0, height, 0, 40);

  fill(255);
  noStroke();

  for (int i = 0; i < allPoints.length; i++) {
    for (int j = 0; j < allPoints[i].length; j++) {

      float x = allPoints[i][j].x;
      float y = allPoints[i][j].y;

      float wave = tan(radians(x + frameCount * 2)) * waveAmount;

   float newX = x * stretch;
   float newY = y + wave;

      ellipse(newX, newY, 4, 4);
    }
  }
}
