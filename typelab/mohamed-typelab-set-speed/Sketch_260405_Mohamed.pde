String texting = "";
float speed = 0;
float angle = 0;
float angle2 = 0;
float angle3;
int Start;
int Duration = 4000;
PFont courier;

void setup () {
  size (1000, 1000, P3D);
  rectMode(CENTER);
  angle3 = radians(-45);
  Start = millis();
  courier = createFont("Courier New Bold copy.ttf", 35);
}
void draw () {
  
  background(255);
  rect (500, 850, 250, 100);
  
  push();
  fill(0);
  textSize(100);
  text (texting + " %", 410, 875);
  pop();
  
  angle += speed *0.11;
  angle2 += speed *0.15;
  
  push();
  translate (500, 500, 0);
  rotateZ(radians(angle));
  rotateY(radians(angle));
  translate (width/2.5-500, height/2.5-500, 0);
  sphere (25);
  pop();
  
  push();
  translate (500, 500, 0);
  rotateZ(radians(angle));
  rotateY(radians(angle));
  translate (width*3/5-500, height*3/5-500, 0);
  sphere (25);
  pop();
  
  push();
  translate (width/2, height/2);
  rotateZ(angle3);
  rotateZ(radians(angle2));
  rotateY(radians(angle2));
  box (250, 20, 20);
  pop(); 
  
  if (millis() - Start < Duration) {
  hint(DISABLE_DEPTH_TEST);
  push();
  fill(255, 235);
  rect (0, 0, 2000, 2000);
  fill (0, 235);
  textFont(courier);
  textSize (35);
  textAlign(CENTER);
  text ("Type number then press enter to set speed", width/2, height/2-50);
  text ("enter 0 to reset", width/2, height/2+50);
  pop();
  hint(ENABLE_DEPTH_TEST);
  }
}

void keyPressed() {
  if (key == ENTER || key == RETURN) {
    speed = float(texting);
    if (speed == 0) {
      angle =0;
      angle2 =0;
    }
  }
  else if (key == BACKSPACE) {
    if (texting.length() >0) {
      texting = texting.substring(0, texting.length() - 1);
    }
  } else if ((key >= '0' && key <= '9') || key == '.') {
    String next = texting +key;
    if (float(next) <=99) {
      texting += key;
    }
}
}
