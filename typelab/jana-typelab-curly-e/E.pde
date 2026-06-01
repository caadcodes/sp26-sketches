color myColor;
float morph = 0; // 0 = distorted, 1 = normal. controls state of letter

import geomerative.*; //load library

RFont font;
RPoint[] points; // array to store the xy coordinates of the font outline so I CAN MOVE MY LETTER

void setup() {
  size(1000, 1000);
  RG.init(this); // start geom library

  // load font and convert letter "E" into group of points
  font = new RFont("Karowi-KVoVZ.ttf", 1000, CENTER);
  RGroup grp = font.toGroup("E"); //e --> shape group
  grp = grp.toPolygonGroup(); // straight line polygons
  points = grp.getPoints();   // extract all points into array
  
  colorMode(HSB, 360, 255, 255);
  myColor = color(random(360), 200, 255);  //create a color and store it in myColor

  smooth(); // make edges and points cleaner
}

void draw() {
  // fade effect
  fill(0, 40); // 40 is the alpha (transparency). don't fully erase previous frame
  noStroke();
  rect(0, 0, width, height);

  translate(width/2, height/2 + 270); //recenter font
  
  
  float target = mousePressed ? 1 : 0; // if mous pressed, target becomes 1 (normal), 0 if released
  morph = lerp(morph, target, 0.08); //calculate point between morph and target to smoothly move towards target with speed of 0.08

  // loop
  for (int i = 0; i < points.length; i++) { //go through all points making up E and 
    float x = points[i].x; //get original x position of each point
    float y = points[i].y; //get original y position of each point

    float t = frameCount * 0.03; //framecount becomes smooth time value

  // distortion
    float angle = atan2(y, x) + sin(t + i * 0.01) * 0.5; // atan2() gets the angle of the point relative to the center (0,0) and sin adds wave movement so each point rotates over time
    float radius = dist(0, 0, x, y); //calculate distance from center

    // convert (angle/radius) back to (x/y)
    float distortedX = cos(angle) * radius;
    float distortedY = sin(angle) * radius;
    
    // morphing
    float newX = lerp(distortedX, x, morph); //blend between distorted position and original position
    float newY = lerp(distortedY, y, morph);

    // nested loops for "blur"
    for (int k = 0; k < (int)lerp(3, 1, morph); k++){ //when distorted draw 3 layers. when normal, draw 1
      float offset = k * 15; //shift each layer slightly

      float hue = map(sin(frameCount * 0.02 + i * 0.01), -1, 1, 180, 300);   // map takes the sin wave output (-1 to 1) and converts it to a hue range that changes smoothly over time
      stroke(color(hue, 200, 255));
      
      // glow effect
      point(newX + offset, newY + offset);
    }
  }
}
