ArrayList<PVector> pts = new ArrayList<PVector>();

float cx, cy;
float armLength = 260;
float thickness = 140;
float spacing = 8;
float baseSize = 20;

float growStart = 40;
float growStep = 30;
int cycleFrames = 120;

color c1 = color(72, 72, 240);
color c2 = color(130, 210, 65);

void setup() {
  size(1000, 1000);
  smooth(8);

  cx = width / 2;
  cy = height / 2;

  float h = thickness / 2;
  float ext = armLength + h;

  PVector[] corners = {
    new PVector(cx-h, cy-ext), new PVector(cx+h, cy-ext),
    new PVector(cx+h, cy-h),   new PVector(cx+ext, cy-h),
    new PVector(cx+ext, cy+h), new PVector(cx+h, cy+h),
    new PVector(cx+h, cy+ext), new PVector(cx-h, cy+ext),
    new PVector(cx-h, cy+h),   new PVector(cx-ext, cy+h),
    new PVector(cx-ext, cy-h), new PVector(cx-h, cy-h)
  };

  for (int i = 0; i < corners.length; i++) {
    PVector a = corners[i];
    PVector b = corners[(i + 1) % corners.length];
    int steps = max(1, round(dist(a.x, a.y, b.x, b.y) / spacing));

    for (int j = 0; j < steps; j++) {
      pts.add(PVector.lerp(a, b, j / float(steps)));
    }
  }

  int offset = pts.size() / 2 + 11;
  ArrayList<PVector> r = new ArrayList<PVector>();

  for (int i = 0; i < pts.size(); i++) {
    r.add(pts.get((i + offset) % pts.size()).copy());
  }

  pts = r;

  for (int i = 0; i < 8; i++) {
    pts.add(pts.get(i).copy());
  }
}

void draw() {
  background(0);
  stroke(255);

  int ci = frameCount / cycleFrames;

  float t = (frameCount % cycleFrames) / float(cycleFrames);
  float pulse = sin(t * PI);

  float s = baseSize + pulse * (growStart + ci * growStep);

  for (int i = 0; i < pts.size(); i++) {
    fill(i % 2 == 0 ? c1 : c2);
    PVector p = pts.get(i);
    ellipse(p.x, p.y, s, s);
  }
}
