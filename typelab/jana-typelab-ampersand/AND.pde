import geomerative.*;

// font + shape for &
RFont font;
RShape shape;

// letters used for grid
char[] chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".toCharArray();

// store all raindrops here
ArrayList<Raindrop> rain = new ArrayList<Raindrop>();

// track how high sea is + how big & is
float seaLevel = 0; 
float ampersandScale = 1.0;

void setup() {
  size(1000, 1000);
  RG.init(this); // start geomerative

  // get & as a shape
  font = new RFont("HelloChristmas-1Ge70.ttf", 600, CENTER);
  shape = font.toShape("&");

  textAlign(CENTER, CENTER);
  
  // create raindrops (falling letts)
  for (int i = 0; i < 200; i++) {
    rain.add(new Raindrop());
  }
}

void draw() {
  background(5, 10, 20); // dark bg

  // pause everything when clicking
  if (!mousePressed) {
    
    // raise sea + scale &
    if (seaLevel < height) {
      seaLevel += 3.5; //sea rises
      ampersandScale = map(seaLevel, 0, height, 0.7, 2.5); 
    }

    // update rain movement
    for (Raindrop d : rain) {
      d.fall();
    }
  }

  // draw rain first (so it's behind)
  for (Raindrop d : rain) {
    d.display();
  }

  // grid spacing (controls density)
  int spacing = 15;

  for (int x = 0; x < width; x += spacing) {
    for (int y = 0; y < height; y += spacing) {
      
      // convert screen coords → shape coords (because & is scaling)
      float shapeX = (x - width/2) / ampersandScale;
      float shapeY = (y - (height/2 + 350)) / ampersandScale;
      
      // check if inside &
      boolean insideAmpersand = shape.contains(shapeX, shapeY); //is this point inside &? if yes, draw here SO IT BECOMES A MASK!
      
      // check if inside sea
      boolean insideSea = y > (height - seaLevel);

      // random letter each frame (flicker)
      char c = chars[(int)random(chars.length)];

      if (insideAmpersand) {
        // highlight the &
        textSize(18);
        fill(173, 216, 230);
        text(c, x, y);
      } 
      else if (insideSea) {
        // subtle wave movement
        float ripple = 0;
        if (!mousePressed) {
          ripple = sin(frameCount * 0.05 + x * 0.1) * 4;
        }
        
        textSize(10);
        fill(40, 90, 255, 180);
        text(c, x, y + ripple);
      }
    }
  }
}

// raindrop system
class Raindrop {
  float x, y, speed;
  char c;

  Raindrop() {
    init();
  }

  // reset drop
  void init() {
    x = random(width);
    y = random(-height, 0); 
    speed = random(7, 15);
    c = chars[(int)random(chars.length)];
  }

  void fall() {
    y += speed;
    // reset when it hits sea
    if (y > height - seaLevel) {
      init();
    }
  }

  void display() {
    fill(180, 210, 255, 150); 
    textSize(14);
    text(c, x, y);
  }
}

// press R to reset
void keyPressed() {
  if (key == 'r' || key == 'R') {
    seaLevel = 0;
  }
}
