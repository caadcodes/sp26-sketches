color ochre = #CFA10B;
color poop  = #806805;

color yellow = #FFFF64;
color brown  = #3F2600;   

int dim;
PImage bgd2;

void setup(){
   size(1080, 1080, P3D);
   dim = width/2;
  noStroke();
  ellipseMode(RADIUS);
}

void boxH (){
  fill(yellow);       
  specular(255, 255, 255);
  shininess(5.0);
  box(600, 80, 120);
}

void boxV (){
  noStroke();
  fill(poop);    
  specular(255, 255, 255);
  shininess(5.0);
  box(80, 600, 100);
}

// gradient function from processing
void drawGradient(float x, float y) {
  int radius = 350;   
  for (int r = radius; r > 0; --r) {
    float alpha = map(r, 0, radius, 80, 0);
    fill(#F174B0, alpha);  
    ellipse(x, y, r*1.5, r);   
}
}

// pixel function adds random noise textures
void addGrain() {
  loadPixels();
  for (int i = 0; i < pixels.length; i++) {
    float n = random(-15, 15);  
    pixels[i] += color(n, n, n); 
  }
  updatePixels();           
}

void draw(){
  background (ochre);     
  translate(width/2, height/2, -300);

// adds image as a texture layer in the background 
push();
  translate(0, 0, -700);
  PImage img = loadImage("bgd2.png");
  textureMode(NORMAL); 
  beginShape();
  texture(img);
  vertex(-width-40, -height-40, 0, 0);  
  vertex( width+40, -height-40, 1, 0); 
  vertex( width+40,  height+40, 1, 1);  
  vertex(-width-40,  height+40, 0, 1); 
  endShape();
  pop(); 

  addGrain();  

  // light
  ambientLight(15, 15, 15);        
  directionalLight(255, 255, 255,0, 0, -1);     
  specular(255);
  shininess(60);


  // trigger 
  if (dist(mouseX, mouseY, width/2, height/2) < 200)  {
    
    // move boxH and boxV faster if the mouse is within the trigger area
    // boxH 
    push();
    rotateY(radians(frameCount*15));
    rotateX(radians(frameCount*15));
    rotateZ(radians(frameCount*15));
    ambientLight(102, 102, 102);
    lightSpecular(204, 204, 204);
    boxH();
    pop();

    // boxV 
    push();
    rotateY(radians(-frameCount*15));
    rotateX(radians(-frameCount*15));
    rotateZ(radians(-frameCount*15));
    ambientLight(5, 5, 10);            
    lightSpecular(20, 20, 20); 
    directionalLight(140, 140, 140, 0, 0, -1); 
    boxV();
    pop();

   // if the mouse is not in trigger area- move boxH and box V slower 
  } else {
    // boxH 
    push();
    rotateY(radians(-frameCount));
    rotateX(radians(-frameCount));
    rotateZ(radians(-frameCount));
    boxH();
    pop();

    // boxV 
    push();
    rotateY(radians(frameCount));
    rotateX(radians(frameCount));
    rotateZ(radians(frameCount));
    boxV();
    pop();
  }
 
   push();
   translate(0,0, -600);
  drawGradient(0, 0);
     pop();
     
}
