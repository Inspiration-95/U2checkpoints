class Mover{
  
  float x,y;
  
  Mover(){
    x=width/2;
    y=height/2;
  }
  
  void show(){
    stroke(0);
    fill(random(0,255),random(0,255),random(0,255));
    strokeWeight(5);
    circle(x,y,100);
  }
  
  void act(){
    x+= random(-2,2);
    y+=random(-2,2);
  }
}
