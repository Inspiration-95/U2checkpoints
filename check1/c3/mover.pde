class Mover{
  
  float x,y,r;
  
  Mover(){
    x=width/2;
    y=height/2;
    r=random(20,100);
  }
  
  void show(){
    stroke(0);
    fill(255);
    strokeWeight(5);
    circle(x,y,r);
  }
  
  void act(){
    x+= random(-2,2);
    y+=random(-2,2);
  }
}
