class Rusher {
 // Moving. Rushes to first enemy in a lane. 
  PVector position;
  PVector size;
  PVector walkSpeed;
  color col;
  
  float HP; // tower hp. will die if hit enough.
  float DMG;
  
  float fireRate; // 3 seconds
  float atkDuration; // duration of hurtbox attack
  int lastAttackTimer; // cooldown
  
  boolean canMove;
  boolean hasAttacked;
  
  Hurt_Box hurtBox;
  
  Rusher (float tempX, float tempY) {
    position = new PVector(tempX, tempY);
    size = new PVector(30, 30);
    walkSpeed = new PVector(random(0.6, 0.8), 0);
    col = color(250, 155, 38);
    
    HP = 10;
    DMG = 0;
    
    fireRate = 2000;
    atkDuration = 150;
    lastAttackTimer = millis();
    
    hurtBox = new Hurt_Box(position.x + 35, position.y, size.x + 10, size.y);
    canMove = true;
    hasAttacked = false;
  }
  
  void display() {
    rectMode(CENTER);
    noStroke();
    fill(col);
    rect(position.x, position.y, size.x, size.y); // no point in calling 2 functions
    hurtBox.display();
  }
  
  void move() {
    // works the same as a zombie. moves to the right instead.
    if (canMove) {
      position.add(walkSpeed); // once the rusher reaches a zombie, it will stop and start doing damage.
      hurtBox.position.add(walkSpeed);
    }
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
