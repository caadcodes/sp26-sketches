import processing.sound.*;

PGraphics pg;
PFont font;


void setup () {
  font = createFont ("ABCMarfaVariableVF-Trial.ttf", 400);
  
  size(1000, 1000);
  
  pg = createGraphics (1000, 1000);
  pixelDensity(1); 

}

void draw() {
  background(0);
  
  float c = map(mouseX, 0, width, 255, 50);

  pg.beginDraw(); 
  pg.background(0);
  pg.fill(c, 100, 255);
  pg.textFont(font); 
  pg.textSize(800);
  pg.pushMatrix();
  pg.translate(width/2, height/2-100); 
  pg.textAlign(CENTER, CENTER);
  pg.text("s", 0, 0); 
  pg.popMatrix();
  pg.endDraw(); 

  image(pg, 0, 0);

  int tilesX = 500; 
  int tilesY = 500;
  int tileW = width/tilesX;
  int tileH = height/tilesY;

  for (int y = 0; y < tilesY; y++) {
    for (int x = 0; x < tilesX; x++) {

      int w2 = int(sin(frameCount * 0.05 + ( x * y )) * (mouseX*mouseY)/700);
      int w4 = int(cos(frameCount * 0.05 + ( x * y )) * (mouseX*mouseY)/450);

      int sx = x * tileW + w2 - w4;
      int sy = y * tileH + w2;
      int sw = tileW;
      int sh = tileH;

      int dx = x * tileW;
      int dy = y * tileH;
      int dw = tileW;
      int dh = tileH;

      copy(pg, sx, sy, sw, sh, dx, dy, dw, dh); 
    }
  }
}
