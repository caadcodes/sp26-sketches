import geomerative.*;
RPoint[] points;
PVector[] targets;
float[] seeds; //makes dots move differently

void setup() {
  size(700, 700);
  colorMode(HSB, 360, 100, 100);
  RG.init(this);
  RShape grp = RG.getText("A", "flowerthin.ttf", 250, CENTER);
  grp.centerIn(g);
  RPoint[] tmp = grp.getPoints();
  points  = new RPoint[tmp.length];
  targets = new PVector[tmp.length];
  seeds   = new float[tmp.length];
  for (int i = 0; i < tmp.length; i++) {
    points[i]  = new RPoint(tmp[i].x, tmp[i].y);
    targets[i] = new PVector(tmp[i].x, tmp[i].y);
    seeds[i]   = random(1000);
  }
}

void draw() {
  fill(0, 40);
  rect(0, 0, width, height);
  translate(width/2, height/2);
  float mx = mouseX - width/2;
  float my = mouseY - height/2;
  float t  = frameCount * 0.01; //makes wobbling smmother

  for (int i = 0; i < points.length; i++) {
    float d = dist(mx, my, points[i].x, points[i].y);
    float proximity = map(min(d, 150), 0, 150, 1, 0);

    float nx = (noise(seeds[i],       t) - 0.5) * 12; //perlin noise to add this shiver effect
    float ny = (noise(seeds[i] + 100, t) - 0.5) * 12;

  if (d < 100) {
      float angle = atan2(points[i].y - my, points[i].x - mx); //atan finds angle from mouse to point
      float push  = map(d, 0, 100, 14, 0);
      points[i].x += cos(angle) * push;
      points[i].y += sin(angle) * push;
    }
    
    points[i].x = lerp(points[i].x, targets[i].x + nx, 0.1); //to snap back 
    points[i].y = lerp(points[i].y, targets[i].y + ny, 0.1);


    float hue = 340 + proximity * 40; //where point is where point should be giving elastic effect
    stroke(hue, 80, 100, 150);
    strokeWeight(1.5 + proximity * 4);
    line(points[i].x, points[i].y, targets[i].x, targets[i].y);

 
    float pulse = 2 + noise(seeds[i] + 200, t) * (2 + proximity * 6); //dot size
    fill(hue, 60, 100);
    noStroke();
    ellipse(points[i].x, points[i].y, pulse, pulse);
  }
}
