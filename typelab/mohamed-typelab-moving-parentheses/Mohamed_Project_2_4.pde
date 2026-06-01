float x, y;
float speedx, speedy;
String ch = "{";
boolean switcheroo = true;
int Start;
int Duration = 3000;
PFont courier;
int filo = 150;
color rain;

void setup () {
  size (800, 800);
  Start = millis();
  courier = createFont("Courier New Regular.ttf", 35);
  
  x= width/2;
  y= height/2;
  
  speedx = 7;
  speedy = 2.5;
    rain = color(random(150,255), random(150,255), random(150,255));
}

void draw () {
  
  background (0);
  x += speedx;
  y += speedy;
  
  if (speedx >0) {
    ch = "}";
} else {
  ch = "{";
  }
  
  textSize(filo);
  float charWidth = textWidth(ch);
  float ascent = textAscent();
  float descent = textDescent();
  
  if (x<0) {
    x=0;
    speedx =abs(speedx);
  rain = color(random(150,255), random(150,255), random(150,255));
  }
  
  if (x+charWidth>width) {
    x = width - charWidth;
    speedx = -abs(speedx);
  rain = color(random(150,255), random(150,255), random(150,255));
  }
  
  if(y- ascent <0) {
    y = ascent;
    speedy = abs(speedy);
  rain = color(random(150,255), random(150,255), random(150,255));
  }
  
  if (y + descent > height) {
    y = height - descent;
    speedy =-abs(speedy);
  rain = color(random(150,255), random(150,255), random(150,255));
  }
  
  for (int i = 4; i>= 1; i--) {
    fill(red(rain), green(rain), blue(rain), 25*i);
    textSize(filo + i * 8);
    text (ch, x-i*1.5, y+i*3);
  }
  
  textFont(courier);
  textSize(filo);
  text(ch, x, y);
  
  if (millis() - Start < Duration) {
  push();
  fill(0, 170);
  rect (0, 0, 2000, 2000);
  fill (255, 170);
  textFont(courier);
  textSize (35);
  textAlign(CENTER);
  text ("Press UP to make it Faster", width/2, height/2-50);
  text ("Press DOWN to make it Slower", width/2, height/2+50);
  pop();
  }
}

void keyPressed () {
  if (key == CODED) {
    if (keyCode == UP) {
      speedx = speedx > 0? speedx + 1 : speedx - 1;
      speedy = speedy > 0? speedy + 1 : speedy - 1;
    } else if (keyCode == DOWN) {
      speedx = speedx > 0? speedx - 1 : speedx + 1;
      speedy = speedy > 0? speedy - 1 : speedy + 1;
    }
  }
}
