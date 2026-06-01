import geomerative.*;
RPoint[] points; //the actual positions of each crescent
PVector[] homes; //the original letter positions
float[] spinAngles; //how much it will rotate
float[] spinSpeeds;
float[] orbitAngles;
float[] orbitRadii;

void setup() {
  size(700, 700);
  colorMode(HSB, 360, 100, 100);
  RG.init(this);
  RShape grp = RG.getText("x", "ABCMaxiRoundMonoVariable-Trial.ttf", 350, CENTER);
  points = grp.getPoints(); //turning outline to arrays
  homes = new PVector[points.length];
  spinAngles = new float[points.length];
  spinSpeeds = new float[points.length];
  orbitAngles = new float[points.length];
  orbitRadii = new float[points.length];

  for (int i = 0; i < points.length; i++) {
    homes[i] = new PVector(points[i].x, points[i].y);
    spinAngles[i] = random(radians(360));
    spinSpeeds[i] = random(0.008, 0.025);
    orbitAngles[i] = random(radians(360));
    orbitRadii[i] = 0;
  }
}

void draw() {
  fill(0, 40);
  rect(0, 0, width, height);
  translate(width / 2, height / 2 + 100);
  float mx = mouseX - width / 2;
  float my = mouseY - (height / 2 + 100);

  for (int i = 0; i < points.length; i++) {
    float d = dist(mx, my, points[i].x, points[i].y);

    if (mousePressed && d < 220) {
      float targetRadius = map(d, 0, 220, 8, 60); //how far particles are orbiting
      orbitRadii[i] = lerp(orbitRadii[i], targetRadius, 0.05);
 float orbitSpeed = map(d, 0, 220, 0.12, 0.03); //this makes particles closer to mouse move faster
      orbitAngles[i] += orbitSpeed;

      // in order to positiono orbit around mouse
      float tx = mx + cos(orbitAngles[i]) * orbitRadii[i];
      float ty = my + sin(orbitAngles[i]) * orbitRadii[i];
      points[i].x = lerp(points[i].x, tx, 0.08); //lerp makes movement smoother
      points[i].y = lerp(points[i].y, ty, 0.08);

      spinAngles[i] += 0.2;
    } else {
      points[i].x = lerp(points[i].x, homes[i].x, 0.1);
      points[i].y = lerp(points[i].y, homes[i].y, 0.1);
    }

    float distFromHome = dist(points[i].x, points[i].y, homes[i].x, homes[i].y);
    float hue = map(distFromHome, 0, 150, 80, 165);
    float sz = map(distFromHome, 0, 150, 5, 13);

    spinAngles[i] += spinSpeeds[i] + distFromHome * 0.0015;

    fill(hue, 80, 100);
    noStroke();
    drawCrescent(points[i].x, points[i].y, sz, spinAngles[i]);
  }
}

void drawCrescent(float x, float y, float r, float angle) {
  pushMatrix();
  translate(x, y);
  rotate(angle);
  beginShape();
  for (float a = 0; a < radians(360); a += 0.15) {
    vertex(cos(a) * r, sin(a) * r);
  }
  endShape(CLOSE);
  float offset = r * 0.45;
  float innerR = r * 0.78;
  fill(0, 0, 0, 255);
  beginShape();
  for (float a = 0; a < radians(360); a += 0.15) {
    vertex(offset + cos(a) * innerR, sin(a) * innerR);
  }
  endShape(CLOSE);
  popMatrix();
}
