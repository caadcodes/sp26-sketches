
//------------variables for movement of ellipses
int x = 0;
int y = 0;
//-------------variable for tiny ellipse
float midcircle = 30;
//-------------variables for images
PImage bg2;
PImage texture;

void setup (){
  size(1200, 1200); 
  bg2 = loadImage("bg2.png");
  texture = loadImage("texture.png");
  image(bg2,0,0,1200,1200);} 

void draw (){
  stroke(255);
  noFill();
  
//-----------------------------------------rect1
rect(20, 20, 580, 580);

//-----------------------------------------rect2
rect(600, 20, 580, 580);

//-----------------------------------------rect3
rect(20, 600, 580, 580);

//-----------------------------------------rect4
rect(600, 600, 580, 580);
  
//------------------------------------------LOOP 1 moving using y 
  int start = (frameCount) %3;
  
  for (int i = start; i <20;i++){ //loops up to 20 times to draw many ellipses
  stroke(255);
  strokeWeight(random(2,5)); //makes them pulse
  noFill();
  ellipse(width/2, height/2 + y, i*60, i*60);} 
  
//---------------------------------circle middle
      
   fill(0);
   stroke(255);
   strokeWeight(random(2,10));
   ellipse(width/2,height/2,midcircle,midcircle);
   
   


 //-----------------------------LOOP 2 moving using x
      
  for (int i = start; i <20;i++){
  stroke(0);
  strokeWeight(random(1,2));
  noFill();
  ellipse(width/2, height/2 + x , i*50, i*50);}
  
  //----------------------moves loop1 and loop2 up and down 
  if (keyPressed)  
  {
      x += 1;
      y-=1;
      
    if (abs(x) > 80) { // once loop 1 and 2 far away enough from center, middle circle grows
    midcircle += 1;}
  }
}
