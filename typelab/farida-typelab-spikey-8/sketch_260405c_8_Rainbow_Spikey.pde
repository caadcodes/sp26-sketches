import geomerative.*;
RShape letter;
RPoint[][] allPoints;
int dir = 1;  

void setup() {
  size(1000, 1000, P2D);
  frameRate(60);
  RG.init(this);
  RG.setPolygonizerLength(12);
  colorMode(HSB, 360, 100, 100);
  letter = RG.getText("8", "Monoton-Regular.ttf", 600, CENTER);
  allPoints = letter.getPointsInPaths();
}

void draw() {
  background(0);
  translate(width/2 - 30, height/2 + 250);

  float speed  = map(mouseX, 0, width, 0.01, 0.12);   // mouse X controls speed
  float spikeLen = map(mouseY, 0, height, 5, 40);     // mouse Y controls size

  for (int i = 0; i < allPoints.length; i++) {
    for (int j = 0; j < allPoints[i].length; j++) {
      float x = allPoints[i][j].x;
      float y = allPoints[i][j].y;
      float hue = (frameCount * 1.5 + j * 5) % 360;  // color cycles every 360 frames 

      pushMatrix();
      translate(x, y);
      rotate(frameCount * speed * dir + j * 0.1);  

      for (int k = 0; k < 3; k++) {         // 3 spikes per point, evenly spaced
        float angle = k * TWO_PI / 3;
        float hk = (hue + k * 40) % 360;    // each spike different color 
        stroke(hk, 90, 100);
        strokeWeight(0.8);
        line(0, 0, cos(angle) * spikeLen, sin(angle) * spikeLen);  
      }
      popMatrix();
    }
  }
}

void mousePressed() {    // flips direction 
  dir *= -1;
}
