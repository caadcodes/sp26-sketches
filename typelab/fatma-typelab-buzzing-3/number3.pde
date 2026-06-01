PGraphics pg;
ArrayList<DotTriple> dots = new ArrayList<DotTriple>();
float loopFrames = 360;
color cC, cTR, cBL;

void setup() {
  size(1000, 1000);
  pixelDensity(1);
  smooth(8);
  cC = #FF8B8D;
  cTR = #FFB640;
  cBL = #5A61FF;
  pg = createGraphics(width, height);
  pg.beginDraw();
  pg.background(255);
  pg.fill(0);
  pg.noStroke();
  pg.textFont(createFont("SoftcoreTRIAL-Medium", 800));
  pg.textAlign(CENTER, CENTER);
  pg.pushMatrix();
  pg.translate(pg.width/2, pg.height/2);
  pg.text("3", 0, 0);
  pg.popMatrix();
  pg.endDraw();
  pg.loadPixels();
  for (int y = 0; y < pg.height; y += 11)
    for (int x = 0; x < pg.width; x += 11) {
      int loc = x + y * pg.width;
      if (loc < pg.pixels.length && brightness(pg.pixels[loc]) < 200)
        dots.add(new DotTriple(x + random(-2.2, 2.2), y + random(-2.2, 2.2)));
    }
}

void draw() {
  background(0);
  float t = (frameCount % int(loopFrames)) / loopFrames;
  float sep, exp;
  if      (t < 0.22) {
    sep = 0; // how much the three dot layers separate
    exp = 0; // how much the dots expand from the center
  } else if (t < 0.50)
  {
    sep = ease(map(t, 0.22, 0.50, 0, 1));
    exp = 0;
  } else if (t < 0.80) {
    sep = 1;
    exp = ease(map(t, 0.50, 0.80, 0, 1));
  } else {
    sep = ease(map(t, 0.80, 1, 1, 0));
    exp = ease(map(t, 0.80, 1, 1, 0));
  }
  for (DotTriple d : dots) {
    d.update(sep, exp);
    d.display();
  }
}

float ease(float t) {
  return t * t * (3 - 2 * t);
}

class DotTriple {
  PVector hC, hTR, hBL, pC, pTR, pBL, sTR, sBL, sC;
  float no, rx, ry;

  DotTriple(float x, float y) {
    // home positions
    hC = new PVector(x, y); 
    hTR = hC.copy();
    hBL = hC.copy();
    
    pC = hC.copy();
    pTR = hC.copy();
    pBL = hC.copy();
    
    // region
    rx = map(x, 0, width, -1, 1);
    ry = map(y, 0, height, -1, 1);
    
    // separation
    sTR = new PVector(38 + random(-10, 10), -38 + random(-10, 10));
    sBL = new PVector(-38 + random(-10, 10), 38 + random(-10, 10));
    sC  = new PVector(random(-10, 10), random(-10, 10));
    no = random(1000); // noise
  }

  void update(float sep, float exp) {
    float t = frameCount * 0.1;
    float bm = 0.28 + 0.72 * max(sep, exp); // base motion
    float w1 = sin(t + no), w2 = cos(t * 1.2 + no), w3 = sin(t * 1.5 + no * 0.7);

    PVector fc = PVector.sub(hC, new PVector(width/2, height/2));
    if (fc.mag() > 0) fc.normalize();

    PVector[] extras = {
      new PVector( w1*16 + rx*10, -w2*14 + ry*5),
      new PVector(-w2*16 + rx*6, w3*14 - ry*10),
      new PVector(cos(t*1.4+no)*16 + rx*8, sin(t*1.1+no)*14 - ry*8)
    };
    PVector[] seps = { sTR, sBL, sC };
    PVector[] homes = { hTR, hBL, hC };
    PVector[] pos = { pTR, pBL, pC };

    for (int i = 0; i < 3; i++) {
      extras[i].add(PVector.mult(fc, 16 * exp));
      PVector target = PVector.add(homes[i], PVector.mult(seps[i], sep));
      target.add(PVector.mult(extras[i], bm));
      pos[i].set(target);
    }
  }

  void display() {
    stroke(0);
    strokeWeight(1);
    color[] cols = { cBL, cTR, cC };
    PVector[] pos = { pBL, pTR, pC };
    for (int i = 0; i < 3; i++) {
      fill(cols[i]);
      ellipse(pos[i].x, pos[i].y, 11, 11);
    }
  }
}
