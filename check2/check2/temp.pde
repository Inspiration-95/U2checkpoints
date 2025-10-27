class Button {
  int x, y, w, h;
  boolean clicked;
  color highlight, normal;
  String text;
  PImage p;

  Button(String t, int x, int y, int w, int h, color norm, color high) {
    this.x=x;
    this.y=y;
    this.w=w;
    this.h=h;
    text=t;
    highlight = high;
    normal = norm;
    clicked = false;
  }
  
  Button(PImage p, int x, int y, int w, int h, color norm, color high) {
    this.x=x;
    this.y=y;
    this.w=w;
    this.h=h;
    this.p=p;
    highlight = high;
    normal = norm;
    clicked = false;
  }


  void show() {
    rectMode(CENTER);
    textAlign(CENTER, CENTER);
    if (mouseX>x-w/2 && mouseX < x+w/2 && mouseY >y-h/2 && mouseY < y+h/2) {
      fill(highlight);
    } else {
      fill(normal);
    }
    stroke(0);
    strokeWeight(4);
    rect(x, y, w, h, 40);

    textAlign(CENTER, CENTER);
    if (mouseX>x-w/2 && mouseX < x+w/2 && mouseY >y-h/2 && mouseY < y+h/2) {
      fill(normal);
    } else {
      fill(highlight);
    }
    if (p==null){
      textSize(w/4);
      text(text, x, y);
    }else{
      image(p,x-w/2+15,y-h/2+15,w*0.9,h*0.9); 
    }

    if (mouseReleased && mouseX>x-w/2 && mouseX < x+w/2&& mouseY >y-h/2 && mouseY < y+h/2) {
      clicked=true;
    } else {
      clicked=false;
    }
  }
  
  void act(){
    if (clicked){
      back=normal;
    }
  }
}
