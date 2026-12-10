class Tile {
  PVector position;
  PVector size;
  color col;
  boolean tileOdd;
  
  Tile (float x, float y, float tempSize, boolean odd) { // tile position is passed through
   position = new PVector(x, y);
   size = new PVector(tempSize, tempSize);
   tileOdd = odd;
   if (odd) {
     col = color(100, 100, 100);
   } else {
     col = color(120, 120, 120);
   }
  }
  
  void display(){
    rectMode(CENTER);
    noStroke();
    fill(col);
    rect(position.x, position.y, size.x, size.y); // drawing every tile
    
    if(isMouseOnTile()) { // if the mouse is on a tile, make it visible to select
      stroke(0);
      rect(position.x, position.y, size.x - 10, size.y - 10);
    }
  }
  
  boolean isMouseOnTile(){ // checks if mouse is on tile
   if(mouseX > position.x - size.x/2 && mouseX < position.x + size.x/2 && mouseY > position.y - size.y/2 && mouseY < position.y + size.y/2){
     return true;
   }
   else {
     return false;
   }
  }
}
