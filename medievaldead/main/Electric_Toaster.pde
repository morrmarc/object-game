class Electric_Toaster {
  // Stationary. Electrocutes multiple zombies in a lane.
  PVector position;
  PVector size;
  ArrayList<Lightning_Bolt> bolts;
  
  int fireRate; // fire rate based off of milliseconds
  int lastShotTimer; // shows when the last shot was sent
  int cost;
  
  float HP;
  float DMG;
  
  PImage toasterImg;
  PImage toasterChargeImg; 
  
  boolean isCharging; // for animation
  
  float timeSinceShot; // for animating the loading animation
  float loadTime;
  
  Electric_Toaster(float tempX, float tempY) {
    position = new PVector(tempX, tempY);
    size = new PVector(55, 55);
    
    bolts = new ArrayList<Lightning_Bolt>();
    
    fireRate = 10000; // slow fire rate for more powerful weapon
    lastShotTimer = 0; 
    loadTime = 500; // fires instantly because its electric
    
    
  
}

class Lightning_Bolt {
  
  
  
  
}
