class Cannon {
  // Stationary. Shoots zombies in a lane.
  PVector position;
  PVector size;
  color col;
  ArrayList<Cannon_Ball> cannonBalls;
  
  int fireRate; // fire rate based off of milliseconds
  int lastShotTimer; // shows when the last shot was sent
  
  float HP;
  float DMG;
  
  Cannon (float x, float y) {
    position = new PVector(x, y);
    size = new PVector(30, 30);
    col = color(0, 0, 0);
    
    cannonBalls = new ArrayList<Cannon_Ball>();
    
    fireRate = 5000; // milliseconds / 5 seconds
    lastShotTimer = 0; // set as 0 initally
    
    HP = 10;
    DMG = 0;
  }
  
  void display() {
    noStroke();
    fill(col);
    ellipse(position.x, position.y, size.x, size.y);
    
    for (int i = cannonBalls.size() - 1; i >= 0; i--) { // makes all cannon balls in a list, keeps them at the cannon pos
      Cannon_Ball cannonBall = cannonBalls.get(i);
      cannonBall.activate();
      
      if (cannonBall.position.x > (width + 10)) {
        cannonBalls.remove(i);  // if the ball goes off screen
      }
    }
  }
  
  void shoot() {
    // sends out cannon balls 
    // check if enough time since last shot
    if (millis() - lastShotTimer >= fireRate) {
      cannonBalls.add(new Cannon_Ball(position));
      lastShotTimer = millis(); // sets last shot as time since current shot
    }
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
    speed = new PVector(1, 0);
  }
  
  void activate() {
    noStroke();
    fill(col);
    ellipse(position.x, position.y, size.x, size.y);
    
    position.add(speed);
  }
  
}
    
