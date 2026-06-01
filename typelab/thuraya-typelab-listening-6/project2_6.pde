import processing.sound.*;
import geomerative.*;

AudioIn mic;
Amplitude amp; //measures vol level
float smoothVol, peakVol, t; //stores highest and smoothest vol
RPoint[][] pts;
float[][] seeds; //to help the wiggle effect

void setup() {
  size(800, 800);
  mic = new AudioIn(this, 0); //auto connects to mic on comp
  mic.start();
  amp = new Amplitude(this); // analyze amp of vol coming
  amp.input(mic);
  RG.init(this);
  RG.setPolygonizerLength(15);
  pts = RG.getText("6", "KalashRegular.ttf", 400, CENTER).getPointsInPaths();
  seeds = new float[pts.length][];
  for (int i = 0; i < pts.length; i++) {
    seeds[i] = new float[pts[i].length];
    for (int j = 0; j < pts[i].length; j++)
      seeds[i][j] = random(1000);
  }
}

void draw() {
  fill(0, int(map(smoothVol, 0, 0.3, 60, 10))); //to create shadow when music starts
  noStroke();
  rect(0, 0, width, height);
  translate(width/2, height/2 + 100);

 smoothVol = lerp(smoothVol, amp.analyze(), 0.3); //smoothens movement
  peakVol   = max(peakVol * 0.9, smoothVol);
  t+= 0.15 + smoothVol * 2;

  float e = map(smoothVol, 0, 0.15, 0, 1);
  float p = map(peakVol,   0, 0.15, 0, 9);

  for (int i = 0; i < pts.length; i++) {
    for (int j = 0; j < pts[i].length; j++) {
      float x  = pts[i][j].x;
      float y  = pts[i][j].y;
      float sd = seeds[i][j];

      float wave = sin(frameCount * 0.2 + j) * e * 80; //using sin to make movement
         //nx for perlin noise to make point fly random
      float nx   = (noise(sd,       t * 0.5) - 0.5) * e * 350 + cos(t + sd) * p * 120 + sin(sd) * p * 500;
         //ny for vertical position
      float ny   = (noise(sd + 100, t * 0.5) - 0.5) * e * 350 + sin(t + sd) * p * 120 + cos(sd) * p * 500;
      float s    = 8 + e * 80 + p * 60 + noise(sd + 200, t * 0.3) * e * 50; //calc each dot size grows bigger with vol

      if (e > 0.7 && random(1) < e * 0.4) continue;

      fill(map(e, 0, 1, 180, 255), 200 + e * 55); //making the whitr color more vib when sound
      rect(x + wave + nx, y + wave + ny, s, s); //square shaped
    }
  }
}
