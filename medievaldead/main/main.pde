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

// Selection boxes
Select_Box[] unitSelect; // bottom row that allows you to select units

String currentSelectedUnit; // string that shows current selected unit


// Zombies
// Zombies will be added to a 2d array and then spawned
Zombie[][] zombieTable; 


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
  
  
  // ZOMBIES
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
  } else {
    waveAmount += random(5, 8) * currentWave;
  }
  
  zombieTable = new Zombie[cols][rows];
  
  if (isOnFirstWave) {  
    // picking 3 random rows at the start
    for (int i = waveAmount; i >= 0; i--) {
      randomRow = int(random(grid.length));
      float randomXStart = random(410, 500);
      print(randomXStart);
      zombieTable[randomRow][5] = new Zombie(randomXStart, 100 + (randomRow * tileSize)); // spawn them further back so they dont all clump
      println("made", waveAmount, i);
    }
    isOnFirstWave = false;
  }
}

void draw() {
 background(255);
 // grid
 for(int y = 0; y < cols; y++) {
   for(int x = 0; x < rows; x++) { 
     grid[y][x].display();  // loops through the array and displays each object
     
     if (cannons[y][x] != null) { // checking if theres a cannon
       cannons[y][x].display();
     }
     
     if (zombieTable[y][x] != null) {
       zombieTable[y][x].display();
       zombieTable[y][x].move();
     }
   }
 }
 
 // menu
  for (int x = 0; x < units.length; x++) {
    unitSelect[x].display();
  }
}

void mousePressed() {
  for(int y = 0; y < cols; y++) {
   for(int x = 0; x < rows; x++) {
      if (grid[y][x].isMouseOnTile()) { // mouse position auto rounds to tile position
        println(mouseX, ",", mouseY, "at", x, ",", y); 
        println(grid[y][x].position.x, grid[y][x].position.y);
        
        if (currentSelectedUnit == "Cannon") {
          cannons[y][x] = new Cannon(grid[y][x].position.x, grid[y][x].position.y);
          currentSelectedUnit = " ";
        }
      }
    }
  }
  
  for (int x = 0; x < units.length; x++) {
   if (unitSelect[x].isMouseOnBox()) {
    currentSelectedUnit = unitSelect[x].content; 
    println(unitSelect[x].content);
   }
  }
}
