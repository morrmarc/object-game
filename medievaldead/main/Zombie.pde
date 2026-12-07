class Zombie { 
  // there will be zombie variants
  PVector position;
  PVector size;
  PVector walkSpeed;
  color col;
  
  float HP;
  float DMG; 
  
  float fireRate; // 3 seconds
  float atkDuration; // duration of hurtbox attack
  int lastAttackTimer; // cooldown
  
  boolean canMove;
  boolean hasAttacked;
  
  Hurt_Box hurtBox;
  
  Zombie (float tempX, float tempY) {
   // normal zombies will slightly differ in speed
   position = new PVector(tempX, tempY);
   size = new PVector(30, 30);
   walkSpeed = new PVector(random(-0.15, -0.24), 0);
   col = color(68, 165, 62);
   
   HP = 15;
   DMG = 3;
   
   hurtBox = new Hurt_Box(position.x - 35, position.y, size.x + 10, size.y);
   canMove = true;
   hasAttacked = false;
  }
  
  void move() {
    // zombies will move based on their walkspeed to the left.
    if (canMove) {
      position.add(walkSpeed);
      hurtBox.position.add(walkSpeed);
    }
  }
  
  void display() {
    rectMode(CENTER);
    noStroke();
    fill(col);
    rect(position.x, position.y, size.x, size.y);
    hurtBox.display();
  }
  
  void deployHurtBox() {
    // hurt box appears that damages any zombies in its path.
    // triggers every 3 seconds
    if (millis() - lastAttackTimer >= fireRate) {
      lastAttackTimer = millis(); // Reset the timer!
      hurtBox.canHurt = true;
      hasAttacked = false;
    }
  
    // turns off avaliability once the 0.5s active window is over
    if (hurtBox.canHurt && millis() - lastAttackTimer >= atkDuration) {
      hurtBox.canHurt = false;
    }
    // switch on and off, does damage if in window.
  }
}
    
