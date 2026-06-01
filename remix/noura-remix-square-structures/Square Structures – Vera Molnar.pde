color[] colArray = {
  color(255),          // white
  color(200, 0, 20),   // red
  color(55, 250, 25),  // green
  color(15, 25, 250),  // blue
  color(125, 235, 250),// light blue
  color(240, 245, 15), // yellow
  color(160, 60, 235)  // purple
};
float r = 40; // wiggle 4 shape(offset) 

int cols = 6;
int rows = 6;
float cellW;
float cellH;
int margin = 150; 

void setup() {
  size(1000, 1000);
  background(0);
  frameRate(5);

  cellW = (width - 2 * margin) / cols;
  cellH = (height - 2 * margin) / rows;
} //each cell size is the canvas minus margins, divided by the number of columns/rows.

void draw() {
  noStroke();
  fill(0, 100);
  rect(0, 0, width, height);

for (int i = 0; i < cols; i++) {
for (int j = 0; j < rows; j++) {
  //nested loops in the grid ..

float x = margin + i * cellW;
float y = margin + j * cellH;
//add margin to sketch

//for quad (x1, y1 , x2, y2, x3, y3, x4, y4)

float x1 = x + random(-r, r); // top-left corner
float y1 = y + random(-r, r); // top-left corner
float x2 = x + cellW + random(-r, r); // top-right corner
float y2 = y + random(-r, r); // top-right corner
float x3 = x + cellW + random(-r, r); // bottom-right corner
float y3 = y + cellH + random(-r, r); // bottom-right corner
float x4 = x + random(-r, r); //bottom-left corner
float y4 = y + cellH + random(-r, r); //bottom-left corner

int colIndex = int(random(colArray.length));
stroke(colArray[colIndex]);
strokeWeight(5);
noFill();

quad(x1, y1, x2, y2, x3, y3, x4, y4);

}}}

void mousePressed() {
  r += 10; // increase the offset range each click
}
