PFont myFont;
PImage apple1;
PImage pipe1;
PImage door1;
PImage cat1;
PImage vape1;
PImage cigg;
PImage tree1;
PImage redbull1;
PImage banana1;
PImage cup1;
PImage shisha1;
PImage pigeon1;
PImage monkey1;
PImage dog1;
PImage hat1;
PImage mm1;
PImage fish1;
PImage pizza1;
PImage pickle1;

String typedText = "this is not a pipe";

void setup() {
  size(1000, 700);
  
  myFont = createFont("PPSupplyMono-Regular.otf", 48);
  textFont(myFont);
  
  apple1 = loadImage("apple.png");
  pipe1 = loadImage("pipe.png");
  door1 = loadImage("door.png");
  cat1 = loadImage("cat.png");
  vape1 = loadImage("vape.png");
  cigg = loadImage("cigarette.png");
  tree1 = loadImage("tree.png");
  redbull1 = loadImage("redbull.png");
  banana1 = loadImage("banana.png"); 
  cup1 = loadImage("cup.png");
  shisha1 = loadImage("shisha.png");
  pigeon1 = loadImage("pigeon.png");
  monkey1 = loadImage("monkey.png");
  dog1 = loadImage("dog.png");
  hat1 = loadImage("hat.png");
  mm1 = loadImage("m&m.png");
  fish1 = loadImage("fish.png");
  pizza1 = loadImage("pizza.png");
  pickle1 = loadImage("pickle.png");
}

void draw() {
  background(255);
  fill(0);
  textAlign(CENTER);
  text(typedText, width/2, 650);
  
  if (typedText.equals("this is not an apple")) {
    apple1.resize(550, 700);
    image(apple1, 250, -100);
  } else if (typedText.equals("this is not a pipe")) {
  pipe1.resize(800, 500);
  image(pipe1, 100, 100);
  }else if (typedText.equals("this is not a door")) {
  scale(.5);
  image(door1, 750, 100);
  } else if (typedText.equals("this is not a cat")) {
  scale(.2);
  image(cat1, 1000, -350);
  } else if (typedText.equals("this is not a vape")) {
  scale(1.3);
  image(vape1, 210, 50);
  } else if (typedText.equals("this is not a cigarette")) {
  scale(1.2);
  image(cigg, 100, 100);
  } else if (typedText.equals("this is not a tree")) {
  scale(.24);
  image(tree1, 1100, 100);
  } else if (typedText.equals("this is not a redbull")) {
  scale(.34);
  image(redbull1, 1100, 200);
  } else if (typedText.equals("this is not a banana")) {
  scale(.39);
  image(banana1, 330, 120);
  } else if (typedText.equals("this is not a cup")) {
  scale(.15);
  image(cup1, 2150, 600);
  } else if (typedText.equals("this is not a shisha")) {
  scale(.2);
  image(shisha1, 1250, 210);
  } else if (typedText.equals("this is not a pigeon")) {
  scale(.28);
  image(pigeon1, 600, 270);
  } else if (typedText.equals("this is not a monkey")) {
  scale(.32);
  image(monkey1, 800, 140);
  } else if (typedText.equals("this is not a dog")) {
  scale(.27);
  image(dog1, 1100, 190);
  } else if (typedText.equals("this is not a hat")) {
  scale(.4);
  image(hat1, 400, 100);
  } else if (typedText.equals("this is not an eminem")) {
  scale(.4);
  image(mm1, 300, 120);
  } else if (typedText.equals("this is not a fish")) {
  scale(1.3);
  image(fish1, 130, 60);
  } else if (typedText.equals("this is not a pizza")) {
  scale(.15);
  image(pizza1, 1400, 520);
  } else if (typedText.equals("this is not a pickle")) {
  scale(1);
  image(pickle1, 180, 150);
  } 
  
}

void keyPressed() {
  if (key == BACKSPACE && typedText.length() > 0) {
    typedText = typedText.substring(0, typedText.length() - 1);
  } 
  else if (key != ENTER && key != RETURN) {
    typedText += key;
  }
}
