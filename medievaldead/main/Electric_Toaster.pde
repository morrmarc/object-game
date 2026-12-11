class Electric_Toaster {
  // Stationary. Electrocutes multiple zombies in a lane.
  PVector position;
  PVector size;
  
  int fireRate; // fire rate based off of milliseconds
  int lastShotTimer; // shows when the last shot was sent
  int cost;
  
  float HP;
  float DMG;
  
  PImage toasterImg;
  PImage toasterChargeImg; 
  
  PImage bolt;
  
  boolean isCharging; // for animation
  
  float timeSinceShot; // for animating the loading animation
  float loadTime;
  
  Hurt_Box hurtBox;
  
  Electric_Toaster(float tempX, float tempY) {
    position = new PVector(tempX, tempY);
    size = new PVector(55, 55);
     
    fireRate = 10000; // slow fire rate for more powerful weapon
    lastShotTimer = 0; 
    loadTime = 500; // fires instantly because its electric
    
    HP = 15;
    DMG = 7;
    cost = 100;
    
    imageMode(CENTER);
    toasterImg = loadImage("animation/towers/electrictoaster/electrictoaster.png");
    toasterImg.resize(int(size.x), int(size.y));
    toasterChargeImg = loadImage("animation/towers/electrictoaster/electrictoaster.png");
    toasterChargeImg.resize(int(size.x), int(size.y));
    
    bolt = loadImage("animation/towers/electrictoaster/electricity.png");
    
    hurtBox = new Hurt_Box(position.x + 150, position.y, 300, 45);
    hurtBox.canHurt = false;
    bolt.resize(int(hurtBox.size.x), int(hurtBox.size.y));
  }
  
  void checkCollisions() {
    for (int j = zombieLanes.size() - 1; j >= 0; j--) {
     Zombie z = zombieLanes.get(j);
     if (rectRectHit(hurtBox.position.x, hurtBox.position.y, hurtBox.size.x, hurtBox.size.y, z.position.x, z.position.y, z.size.x, z.size.y)) {
        if (z.position.x < 380) {
          if (hurtBox.canHurt) {
            z.HP -= DMG;
          }
  
          if (z.HP <= 0) {
            int lane = round((z.position.y - 125) / float(tileSize));
            zombieLanes.remove(j);
            statusGrid[lane] --;
          }
          break; // Stop checking other zombies 
        }
     }
    }
  } 
  
  
  void display() {
    if (!isCharging) {
      image(toasterImg, position.x, position.y);
    } else {
      image(toasterChargeImg, position.x, position.y);
      image(bolt, hurtBox.position.x, hurtBox.position.y);
    }
  }
  
  void shoot() {
    // will quickly produce a hurt box which spans down the lane and does damage.
     timeSinceShot = millis() - lastShotTimer;
    // sends out cannon balls 
    // check if enough time since last shot
    if (timeSinceShot >= fireRate) { // fire the cannon
      hurtBox.canHurt = true;
      lastShotTimer = millis(); // sets last shot as time since current shot
      isCharging = true;
    } else if (timeSinceShot >= fireRate - loadTime) { // if the time since shot is greater then how long it takes to reload
      isCharging = false;
      hurtBox.canHurt = false;
    } else {
      isCharging = true; // if nothing else happens
      hurtBox.canHurt = false;
    }
  }
        
  boolean rectRectHit(float r1x, float r1y, float r1w, float r1h, float r2x, float r2y, float r2w, float r2h) { // rectangles
    boolean overlapX = abs(r1x - r2x) <= (r1w / 2.0 + r2w / 2.0);
    boolean overlapY = abs(r1y - r2y) <= (r1h / 2.0 + r2h / 2.0);
    return overlapX && overlapY;
  }
}
