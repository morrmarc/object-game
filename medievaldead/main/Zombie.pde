class Zombie { 
  // there will be zombie variants
  PVector position;
  PVector size;
  PVector walkSpeed;
  color col;
  
  Zombie (float tempX, float tempY) {
   // normal zombies will slightly differ in speed
   position = new PVector(tempX, tempY);
   size = new PVector(30, 30);
   walkSpeed = new PVector(random(-0.15, -0.5), 0);
   col = color(68, 165, 62);
  }
  
  void move() {
    // zombies will move based on their walkspeed to the left.
    position.add(walkSpeed);
  }
  
  void display() {
    rectMode(CENTER);
    noStroke();
    fill(col);
    rect(position.x, position.y, size.x, size.x);
  }  
}
    
