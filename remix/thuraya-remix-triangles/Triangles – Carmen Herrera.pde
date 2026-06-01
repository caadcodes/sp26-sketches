import java.awt.Polygon; //this is like a ready shape tool from the library. Polygon holds a shape by storing points

CustomShape triangle = new CustomShape(); //naming system. Basically like asking 'please make a new shape using (customeShape). This holds it in memory

void setup() {
  size(700, 600);

// tri 1
  triangle.addPoint(10, 300);
  triangle.addPoint(150, 0);
  triangle.addPoint(350, 300);
    
//tri 2
  triangle.addPoint(160, 500);
  triangle.addPoint(10, 300);
  triangle.addPoint(350, 300);
  
//tri3
  triangle.addPoint(700, 300);
  triangle.addPoint(500, 100);
  triangle.addPoint(350, 300);
  
//tri4
  triangle.addPoint(520, 600);
  triangle.addPoint(700, 300);
  triangle.addPoint(350, 300);

  smooth(); //cleans it up a bit
  noStroke();
}

void draw() {
  background(255);


//top columns loops

  float spacing = width / 14;
  float rectWidth = 20;
  float rectHeight = 500;
 

  rectMode(CENTER);
  fill(0);

  for (int i = 0; i < 14; i++) {
    float x = spacing/2 + i * spacing;
    rect(x, 50, rectWidth, rectHeight);
  }


// bottom columns (these are shifted)
  //float yRectBottom = height - 50;
  float xOffset = spacing / 2;   // to create this kind of shift using offset

  for (int i = 0; i < 14; i++) {
    float x = spacing/2 + i * spacing + xOffset;
    rect(x, height-50, rectWidth, rectHeight);
  }


 
//the traingle outline
  triangle.display();


// for rectangles inside the tri

  fill(0);

  int numInsideRects = 30;
  float innerWidth = 10;
  float innerHeight = 100;

  randomSeed(mouseX + mouseY); //randomseed built into processing. Interactivity of rects with mouse

  for (int i = 0; i < numInsideRects; i++) {
    float x = random(width);
    float y = random(height);

    if (triangle.contains(x, y)) {
      rect(x, y, innerWidth, innerHeight);
    }
  }
}


class CustomShape extends Polygon { //blueprint of custom shape.
  void display() {
    stroke(0);
    fill(255);
    beginShape(); // starts drawing parts by connecting the points you have 
    for (int i = 0; i < npoints; i++) { //npoints for how many dots it has
      vertex(xpoints[i], ypoints[i]);
    }
    endShape(CLOSE);
  }
}
