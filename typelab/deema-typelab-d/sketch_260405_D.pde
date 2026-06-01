PGraphics pg; // offscreen buffer
PFont font;

float rows = 150; //details of the tiny letters
float cols = 150;

void setup() {
  size(800, 800);
  frameRate(30);

  font = createFont("PPLettraMono-MediumItalic.otf", 100);

  // create offscreen graphics
  pg = createGraphics(width, height);

  // draw big "D" 
    pg.beginDraw();
    
    pg.background(0);
    pg.fill(255);
    pg.textFont(font);
    pg.textSize(400);
    pg.translate(200, 200);
    // draw text centered at origin
    pg.textAlign(CENTER, CENTER);
    pg.text("D", 0, 0);
    
    pg.endDraw();

}

void draw() {
  background(0);

  textFont(font);
  textSize(10);
  //textAlign(200, 200);
  noStroke();

  //create a grid of tiles for pixelation
  float tilesW = width / rows; //size of each tile
  float tilesH = height / cols;

  for (int x = 0; x < rows; x++) {
    for (int y = 0; y < cols; y++) {

      int px = int(x * tilesW);
      int py = int(y * tilesH);

      // 🎯 check if pixel is inside the big "D"
      color c = pg.get(px, py);
      float b = brightness(c);

      if (b > 1) { // only draw inside the letter

    push();

        //translate(x * tilesW + tilesW/2, y * tilesH + tilesH/2);
    translate(x * tilesW, y * tilesH);
        //float angle = radians(frameCount * 2 + (x + y) * 50);
        //rotate(angle);

    float angle = sin(frameCount * 0.08 + (x + y) * 0.2) * PI;
    rotate(angle);

    fill(255,90);
    text("D", 0, 0);

    pop();
    
    }
}
}
}
