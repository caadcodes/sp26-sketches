ArrayList<PVector> path = new ArrayList<PVector>();
float t = 0;

int[][] points = {
  {17, 17},
  {1003, 17},
  {1003, 1003},
  {527, 1003},
  {527, 833},
  {833, 833},
  {833, 765},
  {765, 765},
  {765, 255},
  {595, 255},
  {595, 357},
  {663, 357},
  {663, 663},
  {357, 663},
  {357, 357},
  {425, 357},
  {425, 255},
  {255, 255},
  {255, 765},
  {187, 765},
  {187, 833},
  {493, 833},
  {493, 1003},
  {17, 1003},
  {17, 17}
};

int x;
float j = 17;
float k = 17;

color lb = #80DADE;

//dark colors for side
color d1 = #2E2D03;
color d2 = #2E2D03;
color d3 = #262C03;
color d4 = #152712;
color d5 = #092112;
color d6 = #092112;
color d7 = #152712;
color d8 = #262C03;
color d9 = #2E2D03;
color d10 = #152712;
color d11 = #032C23;
color d12 = #2E2D03;
color d13 = #262C03;
color d14 = #152712;
color d15 = #152712;

int pd;

color[] dark = {
  d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12, d13, d14, d15
};

//light colors for side
color l1 = #A09F90;
color l2 = #83C1AB;
color l3 = #83D8C8;
color l4 = #84D6D0;
color l5 = #69DBDE;
color l6 = #84D6D0;
color l7 = #83C1AB;
color l8 = #B0B9A1;
color l9 = #83D8C8;
color l10 = #69DBDE;
color l11 = #B0B9A1;
color l12 = #83C1AB;
color l13 = #83D8C8;
color l14 = #83D8C8;
color l15 = #69DBDE;

int pl;

color[] light = {
  l1, l2, l3, l4, l5, l6, l7, l8, l9, l10, l11, l12, l13, l14, l15
};

//colors for the top
color t1 = #646342;
color t2 = #525130;
color t3 = #517968;
color t4 = #416455;
color t5 = #469B7F;
color t6 = #40836D;
color t7 = #5BBC9C;
color t8 = #4AA789;
color t9 = #39CAD1;
color t10 = #2FB6BC;

int pt;

color[] top = {
  t1, t2, t3, t4, t5, t6, t7, t8, t9, t10
};

//colors for the bottom
color b1 = #403F0C;
color b2 = #7C7A5E;
color b3 = #3A5241;
color b4 = #77957F;
color b5 = #376450;
color b6 = #55A290;
color b7 = #41765E;
color b8 = #6CB2A4;
color b9 = #569B9A;
color b10 = #42C1C6;
color b11 = #515A40;
color b12 = #747159;
color b13 = #3A5241;
color b14 = #5C7E65;

int pb;

color[] bottom = {
  b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, b12, b13, b14
};

void setup() {
  size(1054, 1054);
  // Create a custom shape path
  for (int i = 0; i < points.length-1; i++) {
      path.add(new PVector(points[i][0], points[i][1]));
  }
}

void behindleft() {
  // LEFT
  pd = 0;
  pl = 0;
  x = 17;
  for (int i = 0; i < 30; i++) {

    noStroke();

    if (i%2 == 0) {
      fill(dark[pd]);
      pd += 1;
    } else {
      fill(light[pl]);
      pl += 1;
    }

    rect(x, 17, 17, 1020);

    x+=17;
  }
}

void behindright() {
  // LEFT
  pd = 0;
  pl = 0;
  x = 1020;
  for (int i = 0; i < 30; i++) {

    noStroke();

    if (i%2 == 0) {
      fill(light[pl]);
      pl += 1;
    } else {
      fill(dark[pd]);
      pd += 1;
    }

    rect(x, 17, 17, 1020);

    x-=17;
  }
}

void top() {
  pt = 0;
  x = 17;
  for (int i = 0; i < 10; i++) {

    noStroke();

    fill(top[pt]);
    beginShape();
    vertex(x, x);
    vertex((1054-x), x);
    vertex((1054-(x+17)), x+17);
    vertex(x+17, x+17);
    vertex(x, x);
    endShape();

    x += 17;
    pt += 1;
  }
}

void bottom() {
  pb = 0;
  x = 17;
  for (int i = 0; i < 14; i++) {

    noStroke();

    fill(bottom[pb]);
    beginShape();
    vertex(x, 1054-x);
    vertex(x+17, 1054-(x+17));
    vertex(1054-(x+17), 1054-(x+17));
    vertex(1054-x, 1054-x);
    vertex(x, 1054-x);
    endShape();

    x += 17;
    pb += 1;
  }
}



void utri(float x, float y, color f) { //left most corner
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x+17, y-17);
  vertex(x+34, y);
  endShape();
}

void dtri(float x, float y, color f) { //left most corner
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x+17, y+17);
  vertex(x+34, y);
  endShape();
}

void lpara(float x, float y, float w, color f) { //down left corner
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x+(17*w), y);
  vertex(x+((17*w)-17), y-17);
  vertex(x-17, y-17);
  endShape();
}

void rpara(float x, float y, float w, color f) { //down right corner
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x-(17*w), y);
  vertex(x-((17*w)-17), y-17);
  vertex(x+17, y-17);
  endShape();
}

void utra(float x, float y, float w, color f) { 
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x+17, y-17);
  vertex(x+((17*w)-17), y-17);
  vertex(x+(17*w), y);
  endShape();
}

void dtra(float x, float y, float w, color f) {
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x+17, y+17);
  vertex(x+((17*w)-17), y+17);
  vertex(x+(17*w), y);
  endShape();
}

void rtra(float x, float y, float w, color f){ //highest point
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x, y+(17*w));
  vertex(x+17, y+((17*w)-17));
  vertex(x+17, y+17);
  endShape();
}

void ltra(float x, float y, float w, color f){ //highest point
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x, y+(17*w));
  vertex(x-17, y+((17*w)-17));
  vertex(x-17, y+17);
  endShape();
}

void rtri(float x, float y, color f){ //highest corner
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x+17, y+17);
  vertex(x, y+34);
  endShape();
}

void ltri(float x, float y, color f){ //highest corner
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x-17, y+17);
  vertex(x, y+34);
  endShape();
}

void rightpara(float x, float y, float w, color f){ //lowest corner
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x+17, y-17);
  vertex(x+17, y-(17*(w+1)));
  vertex(x, y-(17*w));
  endShape();
}

void leftpara(float x, float y, float w, color f){ //lowest corner
  fill(f);
  beginShape();
  vertex(x, y);
  vertex(x-17, y-17);
  vertex(x-17, y-(17*(w+1)));
  vertex(x, y-(17*w));
  endShape();
}

void ehori(){
  //DOWN
  //light brown
  lpara(204, 782, 2, t1);
  utri(238, 782, t1);

  //light green
  utri(204, 748, b6);
  utri(238, 748, b6);
  utri(272, 748, b6);
  utra(306, 748, 4, b6);
  rpara(408, 748, 2, b6);

  utri(442, 748, b6);
  utri(476, 748, b6);
  utri(510, 748, b6);
  utri(544, 748, b6);
  utri(578, 748, b6);

  lpara(646, 748, 2, b6);
  utra(680, 748, 4, b6);
  utri(748, 748, b6);
  utri(782, 748, b6);
  utri(816, 748, b6);

  //dark green
  rpara(221, 765, 2, b5);
  dtri(238, 748, b5);
  dtri(272, 748, b5);
  dtra(306, 748, 4, b5);
  dtri(374, 748, b5);

  rpara(459, 765, 2, b5);
  dtri(476, 748, b5);
  dtri(510, 748, b5);
  dtri(544, 748, b5);
  lpara(595, 765, 2, b5);

  dtri(646, 748, b5);
  dtra(680, 748, 4, b5);
  dtri(748, 748, b5);
  dtri(782, 748, b5);
  lpara(833, 765, 2, b5);

  //darker blue
  rpara(357, 731, 2, t10);
  lpara(697, 731, 2, t10);

  //light blue
  rpara(374, 714, 2, t9);
  lpara(680, 714, 2, t9);

  //dark brown
  rpara(391, 697, 2, t2);
  dtri(408, 680, t2);
  dtri(442, 680, t2);
  dtri(476, 680, t2);
  dtri(510, 680, t2);
  dtri(544, 680, t2);
  dtri(578, 680, t2);
  dtri(612, 680, t2);
  lpara(663, 697, 2, t2);

  //light brown
  utri(374, 680, t1);
  utri(408, 680, t1);
  utri(442, 680, t1);
  utri(476, 680, t1);
  utri(510, 680, t1);
  utri(544, 680, t1);
  utri(578, 680, t1);
  utri(612, 680, t1);
  utri(646, 680, t1);

  //light green
  utra(306, 782, 4, b6);
  utri(374, 782, b6);
  rpara(442, 782, 2, b6);

  utri(476, 782, b6);
  utri(510, 782, b6);
  utri(544, 782, b6);

  lpara(612, 782, 2, b6);
  utri(646, 782, b6);
  utra(680, 782, 4, b6);

  //light brown
  utri(782, 782, t1);
  rpara(850, 782, 2, t1);

  //dark brown
  dtri(204, 782, t2);
  lpara(255, 799, 2, t2);
  dtri(816, 782, t2);
  rpara(799, 799, 2, t2);

  //dark green
  rpara(357, 799, 4, b5);
  dtri(374, 782, b5);
  dtri(408, 782, b5);

  rpara(493, 799, 2, b5);
  dtri(510, 782, b5);
  lpara(561, 799, 2, b5);

  dtri(612, 782, b5);
  dtri(646, 782, b5);
  lpara(697, 799, 4, b5);

  //light blue
  utri(510, 816, t9);

  //darker blue
  utra(493, 833, 4, t10);

  //light army green
  utri(408, 714, b4);
  utri(442, 714, b4);
  utri(476, 714, b4);
  utri(510, 714, b4);
  utri(544, 714, b4);
  utri(578, 714, b4);
  utri(612, 714, b4);

  //dark army green
  rpara(425, 731, 2, b3);
  dtri(442, 714, b3);
  dtri(476, 714, b3);
  dtri(510, 714, b3);
  dtri(544, 714, b3);
  dtri(578, 714, b3);
  lpara(629, 731, 2, b3);

  //UP

  //light green
  dtra(187, 187, 12, b6);

  //light blue
  dtra(391, 187, 8, t9);
  dtra(527, 187, 8, t9);
  
  //light green
  dtra(663, 187, 12, b6);
  
  //dark green
  dtra(204, 204, 10, b5);
  
  //darker blue
  dtra(408, 204, 6, t10);
  dtra(544, 204, 6, t10);
  
  //darker green
  dtra(680, 204, 10, b5);
  
  //light army green
  dtra(221, 221, 8, b4);
  dtra(697, 221, 8, b4);
  
  //light green
  utri(374, 238, b6);
  rpara(476, 238, 4, b6);
  
  lpara(578, 238, 4, b6);
  utri(646, 238, b6);
  
  //dark army green
  dtra(238, 238, 6, b3);
  dtra(714, 238, 6, b3);
  
  //dark green
  rpara(391, 255, 2, b7);
  dtra(408, 238, 4, b7);
  
  dtra(578, 238, 4, b7);
  lpara(663, 255, 2, b7);
  
  //light brown
  lpara(272, 272, 4, t1);
  utra(340, 272, 4, t1);
  rpara(442, 272, 2, t1);
  
  lpara(612, 272, 2, t1);
  utra(646, 272, 4, t1);
  rpara(782, 272, 4, t1);
  
  //dark brown
  dtra(272, 272, 4, t2);
  dtra(340, 272, 4, t2);
  dtri(408, 272, t2);
  
  dtri(612, 272, t2);
  dtra(646, 272, 4, t2);
  dtra(714, 272, 4, t2);
  
  lpara(425, 391, 2, t2);
  dtri(374, 374, t2);
  
  rpara(629, 391, 2, t2);
  dtri(646, 374, t2);
  
  //light blue
  lpara(306, 306, 2, t9);
  utra(340, 306, 4, t9);
  
  utra(646, 306, 4, t9);
  rpara(748, 306, 2, t9);
  
  //darker blue
  dtri(306, 306, t10);
  lpara(357, 323, 4, t10);
  
  rpara(697, 323, 4, t10);
  dtri(714, 306, t10);
  
  rpara(323, 391, 2, t10);
  lpara(731, 391, 2, t10);
  
  //light army green
  rpara(408, 340, 4, b4);
  lpara(646, 340, 4, b4);
  
  //dark army green
  rpara(391, 357, 4, b3);
  lpara(663, 357, 4, b3);
  
  //light blue
  rpara(340, 374, 2, t9);
  lpara(714, 374, 2, t9);
  
  //light brown
  lpara(374, 374, 2, t1);
  utri(408, 374, t1);
  
  rpara(680, 374, 2, t1);
  utri(612, 374, t1);
  
  //light green
  lpara(306, 408, 2, b6);
  utri(340, 408, b6);
  utri(374, 408, b6);
  rpara(442, 408, 2, b6);
  
  rpara(748, 408, 2, b6);
  utri(646, 408, b6);
  utri(680, 408, b6);
  lpara(612, 408, 2, b6);
  
  //dark green
  dtri(306, 408, b7);
  dtri(340, 408, b7);
  dtri(374, 408, b7);
  dtri(408, 408, b7);
  
  dtri(714, 408, b7);
  dtri(680, 408, b7);
  dtri(646, 408, b7);
  dtri(612, 408, b7);
}

void everti(){
  //EXTRAS VERTICAL
  
  //l15
  rtri(408, 204, l15);
  rtri(408, 238, l15);
  leftpara(425, 323, 2, l15);
  
  rightpara(646, 238, 2, l15);
  rtri(646, 238, l15);
  rtri(646, 272, l15);
  ltra(765, 289, 6, l15);
  rtra(306, 306, 4, l15);
  
  //l8
  rtra(612, 272, 6, l8);
  ltra(459, 255, 8, l8);
  
  //light blue
  rtra(204, 782, 4, l8);
  ltra(867, 765, 6, l8);
  rightpara(374, 748, 2, lb);
  rtri(374, 748, lb);
  rtri(374, 782, lb);
  rtri(374, 816, lb);
  leftpara(391, 901, 2, lb);
  
  rtri(680, 714, lb);
  rtri(680, 748, lb);
  rtri(680, 782, lb);
  rtri(680, 816, lb);
  rtri(680, 850, lb);
  
  //darkest green d11 391, 731
  ltri(374, 782, d11);
  ltri(374, 816, d11);
  ltri(374, 850, d11);
  rightpara(391, 731, 2, d11);
  ltra(408, 850, 4, d11);
  ltri(408, 748, d11);
  ltri(408, 782, d11);
  ltri(408, 816, d11);
  rightpara(425, 765, 2, d11);
  ltri(442, 782, d11);
  ltri(442, 816, d11);
  ltra(442, 850, 6, d11);
  
  ltri(680, 782, d11);
  ltri(680, 816, d11);
  rightpara(663, 901, 2, d11);
  
  leftpara(646, 782, 2, d11);
  
  ltri(646, 782, d11);
  ltri(646, 816, d11);
  rightpara(629, 935, 4, d11);
  
  leftpara(612, 816, 2, d11);
  
  //d4
  rightpara(493, 833, 2, d4);
  ltri(476, 816, d4);
  ltra(476, 850, 8, d4);
  ltri(544, 782, d4);
  
  ltri(612, 816, d4);
  
  rightpara(595, 969, 6, d4);
  
  //l13
  rightpara(408, 782, 2, l13);
  rtri(408, 782, l13);
  rtri(408, 816, l13);
  leftpara(425, 935, 4, l13);
  rightpara(442, 816, 2, l13);
  rtri(442, 816, l13);
  leftpara(459, 969, 6, l13);
  
  rtri(646, 748, l13);
  rtri(646, 782, l13); //
  rtri(646, 816, l13);
  
  rtra(646, 850, 4, l13);
  
  rtri(612, 782, l13); //
  rtri(612, 816, l13);
  
  rtra(612, 850, 6, l13);
  
  //l2
  rightpara(476, 850, 2, l2);
  leftpara(493, 1003, 8, l2);
  rtri(578, 816, l2);
  rtra(578, 850, 8, l2);
  
  //d1
  ltra(510, 850, 10, d1);
  rtra(527, 833, 12, d1);
  leftpara(578, 850, 2, d1);
  rightpara(561, 1003, 8, d1);
  
  //l1
  ltra(527, 833, 12, l1);
  rtra(544, 850, 10, l1);
  
  //l15
  rtri(510, 782, l15);
  rtri(544, 782, l15);
  leftpara(561, 833, 2, l15);
}

/*
void movesq(){
  
  
   //moving square
   if (j == 527 && k == 1003){
        rect(527, k, 34, 34);
        k -= 34;
   } else if (k == 1003){
       rect(j, 1003, 34, 34);
       j -= 34;
   } else if (j == 1003){
       rect(1003, k, 34, 34);
       k += 34;
   } else{
       rect(j, 17, 34, 34);
       j+=34;
   }
   
}
*/


void draw() {
  background(255);

  // GRID
  stroke(0);
  strokeWeight(1);
  for (int i = 17; i < 1021; i += 17) { // 17, 17 and 1020, 1020
    for (int j = 17; j < 1021; j += 17) {
      point(i, j);
    }
  }

  println(mouseX, mouseY);

  //RECTANGLES IN THE BACK (FROM SIDES TO CENTER)
  behindleft();
  behindright();

  //TOP AND BOTTOM
  top();
  bottom();

  //movesq();
  //move1();

  //EXTRAS HORIZONTAL
  ehori();
  
  //EXTRAS VERTICAL
  everti();
  
  if (mousePressed){ //works when you press and hold
    //MOVE SQUARE ALONG PATH
  int currentIndex = floor(t) % path.size(); // to calculate value of element/index we are on currently
  int nextIndex = (currentIndex + 1) % path.size(); // to calculate value of element/index is next
  
  float amt = t - floor(t);  // to know how far through the element/index we are

  PVector current = path.get(currentIndex); //to get current element/index from vector array
  PVector next = path.get(nextIndex); // to get next element/index from vector array

  float x = lerp(current.x, next.x, amt); // to get smaller values of x between current and next index to move along path
  float y = lerp(current.y, next.y, amt); // to get smaller values of y between current and next index to move along path

  fill(255);
  rect(x, y, 34, 34);

  t += 0.07;
  }
  
  //GRAIN
  loadPixels();
  for (int i = 0; i < pixels.length; i++) {
    float grain = random(-20, 20);

    color c = pixels[i];
    pixels[i] = color(red(c) + grain, green(c) + grain, blue(c) + grain);
  }
  updatePixels();
}
