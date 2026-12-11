// WELCOME TO MEDIEVAL ZOMBIES!
// SPAWN MINERS TO GET MORE MONEY
// MANAGE YOUR TOWERS AGAINST THE ZOMBIES AND DONT LET THEM GET THROUGH


import processing.sound.*;

int gameState = 0;

Tile[][] grid; // array of tiles

// tiles will fill out columns and then go down by rows

int rows = 6;
int cols = 4;

int tileSize = 55;
int selectBoxSize = 55;

boolean[][] towerGrid = new boolean[cols][rows];  // checks for an availiable space
// planning on having units correspond to a number/tile on the array

int castleHP = 20;

// all units will have a table, with a corresponding position relating to the grid

// units in the game
String[] units = {"Cannon", "Rusher", "Toaster", "Miner"};

ArrayList<Cannon> cannons; // all cannons
ArrayList<Rusher> rushers;
ArrayList<Electric_Toaster> toasters;

// Selection boxes
Select_Box[] unitSelect; // bottom row that allows you to select units

String currentSelectedUnit; // string that shows current selected unit
int[] statusGrid = new int[cols]; // casts each row as being active (therefore allowing towers to activate)

boolean placeUnit = false; // checks if a unit is currently selected

// Money
int money = 25; // starts out with 25
int minerAmount = 1;
float mineRate = 8000; // 8 seconds to start
int lastMinedTimer; // cooldown


// Zombies
// Zombies will be added to a arraylist and then spawned
ArrayList<Zombie> zombieLanes; // has to be this so they can overwrite/spawn on the same lane

// Waves
boolean startWaves = true;
boolean haveStartedWaves = false;;
// wave amount of zombies
int waveAmount = 0;
int currentWave = 0;

ArrayList<Wave_Flag> waveFlags;

// Leveling
int currentLevel = 1;


// ART AND ASSETS
PImage BG;
PImage logoImg;
PImage playButtonImg;
Select_Box playButton;

PImage retryButtonImg;
Select_Box retryButton;

PImage moneySymbol;
PImage minerSymbol;

PImage tutorial;
PImage redX;

Select_Box tutorialStop;

PImage[] hearts;
int heartFrame;

// MUSIC
SoundFile track01;
SoundFile track02;
SoundFile endTrack;

SoundFile[] playlist = new SoundFile[3];
int currentSong = 0;
float musicTimer = 0; // song transitions


void setup() {
  size(400, 400); 
  rectMode(CENTER);
  imageMode(CENTER);
  textAlign(CENTER);
  
  // GRID ======================================
  grid = new Tile[cols][rows];
  cannons = new ArrayList<Cannon>();
  rushers = new ArrayList<Rusher>();
  toasters = new ArrayList<Electric_Toaster>();
  zombieLanes = new ArrayList<Zombie>();
  
  for(int y = 0; y < cols; y++) {
    for(int x = 0; x < rows; x++) {
      boolean colorOdds; // making the grid colors alternate
      colorOdds = (x + y) % 2 != 0; // checks if both of the grid indexes are divisible by zero
      grid[y][x] = new Tile(40 + (x * tileSize), 125 + (y * tileSize), tileSize, colorOdds); // makes tile at grid x and y position and sets offset
    }
  }
  
  // MENU ======================================
  waveFlags = new ArrayList<Wave_Flag>();
  
  lastMinedTimer = millis();
  
  // SELECT BOXES  
  unitSelect = new Select_Box[units.length]; // row of currently selectable units
  
  for (int x = 0; x < units.length; x++) {
    unitSelect[x] = new Select_Box(50 + (x * selectBoxSize), 350, selectBoxSize, units[x]);
  }
  
  // ART ========================================
  BG = loadImage("enviornment/field.png");
  BG.resize(400, 400);
  logoImg = loadImage("enviornment/logo.png");
  logoImg.resize(350, 300);
  playButton = new Select_Box(float(width/2), float(340), 1, "playButton");
  
  retryButtonImg = loadImage("animation/retryButton.png");
  retryButtonImg.resize(200, 100);
  retryButton = new Select_Box(float(width/2), float(height/2), 1, "retryButton");
  
  moneySymbol = loadImage("animation/moneySymbol.png");
  
  moneySymbol.resize(40, 40);
  minerSymbol = loadImage("animation/towers/miners/miner.png");
  minerSymbol.resize(40, 40);
  
  tutorial = loadImage("animation/minerequalsmoney.png");
  tutorial.resize(200, 100);
  redX = loadImage("enviornment/xButton.png");
  redX.resize(50, 50);
  tutorialStop = new Select_Box(100, 140, 1, "tutorialStop");
  
   hearts = new PImage[3];
  for (int i = 0; i < hearts.length; i++) {
   hearts[i] = loadImage("animation/healthheart/heartfull" + (i + 1) + ".png");
   hearts[i].resize(40, 40);
  }
  
  // MUSIC I made it myself
  track01 = new SoundFile(this, "music/purpose.wav");
  track02 = new SoundFile(this, "music/ambiencenight.wav");
  endTrack = new SoundFile(this, "music/finalwave.wav");
  
  track01.amp(0.4);
  track02.amp(0.4);
  endTrack.amp(0.4);
  
  playlist[0] = track01;
  playlist[1] = track02;
  playlist[2] = endTrack;

  startMusic();
}


void startMusic() {
  if (playlist[currentSong].isPlaying()) {
   playlist[currentSong].stop(); // stops a song if its already playing
  }
 currentSong = int(random(playlist.length));
 playlist[currentSong].play();
 musicTimer = millis();
}

// checks if game is in first wave, wont spawn as much.
boolean isOnFirstWave = true;
int laneCap;
int randomRow;

void resetForLevel() {
  currentLevel ++;
  currentWave = 0;
  waveAmount = 0;
  money = 25;
  minerAmount = 0;
  castleHP = 20;
  //removing all towers
  zombieLanes.clear();
  
  cannons.clear();

  rushers.clear();
}

void waveStart() {
  println(startWaves);
  if (startWaves && currentLevel < 6) {
    zombieLanes.clear();
    haveStartedWaves = true;
    currentWave ++;
    
    for (int i = 0; i < currentWave; i++) {
      waveFlags.add(new Wave_Flag(300 + (30*i)));
    }
    
    if (currentWave == 6) {
      resetForLevel();
    }
    // each wave we will have 1 big number of zombies that need to be spawned.
    // the game will go through each row/lane and divise the amount and spawn the zombies
    // each lane will have a zombie cap corresponding to the overall amount of zombies that have to be killed.
    if (isOnFirstWave) {
      waveAmount = int(random(2, 3)) + currentLevel; // 1 for boost
      isOnFirstWave = false;
    } else {
      waveAmount = round(waveAmount / 2);
      waveAmount += round(random(3, 6) * currentWave / 2) + currentLevel;
    }
    
    println("summoning", waveAmount, "zombies.", "wave:", currentWave);
    
    // set each zombie x position in a table, then differentiate from those positions to prevent clumps
    float[] lanePosX = new float[cols];
    for (int x = 0; x < cols; x++) {
      lanePosX[x] = width + random(20, 80); // random x start position
    }
    
    // picks random row based
    for (int i = 0; i < waveAmount; i++) {
      randomRow = int(random(grid.length));
      zombieLanes.add(new Zombie(lanePosX[randomRow], grid[randomRow][0].position.y)); // spawn them further back so they dont all clump
      lanePosX[randomRow] += random(40, 20);
    }
  }
}

void moneyCycle() {
  if (minerAmount > 0) {
    if (millis() - lastMinedTimer >= mineRate) { // waiting to aquire money
      lastMinedTimer = millis();

      money += (random(16, 24) * (minerAmount / 3.6));
    }
  }
}


void draw() {
 background(255);
 image(BG, width/2, height/2); // background
 
 if (gameState == 0) {
   image(logoImg, width/2, height/2);
   playButton.display();
 }
  if (gameState == 2) {
    retryButton.display();
  }

 if (gameState == 4) {
   image(tutorial, width/2, height/2);
   tutorialStop.display();
 }
 
 if (gameState == 1) {
   noStroke();
   fill(0, 0, 0, 200);
   rect(340, 30, 80, 30);
   image(moneySymbol, 310, 30);
   textSize(30);
   fill(130, 211, 34);
   text(money, 360, 40);
   noFill();
   
   image(minerSymbol, 40, 30);
   fill(255);
   text("= " + minerAmount, 90, 40);
   
   image(hearts[heartFrame], width/2, 40); 
   
   if (castleHP >= 18) {
     heartFrame = 0;
   } else if (castleHP < 18 && castleHP >= 10) {
     heartFrame = 1;
   } else if (castleHP < 10 && castleHP > 0) {
     heartFrame = 2;
   }
   
   // grid
     for(int y = 0; y < cols; y++) {
       for(int x = 0; x < rows; x++) { 
         grid[y][x].display();  // loops through the array and displays each object
       }
     }
     
     for (int j = cannons.size() - 1; j >= 0; j--) {
      Cannon c = cannons.get(j);
      c.checkCollisions();
      c.display();
           
      int lane = round((c.position.y - 125) / float(tileSize)); // finds y that is active, rounds position back to grid index
      if (lane >= 0 && lane < statusGrid.length) {
        if (statusGrid[lane] > 0) { // checks if zombies are in lane, makes it shoot
         c.shoot();
        }
      }
     }
     
    for (int j = rushers.size() - 1; j >= 0; j--) {
      Rusher r = rushers.get(j);
      r.checkCollisions();
      r.display();
      
      if (r.position.x > width) {
        rushers.remove(j);
      }
       
      int lane = round((r.position.y - 125) / float(tileSize)); // finds y that is active, rounds position back to grid index 
        if (lane >= 0 && lane < statusGrid.length) {
        if (statusGrid[lane] > 0) {
           r.move();
           println("lane", lane, statusGrid[lane]);
         }
      }
     }
     
    for (int j = toasters.size() - 1; j >= 0; j--) {
       Electric_Toaster et = toasters.get(j); 
       et.checkCollisions();
       et.display();
       int lane = round((et.position.y - 125) / float(tileSize)); // finds y that is active, rounds position back to grid index
      if (lane >= 0 && lane < statusGrid.length) {
        if (statusGrid[lane] > 0) { // checks if zombies are in lane, makes it shoot
         et.shoot();
        }
      }
    }

     
     for (int j = zombieLanes.size() - 1; j >= 0; j--) { // checking zombie array list
      Zombie z = zombieLanes.get(j);
      z.checkCollisions();
      z.display();
      z.move();
      
      if (z.position.x < 390 && z.position.x > 0) {
       // find the lane that corresponds to the zombies position
       // have to change the zombies set written array position to what that would translate to as the grid
       int lane = round((z.position.y - 125) / float(tileSize)); // rounds position back to grid index
       if (lane >= 0 && lane < statusGrid.length && statusGrid[lane] == 0) {
         statusGrid[lane] = 1; // now units only fire if an enemy is on the screen
         // still has the staggering/anti-clump
       } 
      } 
     }
     

     
    // menu
    for (int x = 0; x < units.length; x++) {
      unitSelect[x].display();
    }
    
    for (int i = waveFlags.size() - 1; i >= 0; i--) {
     Wave_Flag wf = waveFlags.get(i);
     wf.display(); 
    }
    

       // starting waves
   if (zombieLanes.size() <= 0 && startWaves) {
    println("last zombie died.");
    waveStart(); 
   }
 }
 moneyCycle();
 // constant music
 if (millis() - musicTimer > 1000 && !playlist[currentSong].isPlaying()) {  // songs were playing at the same time so i had them delay by a second
   startMusic();
 }
}

void placeUnitFunc(float x, float y) {
  if (currentSelectedUnit == "Cannon" && money >= 25) { // hardcoded prices !!
    cannons.add(new Cannon(x, y));
    currentSelectedUnit = " ";
    placeUnit = true;
    money -= 25;
  }
  if (currentSelectedUnit == "Rusher" && money >= 15) {
    rushers.add(new Rusher(x, y));
    currentSelectedUnit = " ";
    placeUnit = true;
    money -= 15;
  }
  if (currentSelectedUnit == "Toaster" && money >= 100) {
    toasters.add(new Electric_Toaster(x, y));
    currentSelectedUnit = " ";
    placeUnit = true;
    money -= 100;
  }
}


void mousePressed() {
  if (gameState == 1) {
    for(int y = 0; y < cols; y++) {
     for(int x = 0; x < rows; x++) {
        if (grid[y][x].isMouseOnTile()) { // mouse position auto rounds to tile position
            if (towerGrid[y][x] == false) {
              placeUnitFunc(grid[y][x].position.x, grid[y][x].position.y);
              towerGrid[y][x] = true;
            }
          }
          
         if (placeUnit) {
           for (int z = 0; z < units.length; z++) {
            unitSelect[z].isSelected = false;
           }
         }
      }
    }
    for (int x = 0; x < units.length; x++) {
     unitSelect[x].isSelected = false;
     if (unitSelect[x].isMouseOnBox()) {
      unitSelect[x].isSelected = true;
      currentSelectedUnit = unitSelect[x].content; 
      
      if (currentSelectedUnit == "Miner" && money >= 15) {
        currentSelectedUnit = " ";
        placeUnit = true;
        minerAmount += 1;
        money -= 15;
      }
     }
    }
  }
  if (playButton.isMouseOnBox()) {
    if (gameState == 0) {
      gameState = 4;
    }
  }
  if (retryButton.isMouseOnBox()) {
    if (gameState == 2) {
      gameState = 1;
      waveStart();
      currentLevel = 0;
      resetForLevel();
    }
  }
  if (tutorialStop.isMouseOnBox()) {
    if (gameState == 4) {
      gameState = 1;
    }
  }
}
