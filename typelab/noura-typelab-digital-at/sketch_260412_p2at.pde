PGraphics pg;
PFont font;

int cols = 80;
int rows = 80;

void setup () {
  size(1000, 1000, P3D);
  frameRate(24);

  font = createFont("TickingTimebombBB_ital.ttf", 100);

  pg = createGraphics(width, height);
  pg.beginDraw();
  pg.background(0);
  pg.fill(255);
  pg.textFont(font);
  pg.textSize(400);
  pg.textAlign(CENTER, CENTER);
  pg.text("@", 250, 250);
  pg.endDraw();
}

void draw() {
  background(0);
  lights();

  blendMode(ADD);

  translate(width/2, height/2);

  float tileW = width / cols;
  float tileH = height / rows;

  for (int x = 0; x < cols; x++) {
    for (int y = 0; y < rows; y++) {

      int px = int(x * tileW);
      int py = int(y * tileH);

      float b = brightness(pg.get(px, py));

      if (b > 100) {

        pushMatrix();

        float posX = x * tileW - width/2;
        float posY = y * tileH - height/2;

        float z = (frameCount * 5 + y * 10) % 200;
        z = z - 100;  // scan effect 
      //  float z = y * 2; // no scan

        translate(posX, posY, z);

        float d = dist(mouseX - width/2, mouseY - height/2, posX, posY);

        if (d < 80) {

          fill(0, 255, 120);
          textFont(font);
          textSize(15);
          textAlign(CENTER, CENTER);

          String chars = "01@";
          String c = str(chars.charAt(int(random(chars.length()))));

          text(c, 0, 0);

        } else {

          stroke(0, 255, 120);
          strokeWeight(1.5);

          float barLength = map(cos(frameCount * 0.05 + x), -1, 1, 10, 40);

          if (random(1) > 0.1) {
            line(0, 0, 0, 0, 0, z + barLength);
          }
        }

        popMatrix();
      }
    }
  }
}
