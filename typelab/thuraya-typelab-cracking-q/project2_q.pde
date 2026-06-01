PGraphics pg;
int tX = 50, tY = 50; //setting grid size
float[] fd = new float[tX * tY]; //fd stands for falling distance
float[] fs = new float[tX * tY]; //fs for falling speed
boolean[] on = new boolean[tX * tY]; //Power Switch. If false, the tile stays still. If true, the tile starts falling.

void setup() {
  size(800, 800);
  pixelDensity(1);
  frameRate(30);
  pg = createGraphics(800, 800);
  pg.beginDraw();
  pg.background(0);
  pg.stroke(255);
  pg.strokeWeight(6);
  pg.textFont(createFont("BytesquareRegularDemo-pglRy.ttf", 800));
  pg.textAlign(CENTER, CENTER);
  pg.text("q", width/2, height/2);
  pg.endDraw();
}

void draw() {
  background(0);
  int tW = width/tX, tH = height/tY; //width hght of each tile
  for (int y = 0; y < tY; y++) {
    for (int x = 0; x < tX; x++) {
      int i = y * tX + x;
      if (on[i]) { //only will run down if i press
        fs[i] += 0.8;
        fd[i] += fs[i];
        if (fd[i] > height) { fd[i] = -height * random(0.5, 2); fs[i] = 0; }
      }
      int dy = y * tH + int(fd[i]);
      if (dy > -tH && dy < height)
        copy(pg, x*tW, y*tH, tW, tH, x*tW, dy, tW, tH);
    }
  }
}

void mousePressed() {
  int tW = width/tX, tH = height/tY;
  for (int y = 0; y < tY; y++) {
    for (int x = 0; x < tX; x++) {
      int i = y * tX + x;
      float d = dist(x*tW, y*tH, mouseX, mouseY); //dist from mouse
      if (!on[i] && d < 200) { on[i] = true; fs[i] = random(-20, -6); }
    }
  }
}

//void keyPressed() {
 // if (key == 'r' || key == 'R') {
    //fd = new float[tX * tY];
   // fs = new float[tX * tY];
   // on = new boolean[tX * tY];
 // }
//}
