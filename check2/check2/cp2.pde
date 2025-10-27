color blue=#28E7ED;
color g=#CEF255;
color p=#F76DDC;
color y=#FFF387;
color black=#000000;
color w=#FFFFFF;
color back=w;
PImage pic;
boolean mouseReleased;
boolean wasPressed;

Button bk;
Button bu;
Button Ge;
Button Pn;

void setup(){
  size(600,600);
  pic=loadImage("images.jpg");
  bk =  new Button(pic,400,230,300,250,black,w);
  bu = new Button("BLUE",150,150,150,100,blue,p);
  Ge = new Button("Green",150,300,150,100,g,y);
  Pn = new Button("PINK",300,450,450,100,p,blue);
  
}
  
void draw(){
  background(back);
  click();
  bk.show();
  bk.act();
  bu.show();
  bu.act();
  Ge.show();
  Ge.act();
  Pn.show();
  Pn.act();
}



void click(){
  mouseReleased=false;
  if (mousePressed) wasPressed=true;
  if (wasPressed && !mousePressed){
    mouseReleased=true;
    wasPressed=false;
  }
}
