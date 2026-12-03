class Tile {
  PVector position;
  PVector size;
  color col;
  
  Tile (float x, float y, float tempSize) { // tile position is passed through
   position = new PVector(x, y);
   size = new PVector(tempSize, tempSize);
   col = color(255, 255, 255);
  }
  
  void display(){
    rectMode(CENTER);
    stroke(0);
    fill(col);
    rect(position.x, position.y, size.x, size.y); // drawing every tile
    
    if(isMouseOnTile()) { // if the mouse is on a tile, make it visible to select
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
