class Mover{
  
  float x,y;
  float r,g,b;
  
  Mover(){
    x=width/2;
    y=height/2;
    r=random(0,255);
    g=random(0,255);
    b=random(0,255);
  }
  
  void show(){
    stroke(0);
    fill(r,g,b);
    strokeWeight(5);
    circle(x,y,100);
  }
  
  void act(){
    x+= random(-2,2);
    y+=random(-2,2);
  }
}
