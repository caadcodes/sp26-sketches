void halfCircles(){
  fill(230);
  arc(0, 0, 600, 600, radians(90), radians(270), PIE); //white
  
  fill(110,120,220);
  arc(0, 0, 600, 600, radians(270), radians(450), PIE); //blue
  
  fill(50);
  arc(0, 0, 400, 400, radians(90), radians(270), PIE); //black
  
  fill(210,200,100);
  arc(0, 0, 400, 400, radians(270), radians(450), PIE); //yellow
  
  fill(210,140,150);
  arc(0, 0, 200, 200, radians(270), radians(450), PIE); //red
}  

void halfCirclesBW(){
  background(170,80,70);
  fill(50);
  arc(0, 0, 600, 600, radians(90), radians(270), PIE);

  fill(230);
  arc(0, 0, 600, 600, radians(270), radians(450), PIE);
}

void setup(){
  size(900,900);
  background(170,80,70);
  frameRate(24);
}

void draw(){

  translate(width/2, height/2);
  noStroke();
  
  //for(int i = 0; i<amount; i++){  
 
  //for (int i =0; i<10; i++){
  //  float waveX = sin(radians(frameCount * 0.5 +i )) * width/2 + i;
  // float waveY = cos(radians(frameCount * 0.2 + i)) * height/2 + i;
  //ellipse(waveX, waveY, 10, 10);
  //}
  
  if (mouseX > width/2) {  // if my mouseX position is more than the middle of the screen…
  rotate(radians(mouseX));
  float s = -0.8 + sin(frameCount * 0.3) * 0.5;
  scale(s);
  halfCircles();
}else{
  rotate(-radians(mouseX));
  float s = -0.8 + sin(frameCount * 0.03) * 0.3;
  scale(s);
  halfCirclesBW();
}

  fill(50);
  triangle(0, -10, 0, 10, 10, 10);
  
  fill(255, 140, 150);
  triangle(0, -10, -10, 10, 0, 10);
 

  //ellipse(width/2, height/2, 600, 600);
  //fill(0);
  
  //noStroke();
  //ellipse(width/2, height/2, 400, 400);
  //fill(255);
  

  //// Left half (Red)
  //fill(255, 0, 0);
  //arc(200, 200, 200, 200, HALF_PI, PI + HALF_PI, PIE); //arc(x, y, w, h, start, stop, mode);
  
  //// Right half (Blue)
  //fill(0, 0, 255);
  //arc(200, 200, 200, 200, PI + HALF_PI, HALF_PI + TWO_PI, PIE);

}
