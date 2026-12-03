Tile[][] grid; // array of tiles

// tiles will fill out columns and then go down by rows

int rows = 6;
int cols = 4;

int tileSize = 60;

String[][] checkGrid = new String[cols][rows]; // checks if each position in the grid is holding something

// planning on having units correspond to a number/tile on the array

// all units will have a table, with a corresponding position relating to the grid

Cannon[][] cannons; // all cannons

         
void setup() {
  size(400, 400); 
  rectMode(CENTER);
  grid = new Tile[cols][rows];
  cannons = new Cannon[cols][rows];
  for(int y = 0; y < cols; y++) {
    for(int x = 0; x < rows; x++) {
      grid[y][x] = new Tile(55 + (x * tileSize), 100 + (y * tileSize), tileSize); // makes tile at grid x and y position and sets offset
    }
  }
}

void draw() {
 background(255);
 for(int y = 0; y < cols; y++) {
   for(int x = 0; x < rows; x++) {
     grid[y][x].display();  // loops through the array and displays each object
     
     if (checkGrid[y][x] == "cannon") { // checking if theres a cannon
       cannons[y][x].display();
     }
   }
 }
}

void mousePressed() {
  for(int y = 0; y < cols; y++) {
   for(int x = 0; x < rows; x++) {
      if (grid[y][x].isMouseOnTile()) { // mouse position auto rounds to tile position
        println(mouseX, ",", mouseY, "at", x, ",", y); 
        println(grid[y][x].position.x, grid[y][x].position.y);
        cannons[y][x] = new Cannon(grid[y][x].position.x, grid[y][x].position.y);
        checkGrid[y][x] = "cannon";
      }
   }
  }
}
