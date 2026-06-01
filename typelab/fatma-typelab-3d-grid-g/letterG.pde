PGraphics pg;
char letter = 'G';
float fontSize = 620;
int step = 10, squareSize = 40, layers = 40;
ArrayList<PVector> hSquares = new ArrayList<PVector>();
ArrayList<PVector> vSquares = new ArrayList<PVector>();

void setup() {
  size(1000, 1000, P3D);
  pixelDensity(1);
  smooth(8);
  rectMode(CENTER);

  pg = createGraphics(width, height);
  pg.beginDraw();
  pg.background(0);
  pg.fill(255);
  pg.noStroke();
  pg.textAlign(CENTER, CENTER);
  pg.textFont(createFont("PingAR+LT-Regular.otf", 800));
  pg.textSize(fontSize);
  pg.text(letter, width/2, height/2 + 10);
  pg.endDraw();
  pg.loadPixels();

  for (int y = step; y < height - step; y += step) {
    for (int x = step; x < width - step; x += step) {
      if (bright(x, y)) {
        float h = sampleLine(x, y, true), v = sampleLine(x, y, false);
        (h > v ? hSquares : vSquares).add(new PVector(x - width/2, y - height/2));
      }
    }
  }
}

void draw() {
  background(0);
  translate(width/2, height/2, 0);
  rotate(PI);
  rotateY(frameCount * 0.01);
  rotateX(sin(frameCount * 0.02) * 0.25);

  for (int i = 0; i < layers; i++) {
    pushMatrix();
    translate(0, 0, map(i, 0, layers - 1, -220, 220));
    rotateZ(frameCount * 0.01 + i * 0.08);
    scale(1.0 + sin(frameCount * 0.05 + i * 0.3) * 0.08);
    drawLayer(i);
    popMatrix();
  }
}

void drawLayer(int li) {
  stroke(0);
  strokeWeight(1.5);
  color cA = color(0, 255, 80), cB = color(60, 255, 220);
  for (int i = 0; i < hSquares.size(); i++) {
    fill((i + li) % 2 == 0 ? cA : cB);
    PVector p = hSquares.get(i);
    rect(p.x, p.y, squareSize, squareSize);
  }
  for (int i = 0; i < vSquares.size(); i++) {
    fill((i + li) % 2 == 0 ? cB : cA);
    PVector p = vSquares.get(i);
    rect(p.x, p.y, squareSize, squareSize);
  }
}

boolean bright(int x, int y) {
  return brightness(pg.pixels[x + y * width]) > 10;
}

float sampleLine(int cx, int cy, boolean horiz) {
  int count = 0, total = 0;
  for (int d = -step; d <= step; d++) {
    int x = horiz ? cx + d : cx, y = horiz ? cy : cy + d;
    if (x >= 0 && x < width && y >= 0 && y < height) {
      if (brightness(pg.pixels[x + y * width]) > 10) count++;
      total++;
    }
  }
  return total == 0 ? 0 : (float) count / total;
}
