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
    DMG = 4;
    
    fireRate = 2000;
    atkDuration = 150;
    lastAttackTimer = millis();
    
    hurtBox = new Hurt_Box(position.x + 25, position.y, size.x / 1.5, size.y);
    canMove = true;
    hasAttacked = false;
  }
  
  void checkCollisions() {
    canMove = true;
    for (int j = zombieLanes.size() - 1; j >= 0; j--) {
     Zombie z = zombieLanes.get(j);
     if (rectRectHit(hurtBox.position.x, hurtBox.position.y, hurtBox.size.x, hurtBox.size.y, z.position.x, z.position.y, z.size.x, z.size.y)) {
       deployHurtBox();
        
        canMove = false;
        if (hurtBox.canHurt && !hasAttacked) {
          z.HP -= DMG;
          hasAttacked = true;
        }

        if (z.HP <= 0) {
          zombieLanes.remove(j);
        }
        break; // Stop checking other zombies 
     }
    }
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
  
  boolean rectRectHit(float r1x, float r1y, float r1w, float r1h, float r2x, float r2y, float r2w, float r2h) { // rectangles
    boolean overlapX = abs(r1x - r2x) <= (r1w / 2.0 + r2w / 2.0);
    boolean overlapY = abs(r1y - r2y) <= (r1h / 2.0 + r2h / 2.0);
    return overlapX && overlapY;
  }
}
