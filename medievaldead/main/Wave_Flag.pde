class Wave_Flag {
  PVector position;
  PVector size;
  
  PImage flagImg;
  
  Wave_Flag(float tempX) { 
   position = new PVector(tempX, 360);
   size = new PVector(40, 40);
   
   flagImg = loadImage("animation/waveflag.png");
   flagImg.resize(int(size.x), int(size.y));
  }
  
  
  void display() {
   imageMode(CENTER);
   image(flagImg, position.x, position.y);
  }
  
}
