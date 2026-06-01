import geomerative.*; //step 1

RShape a;
RPoint[] points; 
float p;

void setup(){
   size(1000, 1000);
  
  RG.init(this); // step 2
  a = RG.getText("C", "ABCMarfaMonoVariable-Trial.ttf", 550, CENTER); 
  //step 3 - only ttf seems to work

  frameRate(20); 
}

void draw(){
 background(0);
 noStroke();
 translate(width/2 - 30, height/2 + 170);
 
 p = (map(mouseY, 0, height, 10, 900));
 
//RG.setPolygonizer(RG.ADAPTATIVE);
 a.draw(); // step 4
 


//RG.setPolygonizer(RG.UNIFORMLENGTH);
  
  if (mousePressed){ RG.setPolygonizerLength(map(mouseY, 0, height-100, 300, 1));}
  
 points = a.getPoints();
  
  
if(points != null){
  fill(0);
  stroke(255, 200, 240);
  strokeWeight(3);
  for(int i=0; i<points.length; i++){ //dots
   circle(points[i].x, points[i].y, p);
  
    }
  }
 

}
