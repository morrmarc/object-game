Tile[][] grid; // array of tiles

// tiles will fill out columns and then go down by rows

int rows = 6;
int cols = 4;

int tileSize = 60;
int selectBoxSize = 50;

// planning on having units correspond to a number/tile on the array

// all units will have a table, with a corresponding position relating to the grid

// units in the game
String[] units = {"Cannon", "Rusher"};

Cannon[][] cannons; // all cannons
Rusher[][] rushers;

// Selection boxes
Select_Box[] unitSelect; // bottom row that allows you to select units

String currentSelectedUnit; // string that shows current selected unit
String[] statusGrid = new String[cols]; // casts each row as being active (therefore allowing towers to activate)

boolean placeUnit = false; // checks if a unit is currently selected

// Zombies
// Zombies will be added to a arraylist and then spawned
ArrayList<Zombie> zombieLanes; // has to be this so they can overwrite/spawn on the same lane

// Waves
// wave amount of zombies
int waveAmount = 0;
int currentWave = 0;

void setup() {
  size(400, 400); 
  rectMode(CENTER);
  
  // GRID ======================================
  grid = new Tile[cols][rows];
  cannons = new Cannon[cols][rows];
  rushers = new Rusher[cols][rows];
  
  for(int y = 0; y < cols; y++) {
    for(int x = 0; x < rows; x++) {
      grid[y][x] = new Tile(50 + (x * tileSize), 100 + (y * tileSize), tileSize); // makes tile at grid x and y position and sets offset
    }
  }
  
  // MENU ======================================
  // SELECT BOXES  
  unitSelect = new Select_Box[units.length]; // row of currently selectable units
  
  for (int x = 0; x < units.length; x++) {
    unitSelect[x] = new Select_Box(50 + (x * selectBoxSize), 350, selectBoxSize, units[x]);
  }

  // ZOMBIES ===================================
  waveStart();
}


// checks if game is in first wave, wont spawn as much.
boolean isOnFirstWave = true;
int laneCap;
int randomRow;

void waveStart() {
  currentWave ++;
  // each wave we will have 1 big number of zombies that need to be spawned.
  // the game will go through each row/lane and divise the amount and spawn the zombies
  // each lane will have a zombie cap corresponding to the overall amount of zombies that have to be killed.
  if (isOnFirstWave) {
    waveAmount += random(3, 6);
    isOnFirstWave = false;
  } else {
    waveAmount += random(5, 8) * currentWave;
  }
  
  zombieLanes = new ArrayList<Zombie>();
  println("summoning", waveAmount, "zombies");
  
  // set each zombie x position in a table, then differentiate from those positions to prevent clumps
  float[] lanePosX = new float[cols];
  for (int x = 0; x < cols; x++) {
    lanePosX[x] = width + random(20, 80); // random x start position
  }
  
  // picks random row based
  for (int i = 0; i < waveAmount; i++) {
    randomRow = int(random(grid.length));
    zombieLanes.add(new Zombie(lanePosX[randomRow], grid[randomRow][0].position.y)); // spawn them further back so they dont all clump
    
    statusGrid[randomRow] = "active";
    println("at lane", randomRow);
    lanePosX[randomRow] += random(40, 20);
  }
}

void draw() {
 background(255);
 // grid
   for(int y = 0; y < cols; y++) {
     for(int x = 0; x < rows; x++) { 
       grid[y][x].display();  // loops through the array and displays each object
     }
   }
   
   for(int y = 0; y < cols; y++) {
     for(int x = 0; x < rows; x++) {  
       // made 2 loops because of layering
       if (cannons[y][x] != null) { // checking if theres a cannon
         cannons[y][x].display();
         
         if (statusGrid[y] != null && statusGrid[y] == "active") { // checks if zombies are in lane, makes it shoot
           cannons[y][x].shoot();
         }
       }
       
       if (rushers[y][x] != null) { // checking if theres a cannon
         rushers[y][x].display();
         
         if (statusGrid[y] != null && statusGrid[y] == "active") { // checks if zombies are in lane, makes it shoot
           rushers[y][x].move();
         }
       }
     }
   }
   
   for (int j = zombieLanes.size() - 1; j >= 0; j--) { // checking zombie array list
    Zombie z = zombieLanes.get(j);
    z.display();
    z.move();
    
    if (z.position.x <= width && z.position.x >= 0) {
     // find the lane that corresponds to the zombies position
     // have to change the zombies set written array position to what that would translate to as the grid
     int lane = round((z.position.y - 100) / float(tileSize)); // rounds position back to grid index
     if (statusGrid[lane] != null) {
       statusGrid[lane] = "active"; // now units only fire if an enemy is on the screen
       // still has the staggering/anti-clump
     }
    }
      
   }

  // menu
  for (int x = 0; x < units.length; x++) {
    unitSelect[x].display();
  }
  checkCollisions();
}

void mousePressed() {
  for(int y = 0; y < cols; y++) {
   for(int x = 0; x < rows; x++) {
      if (grid[y][x].isMouseOnTile()) { // mouse position auto rounds to tile position
        if (currentSelectedUnit == "Cannon") {
          cannons[y][x] = new Cannon(grid[y][x].position.x, grid[y][x].position.y);
          currentSelectedUnit = " ";
          placeUnit = true;
        }
        
        if (currentSelectedUnit == "Rusher") {
          rushers[y][x] = new Rusher(grid[y][x].position.x, grid[y][x].position.y);
          currentSelectedUnit = " ";
          placeUnit = true;
        }
        
        
       if (placeUnit) {
         for (int z = 0; z < units.length; z++) {
          unitSelect[z].isSelected = false;
         }
       }
      }
    }
  }
  for (int x = 0; x < units.length; x++) {
   unitSelect[x].isSelected = false;
   if (unitSelect[x].isMouseOnBox()) {
    unitSelect[x].isSelected = true;
    currentSelectedUnit = unitSelect[x].content; 
   }
  }

}


// check collisions
void checkCollisions() {
  for(int y = 0; y < cols; y++) {
   for(int x = 0; x < rows; x++) {
     // ZOMBIES ==========================================================
      
    for (int j = zombieLanes.size() - 1; j >= 0; j--) {
     Zombie z = zombieLanes.get(j); 
     Hurt_Box hb = z.hurtBox;
     
     if (cannons[y][x] != null) { 
       Cannon c = cannons[y][x];
     
       if (circleRectHit(c.position.x, c.position.y, c.size.x / 2.0, hb.position.x, hb.position.y, hb.size.x, hb.size.y)) {
          z.deployHurtBox();
          z.canMove = false;
          
          if (hb.canHurt && !z.hasAttacked) {
            c.HP -= z.DMG;
            z.hasAttacked = true;
            println(c.HP);
          }
  
          if (c.HP <= 0) {
            cannons[y][x] = null;
          }
          break; // Stop checking other zombies 
       }
     }
     
     if (rushers[y][x] != null) { 
       Rusher r = rushers[y][x];
     
       if (rectRectHit(hb.position.x, hb.position.y, hb.size.x, hb.size.y, r.position.x, r.position.y, r.size.x, r.size.y)) {
          z.deployHurtBox();
          z.canMove = false;
          
          if (hb.canHurt && !z.hasAttacked) {
            r.HP -= z.DMG;
            z.hasAttacked = true;
            println(r.HP, "rusher");
          }
  
          if (r.HP <= 0) {
            rushers[y][x] = null;
          }
          break; // Stop checking other zombies 
       }
     }
    }
     
     
     
    //CANNONS ==================================================
    if (cannons[y][x] != null) { 
     Cannon c = cannons[y][x];
     
     for (int i = c.cannonBalls.size() - 1; i >= 0; i--) {
       Cannon_Ball cb = c.cannonBalls.get(i); // getting cannon balls from cannon
       
       for (int j = zombieLanes.size() - 1; j >= 0; j--) {
         Zombie z = zombieLanes.get(j); 
         // check if each cannon ball has hit something
     
        if (circleRectHit(cb.position.x, cb.position.y, cb.size.x / 2.0, z.position.x, z.position.y, z.size.x, z.size.y)) {
          
          // Remove zombie from array and remove cannonball 
          c.cannonBalls.remove(i);
          z.HP -= c.DMG;
          println(z.HP);
          if (z.HP <= 0) {
            zombieLanes.remove(j);
          }
          break; // Stop checking other zombies for this cannonball
        }
       }
     }
    }
    //RUSHERS =================================================
    if (rushers[y][x] != null) {
      Rusher r = rushers[y][x];
      Hurt_Box hb = r.hurtBox;
      
      for (int j = zombieLanes.size() - 1; j >= 0; j--) {
       Zombie z = zombieLanes.get(j); 
       if (rectRectHit(hb.position.x, hb.position.y, hb.size.x, hb.size.y, z.position.x, z.position.y, z.size.x, z.size.y)) {
          r.deployHurtBox();
          
          r.canMove = false;
          if (hb.canHurt && !r.hasAttacked) {
            z.HP -= r.DMG;
            r.hasAttacked = true;
            println(z.HP);
          }

          if (z.HP <= 0) {
            zombieLanes.remove(j);
          }
          break; // Stop checking other zombies 
       }
      }
    }
   }
  }
}
   

// COLLISIONS =================================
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
