import geomerative.*;
import processing.sound.*;
 
AudioIn mic;
FFT fft;
RShape letterShape; 
RPoint[] points; 

int bros = 128;  
float[] spectrum = new float[bros];
RPoint[] origin;
float size = 4; 
float move = 3; 

void setup() {
  size(800, 600);
  
  
  RG.init(this); 
  mic = new AudioIn(this, 0);
  mic.start();
  
  fft = new FFT(this, bros); 
  fft.input(mic); 
  RG.setPolygonizerLength(1); 
  letterShape = RG.getText("U", "Arial Black.ttf", 400, CENTER);
  points = letterShape.getPoints(); 
  
  origin = new RPoint[points.length];
  for (int i=0; i<points.length; i++) {
    origin[i] = new RPoint (points[i].x, points[i].y);
  }
}

void draw() {
  background(0, 50);
  fft.analyze(spectrum); 
  noFill();
  stroke(255);
  strokeWeight(1);
  
  float bass = spectrum[1] * 7500;     
  float mids = spectrum[30] * 7500;
  float treb = spectrum[50] * 90000;
  
  move = map(mouseX, 0, width, 0, 0.03); 
  
  translate(width/2, height/2+150);
  for (int i = 0; i < points.length; i++) {
    points[i].x = origin[i].x;
    points[i].y = origin[i].y;
    
    points[i].x += sin (i*0.3+frameCount*0.05) *bass*move;
    points[i].y += cos (i*0.3+frameCount*0.05) *mids*move;
    points[i].x += random (-treb, treb) *move*0.5;
    points[i].y += random (treb, -treb) *move*0.5;
  }
  translate(0, 0);

  beginShape();
  for (int i = 0; i < points.length; i++) {
    vertex(points[i].x, points[i].y); 
  }
  endShape(CLOSE);
}
