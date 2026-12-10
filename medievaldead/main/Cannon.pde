class Cannon {
  // Stationary. Shoots zombies in a lane.
  PVector position;
  PVector size;
  color col;
  ArrayList<Cannon_Ball> cannonBalls;
  
  int fireRate; // fire rate based off of milliseconds
  int lastShotTimer; // shows when the last shot was sent
  int cost;
  
  float HP;
  float DMG;
  
  PImage cannonImg;
  PImage cannonLoadImg; 
  
  boolean isLoading; // for animation
  
  float timeSinceShot; // for animating the loading animation
  float loadTime;
  
  Cannon (float x, float y) {
    position = new PVector(x, y);
    size = new PVector(55, 55);
    col = color(0, 0, 0);
    
    cannonBalls = new ArrayList<Cannon_Ball>();
    
    fireRate = 5000; // milliseconds / 5 seconds
    lastShotTimer = 0; // set as 0 initally
    loadTime = 1000;
    
    HP = 10;
    DMG = 3;
    cost = 25;
    
    cannonImg = loadImage("animation/towers/cannon/cannon.png");
    cannonImg.resize(int(size.x), int(size.y));
    cannonLoadImg = loadImage("animation/towers/cannon/cannon1.png");
    cannonLoadImg.resize(int(size.x), int(size.y));
    
    imageMode(CENTER);
    isLoading = false;
  }
  
  void checkCollisions() {
   for (int i = cannonBalls.size() - 1; i >= 0; i--) {
     Cannon_Ball cb = cannonBalls.get(i); // getting cannon balls from cannon
     
     for (int j = zombieLanes.size() - 1; j >= 0; j--) {
       Zombie z = zombieLanes.get(j); 
       // check if each cannon ball has hit something
   
      if (circleRectHit(cb.position.x, cb.position.y, cb.size.x / 2.0, z.position.x, z.position.y, z.size.x, z.size.y)) {
        
        // Remove zombie from array and remove cannonball 
        cannonBalls.remove(i);
        z.HP -= DMG;
        if (z.HP <= 0) {
          int lane = round((z.position.y - 125) / float(tileSize)); // finds the lane of dead zombie
          zombieLanes.remove(j);
          statusGrid[lane] --;
          println(zombieLanes.size());
        }
        break; // Stop checking other zombies for this cannonball
      }
     }
   }
  }
  
  void display() {
    noStroke();
    fill(col);
    //ellipse(position.x, position.y, size.x, size.y);
    if (!isLoading) { 
      image(cannonImg, position.x, position.y);
    } else { 
      image(cannonLoadImg, position.x, position.y);
    }
    for (int i = cannonBalls.size() - 1; i >= 0; i--) { // makes all cannon balls in a list, keeps them at the cannon pos
      Cannon_Ball cannonBall = cannonBalls.get(i);
      cannonBall.activate();
      
      if (cannonBall.position.x > (width + 10)) {
        cannonBalls.remove(i);  // if the ball goes off screen
      }
    }
  }
  
  void shoot() {
    timeSinceShot = millis() - lastShotTimer;
    // sends out cannon balls 
    // check if enough time since last shot
    if (timeSinceShot >= fireRate) { // fire the cannon
      cannonBalls.add(new Cannon_Ball(position));
      lastShotTimer = millis(); // sets last shot as time since current shot
      isLoading = false;
    } else if (timeSinceShot >= fireRate - loadTime) { // if the time since shot is greater then how long it takes to reload
      isLoading = true;
    } else {
      isLoading = false; // if nothing else happens
    }
  }

  boolean circleRectHit(float cx, float cy, float r, float rx, float ry, float rw, float rh) { // circle hitting square (cannon balls)
    float closestX = constrain(cx, rx - rw / 2.0, rx + rw / 2.0);
    float closestY = constrain(cy, ry - rh / 2.0, ry + rh / 2.0);
    return dist(cx, cy, closestX, closestY) <= r;
  }
}


class Cannon_Ball {
  PVector position;
  PVector size;
  color col;
  PVector speed;
  
  Cannon_Ball (PVector tempPos) {
    position = new PVector(tempPos.x, tempPos.y);
    size = new PVector(10, 10);
    col = color(0, 0, 0);
    speed = new PVector(2, 0);
  }
  
  void activate() {
    noStroke();
    fill(col);
    ellipse(position.x, position.y, size.x, size.y);
    
    position.add(speed);
  }
  
}
    
