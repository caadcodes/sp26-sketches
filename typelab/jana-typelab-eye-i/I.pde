import geomerative.*;

RFont font;
RPoint[] points;

float morph = 0; //0 - eye shape closed. 1 - normal open

void setup() {
  size(1000, 1000);
  RG.init(this); 

  font = new RFont("CreatesDistanceDemoRegular-yYlw2.ttf", 600, CENTER);
  RGroup grp = font.toGroup("I");
  grp = grp.toPolygonGroup(); 
  points = grp.getPoints();

  float minX = 99999, maxX = -99999;
  float minY = 99999, maxY = -99999; //manual making of centre. store extreme edges of the letter so I can calculate its center and align it properly cuz GEOM DOESNT DO IT

  for (int j = 0; j < points.length; j++) {
    minX = min(minX, points[j].x);
    maxX = max(maxX, points[j].x);
    minY = min(minY, points[j].y);
    maxY = max(maxY, points[j].y); //to find "bounding box" of letter
  }

  float cx = (minX + maxX) / 2;
  float cy = (minY + maxY) / 2; //calculate centre of letter

  for (int j = 0; j < points.length; j++) {
    points[j].x -= cx;
    points[j].y -= cy; //shift all points so letter is centred at (0,0)
  }

  smooth();
}

void draw() {
  background(0);

  translate(width/2, height/2); //origin is centre

  float target = mousePressed ? 1 : 0;
  morph = lerp(morph, target, 0.08); //smooth transition

  float separation = lerp(5, 250, morph); //when morph 0, close eye. when 1, open eye

  // top "eyelid"
  pushMatrix();
  translate(0, -separation); //move upward
  rotate(HALF_PI); //rotate 90 deg so horizontal
  drawI(); 
  popMatrix(); 

//EYES
  // bottom "eyelid"
  pushMatrix();
  translate(0, separation);
  scale(1, -1);   // mirror on x axis
  rotate(HALF_PI);
  drawI();
  popMatrix();
  
  // PUPIL
  float pupilAlpha = map(morph, 0, 1, 180, 0); //when closed - visible. when open - fades out
  
  float pulse = 6 + sin(frameCount * 0.02) * 40; //pupil grows, shrinks
  
  //DRAW CIRCLE
  noStroke();
  fill(255, pupilAlpha);
  ellipse(0, 0, pulse, pulse);
}

void drawI() {
  for (int i = 0; i < points.length; i++) {
    float x = points[i].x;
    float y = points[i].y;

    float d = abs(y); //how far point is from center vertically. ABS MAKES SURE ITS ALWAYS POSITIVE!

    float stretch = map(d, 0, 200, 2.0, 0.5); //points near center stretch a lot (2.0). points far away stretch less (0.5)

    // PULSATINGG 
    stretch *= (1 + sin(frameCount * 0.05) * 0.15);

    // DISTORTION TO MAKE I EYE
    float distortedX = x * stretch;
    float distortedY = y;

    // come bak=ck
    float newX = lerp(distortedX, x, morph);
    float newY = lerp(distortedY, y, morph);

    stroke(255);
    point(newX, newY);
  }
}
