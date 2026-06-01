import geomerative.*;

PGraphics pg;

PFont[] fonts;   // array to hold fonts
int fontIndex = 0;  // current font index

void setup() {
  size(1000, 1000);
  pg = createGraphics(width, height);

  //6 fonts
  fonts = new PFont[6];
  fonts[0] = createFont("TINY5x3-100.otf", 1000);
  fonts[1] = createFont("TINY5x3-120.otf", 1000);
  fonts[2] = createFont("TINY5x3-140.otf", 1000);
  fonts[3] = createFont("TINY5x3-160.otf", 1000);
  fonts[4] = createFont("TINY5x3-180.otf", 1000);
  fonts[5] = createFont("TINY5x3-200.otf", 1000);
}

void draw() {
  pg.beginDraw();

  pg.fill(0, 20);// the background
  pg.rect(0, 0, pg.width, pg.height);

  float r = 128 + sin(frameCount * 0.05) * 127;
  float g = 128 + sin(frameCount * 0.07) * 127;
  float b = 128 + sin(frameCount * 0.09) * 127;

  pg.fill(r, g, b);
  pg.textAlign(CENTER, CENTER);

  //current font
  pg.textFont(fonts[fontIndex], 1000);

  float x = pg.width/2 + tan(frameCount * 0.05) * 100;
  float y = pg.height/25 + tan(frameCount * 0.03) * 50;

  pg.text("R", x, y);

  pg.endDraw();
  image(pg, 0, 0);
  
}

// switching the font on mouse press
void mousePressed() {
  fontIndex = (fontIndex + 1) % fonts.length;
    }
