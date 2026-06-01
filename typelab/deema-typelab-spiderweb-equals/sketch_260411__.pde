import geomerative.*;
//RShape letter;
RPoint[] points; 

void setup() {
  size(1000, 1000,P3D);
  frameRate(26);
  RG.init(this);
  RG.setPolygonizer(RG.UNIFORMLENGTH);
  RG.setPolygonizerLength(2);
  points = RG.getText("=", "Arial Black.ttf", 600, CENTER).getPoints();
}

void draw() {
  background(0);
  translate(width/2, height/2 + 300);
  
  stroke(255);
  rotateY(frameCount * 0.01);
  
  strokeWeight(random(0,5));
  //fill(0);

   for (int i = 0; i < points.length; i++) {
    
    // pick a random other point
    int randIndex = int(random(points.length));
    
    float x1 = points[i].x - 100;
    float y1 = points[i].y - 100;
    
    float x2 = points[randIndex].x - 100;
    float y2 = points[randIndex].y - 100;
    
    //float x = points[i].x;
    //float y = points[i].y;

    //limit connection distance (keeps "4" readable)
    float d = dist(x1, y1, x2, y2);
    float z = sin(frameCount * 0.05 + i * 0.1) * 100;

    //if (d < 80) {
    //  line(x1, y1, x2, y2);
    PVector dir = new PVector(randIndex*x1, y1, z);
    if (random(1) < 0.7) {
   //if (d < 20) { 
    line(x1, y1, dir.x, dir.y);
  } 
  else {
  //line(x1, y1, x2, y2);
line(x1, y1, z, x2, y2, z);
 
}
}
    }
