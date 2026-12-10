class King_Zombie { 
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
  
  PImage zombieImg;
  PImage[] zombieWalk;
  int walkFrame;
  
  boolean isWalking;
  
  King_Zombie (float tempX, float tempY) {
   // normal zombies will slightly differ in speed
   position = new PVector(tempX, tempY);
   size = new PVector(40, 40);
   walkSpeed = new PVector(random(-0.06, -0.04), 0);
   col = color(68, 165, 62);
   
   HP = 30;
   DMG = 5;
   
   fireRate = 3500; // 3.5 seconds
   atkDuration = 150;
   lastAttackTimer = millis();
   
   hurtBox = new Hurt_Box(position.x - 15, position.y, 10, size.y);
   canMove = true;
   hasAttacked = false;
   
   // Animation
   zombieImg = loadImage("animation/zombies/king/zombking.png");
   zombieWalk = new PImage[2];
   zombieImg.resize(int(size.x + 10), int(size.y + 10));
   for (int i = 0; i < zombieWalk.length; i++) {
     zombieWalk[i] = loadImage("animation/zombies/king/zombking" + (i + 1) + ".png");
     zombieWalk[i].resize(int(size.x + 10), int(size.y + 10));
   }
  }
  
  void checkCollisions() { // sets if the zombie has a target or not, changed this function to object so that it is individual
   canMove = true;
   for (int j = cannons.size() - 1; j >= 0; j--) {
     Cannon c = cannons.get(j);
   
     if (rectRectHit(hurtBox.position.x, hurtBox.position.y, hurtBox.size.x, hurtBox.size.y, c.position.x, c.position.y, c.size.x, c.size.y)) {
        deployHurtBox();
        canMove = false;

        if (hurtBox.canHurt && !hasAttacked) {
          c.HP -= DMG;
          hasAttacked = true;
        }

        if (c.HP <= 0) {
          cannons.remove(j);
        }
        break; // Stop checking other zombies 
     } 
   }
   
  for (int j = rushers.size() - 1; j >= 0; j--) {
     Rusher r = rushers.get(j);

     if (rectRectHit(hurtBox.position.x, hurtBox.position.y, hurtBox.size.x, hurtBox.size.y, r.position.x, r.position.y, r.size.x, r.size.y)) {
        deployHurtBox();
        canMove = false;
        
        if (hurtBox.canHurt && !hasAttacked) {
          r.HP -= DMG;
          hasAttacked = true;
        }

        if (r.HP <= 0) {
          rushers.remove(j);
        }
        break;
     }
   }
  }
  
  void move() {
    // zombies will move based on their walkspeed to the left.
    if (canMove) {
      isWalking = true;
      position.add(walkSpeed);
      hurtBox.position.add(walkSpeed);
    } else {
      isWalking = false;
    }
    
    if (position.x < 10) {
      castleHP -= DMG;
      int lane = round((position.y - 125) / float(tileSize));
      statusGrid[lane] --;
      zombieLanes.remove(this);
      if (castleHP <= 0) {
       gameState = 2; 
      }
      println(castleHP);
    }
  }
  
  void display() {
    rectMode(CENTER);
    noStroke();
    fill(col, 0);
    rect(position.x, position.y, size.x, size.y);
    hurtBox.display();
    if (frameCount % 10 == 0) {
      walkFrame = (walkFrame + 1) % zombieWalk.length;
    }
    
    pushMatrix();
    if (isWalking) {
       image(zombieWalk[walkFrame], position.x, position.y);
    } else { 
     image(zombieImg, position.x, position.y);
    }
    popMatrix();
  }
  
  void deployHurtBox() {
    // hurt box appears that damages any zombies in its path.
    // triggers every 3 seconds
    if (!hurtBox.canHurt && millis() - lastAttackTimer >= fireRate) {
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
  
  boolean circleRectHit(float cx, float cy, float r, float rx, float ry, float rw, float rh) { // circle hitting square (cannon balls)
    float closestX = constrain(cx, rx - rw / 2.0, rx + rw / 2.0);
    float closestY = constrain(cy, ry - rh / 2.0, ry + rh / 2.0);
    return dist(cx, cy, closestX, closestY) <= r;
  }
  
  
  boolean rectRectHit(float r1x, float r1y, float r1w, float r1h, float r2x, float r2y, float r2w, float r2h) { // rectangles
    boolean overlapX = abs(r1x - r2x) <= (r1w / 2.0 + r2w / 2.0);
    boolean overlapY = abs(r1y - r2y) <= (r1h / 2.0 + r2h / 2.0);
    return overlapX && overlapY;
  }
}
    
