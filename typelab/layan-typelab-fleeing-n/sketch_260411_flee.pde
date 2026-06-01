import geomerative.*;
RShape a;
RPoint[][] allPoints;
float[] cx, cy, hx, hy;

void setup() {
  size(1000, 1000);
  RG.init(this);
  a = RG.getText("N", "Arial Black.ttf", 750, CENTER);
  RG.setPolygonizer(RG.UNIFORMLENGTH);
  RG.setPolygonizerLength(15);
  allPoints = a.getPointsInPaths();

  int total = 0;
  for (int i = 0; i < allPoints.length; i++)
    total += allPoints[i].length;

  cx = new float[total]; cy = new float[total]; //where it flees
  hx = new float[total]; hy = new float[total]; // home

  int idx = 0;
  for (int i = 0; i < allPoints.length; i++) {
    for (int j = 0; j < allPoints[i].length; j++) {
      hx[idx] = allPoints[i][j].x + width/2 - 60;
      hy[idx] = allPoints[i][j].y + height/2 + 255;
      cx[idx] = hx[idx];
      cy[idx] = hy[idx];
      idx++;
    }
  }
}

void draw() {
  background(0);
  for (int i = 0; i < cx.length; i++) {
    float dx = cx[i] - mouseX;
    float dy = cy[i] - mouseY;
    float dist = sqrt(dx*dx + dy*dy);
     
     if (dist < 150) {
      float force = (150 - dist) * 0.4;
      cx[i] += cos(atan2(dy, dx)) * force; //cos and sin make it surround mouse
      cy[i] += sin(atan2(dy, dx)) * force;
    } else {
      cx[i] += (hx[i] - cx[i]) * 0.05;
      cy[i] += (hy[i] - cy[i]) * 0.05;
    }
   
   // how far from home (0 = at home, 1 = far away)
    float displace = dist(cx[i], cy[i], hx[i], hy[i]);
    float t = constrain(displace / 100.0, 0, 1);
    
    int c1 = color(255, 120, 255);
    int c2 = color(200, 255, 100);
    
    strokeWeight(3);
    stroke(lerpColor(c2, c1, t)); 
    //fill(255);
    noFill();
    circle(cx[i], cy[i], 5 + 30 *t);
  }
}
