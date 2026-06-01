PGraphics pg;
PFont font;

int cols = 80;
int rows = 80;

void setup () {
  size(1000, 1000, P3D);
  frameRate(24);

  font = createFont("BespokeSerif-MediumItalic.otf", 100);

  // create mask
  pg = createGraphics(width, height);
  pg.beginDraw();
  pg.background(0);
  pg.fill(255);
  pg.textFont(font);
  pg.textSize(400);
  pg.textAlign(CENTER, CENTER);
  pg.text("K", 250, 250);
  pg.endDraw();
}

void draw() {
  background(0);
  lights();
  //pointLight(20, 5, 255, 0, 0, 300);


  translate(width/2, height/2);
  //rotateX(mouseX); 
  //float speed = map(mouseX, 0, width, 0, 1);
   //float turns = frameCount * mouseX;
    rotateY(mouseX*(frameCount*0.0003));
  //rotateX(frameCount * 0.01); // slow 3D rotation
  
  float tileW = width / cols;
  float tileH = height / rows;

  for (int x = 0; x < cols; x++) {
    for (int y = 0; y < rows; y++) {

      int px = int(x * tileW);
      int py = int(y * tileH);

      float b = brightness(pg.get(px, py));

      if (b > 100) { // Only draw spheres inside the shape of the K

        push();

        // position spheres
        float posX = x * tileW - width/2;
        float posY = y * tileH - height/2;

        //  Z movement (depth wave)
        float z = cos(frameCount * 0.05 + (x + y) * 0.9) * 50;

        translate(posX, posY, z);

        //  color based on position
        fill(100 * tan(x * 0.9), y * 2, 170);
        noStroke();

        // sphere size based on wave
        float size = map(sin(frameCount * 0.05 + x), -1, 1, 2, 10);
        
        sphere(size);
rotateX(frameCount * 0.9);

        pop();
      }
    }
  }
}

//PGraphics pg;
//PFont font;

//void setup () {
//  size (800, 800, P3D);
//  font = createFont ("BespokeSerif-MediumItalic.otf", 100); //create my font
//  pg = createGraphics (width, height);
//  //pixelDensity(1); //had to change for this to work!
//  frameRate(30);
//    //FONT TO PGRAPHICS
//  pg.beginDraw(); 
//  pg.background(0);
//  pg.fill(255);
//  pg.textFont(font); //call our font variable
//  pg.textSize(800);
//  //pg.pushMatrix();
//  pg.translate(300, 300); //some issues with alginment
//  pg.textAlign(CENTER, CENTER);
//  pg.text("K", 0, 0); //draw our letter
//  //pg.popMatrix();
//  pg.endDraw(); //close PGraphics loop

//}

//void draw() {
//  background (0);
//  stroke(255,40,30);
//strokeWeight(0.5);
//translate(width/2, height/2);
////line();

// //for (int i = 0; i < points.length; i++) {
//    sphere(400);

//}
