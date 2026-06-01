import geomerative.*;

String[] letters = {"5", "V", "٥", "५", "௫", "൫", "၅", "五"};
RFont[] fonts;
int index = 0;
RShape currentShape;
float cx, cy;

void setup() {
  size(1000, 1000, P2D);
  RG.init(this);
  RG.ignoreStyles();
  
   fonts = new RFont[] {
     new RFont("NotoSans-VariableFont_wdth,wght copy.ttf", 500, RFont.CENTER),
     new RFont("NotoSans-VariableFont_wdth,wght copy.ttf", 500, RFont.CENTER),
     new RFont("NotoSansArabic_Condensed-Bold copy.ttf", 500, RFont.CENTER),
     new RFont("NotoSansDevanagari-VariableFont_wdth,wght copy.ttf", 500, RFont.CENTER),
     new RFont("NotoSansTamil-VariableFont_wdth,wght copy.ttf", 500, RFont.CENTER),
     new RFont("NotoSansMalayalam-VariableFont_wdth,wght copy.ttf", 500, RFont.CENTER),
     new RFont("NotoSansMyanmar-VariableFont_wdth,wght copy.ttf", 500, RFont.CENTER),
     new RFont("NotoSansSC-VariableFont_wght copy.ttf", 500, RFont.CENTER),
   };
  
  updateShape();
}

void draw() {
  background(20);
  
  noFill();
  stroke(255);
  strokeWeight(4);
  if (currentShape != null) {
    translate(width/2, height/2);
    drawWavyShape(currentShape); // pass the shape directly, no children loop
  }
}

void drawWavyShape(RShape s) {
  if (s.countPaths() > 0) {
    for (int c = 0; c < s.countPaths(); c++) {
      RPoint[] points = s.paths[c].getPoints();
      if (points == null || points.length == 0) continue;
      
      beginShape();
      for (int j = 0; j < points.length; j++) {
        float x = points[j].x - cx; // subtract center offset
        float y = points[j].y - cy;
        
        float noiseScale = 0.01;
        float timeScale = frameCount * 0.025;
        
        float nX = noise(x * noiseScale, y * noiseScale, timeScale);
        float nY = noise(x * noiseScale + 5555, y * noiseScale + 5555, timeScale);
        
        float offX = map(nX, 0, 1, -15, 15);
        float offY = map(nY, 0, 1, -15, 15);
        
        vertex(x + offX, y + offY);
      }
      endShape(CLOSE);
    }
  }
}

void mousePressed() {
  index = (index + 1) % letters.length;
  updateShape();
}

void updateShape() {
  if (fonts[index] == null) { println("font is null at index " + index); return; }
  currentShape = fonts[index].toShape(letters[index].charAt(0));
  if (currentShape == null) { println("toShape returned null for: " + letters[index]); return; }
  
  float minX = Float.MAX_VALUE, maxX = Float.MIN_VALUE;
  float minY = Float.MAX_VALUE, maxY = Float.MIN_VALUE;
  
  RPoint[] allPoints = currentShape.getPoints();
  if (allPoints != null) {
    for (RPoint p : allPoints) {
      if (p.x < minX) minX = p.x;
      if (p.x > maxX) maxX = p.x;
      if (p.y < minY) minY = p.y;
      if (p.y > maxY) maxY = p.y;
    }
  }
  
  cx = (minX + maxX) / 2;
  cy = (minY + maxY) / 2;
}
