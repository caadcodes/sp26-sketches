float t = 0;

void setup() {
  size(900, 900, P3D);
  textAlign(CENTER, CENTER);
  textSize(18);
}

void draw() {
  background(0);
  translate(width/2, height/2);

  float rotSpeed = map(mouseX, 0, width, 0.1, 2);
  


  int total = 150;
  float baseRadius = 180;
  float distortion = map(mouseY, 0, height, 10, 100);

  // 1st ring 
  pushMatrix();
  rotateY(radians(frameCount * rotSpeed)); 
  for (int i = 0; i < total; i++) {
    float angle = TWO_PI * i / total;
    float n = noise(i * 0.05, t);
    float pull = map(sin(t), -1, 1, 0.9, 1.1);
    float radius = (baseRadius * pull) + map(n, 0, 1, -distortion, distortion);
    float x = cos(angle) * radius;
    float y = sin(angle) * radius;
    fill(map(mouseX, 0, width, 0, 255), map(mouseY, 0, height, 0, 255), 255);
    text("l", x, y);
  }
  popMatrix(); 

  // 2nd 
  float baseRadius2 = 260;
  pushMatrix();
  rotateY(radians(-frameCount * rotSpeed * 1.5)); 
  for (int i = 0; i < total; i++) {
    float angle = TWO_PI * i / total;
    float n = noise(i * 0.05, t + 100);
    float radius = baseRadius2 + map(n, 0, 1, -distortion, distortion);
    float x = cos(angle) * radius;
    float y = sin(angle) * radius;
    fill(100, 150, 255);
    text("l", x, y);
  }
  popMatrix(); 

  // 3rd ring 
  float baseRadius3 = 350;
  pushMatrix();
  rotateY(radians(frameCount * rotSpeed * 2)); 
  for (int i = 0; i < total; i++) {
    float angle = TWO_PI * i / total;
    float n = noise(i * 0.05, t + 200); 
    float radius = baseRadius3 + map(n, 0, 1, -distortion, distortion); 
    float x = cos(angle) * radius;
    float y = sin(angle) * radius;
    fill(255, 100, 150); 
    text("l", x, y);
  }
  popMatrix(); 

  //the center l 
  //pushMatrix();
  //rotateY(radians(-frameCount * rotSpeed * 3));
  //textSize(100);
  //fill(255, 200, 0); // yellow
  //text("l", 0, 0);
  //popMatrix(); 

  
  t += 0.03;
}
