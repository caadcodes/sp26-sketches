PGraphics pg;
PFont font;

void setup () {
  font = createFont ("Roboto-Bold.ttf", 400); 
  size (1000, 1000); 
  pg = createGraphics (800, 800);
  pixelDensity(1); 
  frameRate(30);
}

void draw() {
  background (0);

 
  pg.beginDraw(); 
  pg.background(0);
  
  pg.fill(255);
  pg.textFont(font); 
  pg.textSize(800);
  pg.pushMatrix();
  pg.translate(width/2, height/2); 
  pg.textAlign(CENTER, CENTER);
  pg.text("0", 0, 0); 
  pg.popMatrix();
  pg.endDraw(); 
  
  image(pg, 0, 0); 

 
  int tilesX = 100; 
  int tilesY = 100;
  int tileW = width/tilesX;
  int tileH = height/tilesY;

  for (int y = 0; y < tilesY; y++) {
    for (int x = 0; x < tilesX; x++) {

      int wave = int(sin(frameCount * 0.05 + ( x/3 + y/3) * 0.07) * 20 
      * sin(frameCount * 0.1 + ( x/3 - y/3) * 0.07));

   
      int sx = x / tileW - wave;
      int sy = y * tileH;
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
