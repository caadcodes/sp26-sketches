import geomerative.*;
RShape letter;
RPoint[][] allPoints;
float chaos = 0;
float offsetAmt = 0.5;

void setup() {
  size(1000, 1000, P3D);
  pixelDensity(1); // 1= more pixely , 2= clearer 
  background(0); 
  frameRate(60);
  RG.init(this);
  RG.setPolygonizerLength(5);
  letter = RG.getText("!", "Arial Black.ttf", 600, CENTER);
  allPoints = letter.getPointsInPaths();
}

void draw() {
  translate(width/2-80, height/2 + 200);
  noFill();

  float t = frameCount % 160;  // modulo , resets after 180 frames 
  chaos = map(t, 0, 160, 0, 3000);  // when t=0 no chaos, when t= 160 chaos=3000
  stroke(map(chaos, 0, 3000, 150, 255), 0, 0); // chaos= 0 = dark red  // chaos= 3000 = bright red 

  for (int pass = 0; pass < 4; pass++) {
    strokeWeight(map(pass, 0, 3, 0.4, 1.2));  // loop lines 4x

    for (int i = 0; i < allPoints.length; i++) {
      beginShape();
      for (int j = 0; j < allPoints[i].length; j++) {
        float vx = allPoints[i][j].x + noise(allPoints[i][j].x * 0.01, frameCount * 0.02) * chaos - chaos/2;
        float vy = allPoints[i][j].y + noise(allPoints[i][j].y * 0.01, frameCount * 0.02) * chaos - chaos/2;
        vx += random(-offsetAmt, offsetAmt);  // adds a sketchy effect
        vy += random(-offsetAmt, offsetAmt);
        vertex(vx, vy);
      }
      endShape(CLOSE);
    }
  }
}

void mousePressed() {
  offsetAmt += 2; 
}
