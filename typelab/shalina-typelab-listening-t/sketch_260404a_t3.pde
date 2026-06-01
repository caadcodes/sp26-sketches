import geomerative.*;
import processing.sound.*; 

AudioIn mic; 
Amplitude amp; 

float vol; 
RShape letterShape;
float dance = 2;

void setup() {
  size(900, 900, P3D);
  mic = new AudioIn(this, 0);
  mic.start();
  amp = new Amplitude(this);
  amp.input(mic);
  RG.init(this);
  
  RG.setPolygonizerLength(40); //gave this higher num so tis not alot of points
  letterShape = RG.getText("t", "DEMO-JAF-LaptureCondensed-Extrabold.ttf", 800, CENTER);
  sphereDetail(6);
}

void draw() {
  background(0);
  vol = amp.analyze();
  lights();
  translate(width/2, height/2 + 250);

  RPoint[] points = letterShape.getPoints();

  //--------------------------------------------------------------------map volume
  float sphereSize = map(vol, 0, 0.5, 5, 30);
  float reactDance = map(vol, 0, 0.5, dance, dance * 6); //wobbling

  noFill();
 for (int i = 0; i < points.length; i++) { 
    pushMatrix();
    translate(points[i].x, points[i].y, 0);
    float t = frameCount * 0.05 + i * 0.1; //diff time per point so all spheres dance differently
    scale(noise(t, i * 0.1) * reactDance, noise(t + 5, i * 0.1) * reactDance, noise(t + 8, i * 0.1) * reactDance);
    stroke(0, 0, 255);
    strokeWeight(0.5);
    sphere(sphereSize);
    popMatrix();
  }
}
