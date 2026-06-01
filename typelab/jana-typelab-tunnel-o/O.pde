import geomerative.*;

RFont font;
RPoint[] points;

float zMove = 0; //how far tun moves forward
float speed = 2; //how fast tun movees

void setup() {
  size(1000, 1000, P3D);
  RG.init(this);

  font = new RFont("Tecodeko-7OlOw.ttf", 400, CENTER);

  // get points of o
  RGroup grp = font.toGroup("O").toPolygonGroup();
  points = grp.getPoints();

  // center shape
  float cx = 0, cy = 0;
  for (int i = 0; i < points.length; i++) {
    cx += points[i].x;
    cy += points[i].y;
  }
  cx /= points.length;
  cy /= points.length;

  for (int i = 0; i < points.length; i++) {
    points[i].x -= cx;
    points[i].y -= cy;
  }
}

void draw() {
  background(0);

  translate(width/2, height/2, -500);

  // smooth speed change
  float target = mousePressed ? 20 : 2; //If the mouse is pressed, use 20. Otherwise, use 2
  speed = lerp(speed, target, 0.1);
  zMove += speed; //move forward w every frame

  // draw repeated o's in tun
  for (int z = 0; z < 20; z++) { //draw 20

    float zPos = (z * 120 + zMove) % 2000; //%loops depth values so tunnel shape remains continuous

    pushMatrix();
    translate(0, 0, zPos);

    stroke(255, map(zPos, 0, 2000, 255, 30));

    for (int i = 0; i < points.length; i++) {
      point(points[i].x, points[i].y);
    }

    popMatrix();
  }
}
