PGraphics maskPG;
char letter = 'H';
float fontSize = 900;
float[][] energy = new float[1000][1000];
float hoverRadius = 800, fadeSpeed = 0.96, waveAmount = 35;
color bgCol = color(0), backCol = color(255);
color cA = color(255, 230, 0), cB = color(255, 80, 0);

void setup() {
  size(1000, 1000);
  pixelDensity(1);
  smooth(4);
  maskPG = createGraphics(width, height);
  maskPG.beginDraw();
  maskPG.background(0);
  maskPG.fill(255);
  maskPG.noStroke();
  maskPG.textFont(createFont("MichauxTest-Regular.otf", fontSize));
  maskPG.textSize(fontSize);
  maskPG.textAlign(CENTER, BASELINE);
  maskPG.text(letter, width/2, height/2 + fontSize * 0.32);
  maskPG.endDraw();
  maskPG.loadPixels();
}

void draw() {
  boolean mc = mouseX >= 0 && mouseX < width && mouseY >= 0 && mouseY < height;

  for (int x = 0; x < width; x++)
    for (int y = 0; y < height; y++)
      energy[x][y] *= fadeSpeed;

  if (mc && inLetter(mouseX, mouseY)) {
    for (int x = max(0, mouseX - (int)hoverRadius); x <= min(width-1, mouseX + (int)hoverRadius); x++)
      for (int y = max(0, mouseY - (int)hoverRadius); y <= min(height-1, mouseY + (int)hoverRadius); y++)
        if (inLetter(x, y)) {
          float d = dist(x, y, mouseX, mouseY);
          if (d < hoverRadius) energy[x][y] = max(energy[x][y], pow(map(d, 0, hoverRadius, 1, 0), 2));
        }
  }

  loadPixels();
  float t = frameCount * 0.06;
  for (int y = 0; y < height; y++) {
    for (int x = 0; x < width; x++) {
      pixels[x + y*width] = inLetter(x, y) ? backCol : bgCol;
      if (!inLetter(x, y)) continue;
      float e = energy[x][y];
      float dx = (sin(y*0.045 + t*1.8) + 0.6*sin(y*0.09 - t*2.3) + 0.35*sin((x+y)*0.03 + t*1.2)) * waveAmount * e;
      float dy = (sin(x*0.035 - t*1.5) + 0.4*sin((x-y)*0.025 + t*2.0)) * (waveAmount*0.35) * e;
      if (mc) {
        float d = dist(x, y, mouseX, mouseY);
        if (d < hoverRadius*1.4) {
          float push = pow(map(d, 0, hoverRadius*1.4, 1, 0), 1.8);
          float angle = atan2(y - mouseY, x - mouseX);
          dx += cos(angle) * 25.0 * push * e;
          dy += sin(angle) * 25.0 * push * e;
        }
      }
      if (e <= 0.01) continue;
      int tx = constrain(round(x + dx), 0, width-1);
      int ty = constrain(round(y + dy), 0, height-1);
      for (int ox = -2; ox <= 2; ox++) for (int oy = -2; oy <= 2; oy++) {
        int px = tx+ox, py = ty+oy;
        if (px < 0 || px >= width || py < 0 || py >= height) continue;
        float strength = map(dist(0, 0, ox, oy), 0, 3, 1, 0);
        if (random(1) < strength * e) {
          float n = constrain(map(px + py*0.5, 0, width + height*0.5, 0, 1) + 0.2*sin(frameCount*0.05 + px*0.01), 0, 1);
          pixels[px + py*width] = lerpColor(cA, cB, n);
        }
      }
    }
  }
  updatePixels();
}

boolean inLetter(int x, int y) {
  return brightness(maskPG.pixels[x + y*width]) > 10;
}
