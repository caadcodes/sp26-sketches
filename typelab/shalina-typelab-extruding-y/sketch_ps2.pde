import geomerative.*;
RShape letterShape;
RPoint[] points;
//RPoint[] originalPoints;
//--------------------------------------------------------------------------variables
  //float spreadAmount = 0;
  float currentDepth = 10;
  float targetDepth = 100;
  float currentSize = 10;
  float targetSize = 20;
  float waveAmount = 0;
  color colorB = #5438DC;
  color colorO = #F24C00;
  color currentFill = colorB;
  color currentStroke = colorO;

void setup() {
  size(800, 800, P3D);
  
  RG.init(this);
  RG.setPolygonizerLength(10);
  
  letterShape = RG.getText("y", "Miguel De Northern.ttf", 600, CENTER);
  points = letterShape.getPoints();
  //originalPoints = new RPoint[points.length];
  //for (int i = 0; i < points.length; i++) {                         
  //  originalPoints[i] = new RPoint(points[i].x, points[i].y);
  //}
}

void draw() {
  background(0);
  lights();
 
//---------------------------------------------------pressing mouse 
  if (mousePressed) {
    targetDepth = 500;
  targetSize = 20;
   waveAmount = lerp(waveAmount, 20, 0.05); //wave faster
   currentFill = colorO;   
    currentStroke = colorB; 
  } else {
    targetDepth = 20;
   targetSize = 20;
    waveAmount = lerp(waveAmount, 0, 0.05);
  currentFill = colorB;   
    currentStroke = colorO; 
  }
  
  currentDepth = lerp(currentDepth, targetDepth, 0.05);
  currentSize = lerp(currentSize, targetSize, 0.05);
  
  translate(width/2, height/2 + 160);
  rotateY(frameCount * 0.01);
  rotateX(sin(frameCount * 0.005) * 0.3);
  

  
  for (int i = 0; i < points.length; i += 2) {
    pushMatrix();
    
  float wave = sin(frameCount * 0.04 + i * 1.5) * waveAmount;  //wanted to make the wave more out of sync for each box
translate(points[i].x, points[i].y, wave);

   fill(currentFill);    
    stroke(currentStroke); 
     box(currentSize, currentSize, currentDepth);
    popMatrix();
  }
}
