Tile[][] grid; // array of tiles

// tiles will fill out columns and then go down by rows

int rows = 6;
int cols = 4;

int tileSize = 60;
int selectBoxSize = 50;

String[][] checkGrid = new String[cols][rows]; // checks if each position in the grid is holding something

// planning on having units correspond to a number/tile on the array

// all units will have a table, with a corresponding position relating to the grid

// units in the game
String[] units = {"Cannon", "Rusher"};

Cannon[][] cannons; // all cannons

// Selection boxes
Select_Box[] unitSelect; // bottom row that allows you to select units

String currentSelectedUnit; // string that shows current selected unit
         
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
}

void draw() {
 background(255);
 // grid
 for(int y = 0; y < cols; y++) {
   for(int x = 0; x < rows; x++) {
     grid[y][x].display();  // loops through the array and displays each object
     
     if (checkGrid[y][x] == "cannon") { // checking if theres a cannon
       cannons[y][x].display();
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
          checkGrid[y][x] = "cannon";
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
