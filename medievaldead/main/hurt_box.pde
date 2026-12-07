class Hurt_Box {
  // streamlined to work with many towers/enemies
  PVector position;
  PVector size;
  color col;
  boolean canHurt = true;
  
  Hurt_Box (float posX, float posY, float sizeX, float sizeY) {
    position = new PVector(posX, posY);
    size = new PVector(sizeX, sizeY);
    col = color(255, 0, 0, 100);
  }
  
  void display() {
    rectMode(CENTER);
    noStroke();
    if (canHurt) { 
      col = color(255, 0, 0, 100);
    } else {
      col = color(0, 255, 0, 100);
    }
    
    fill(col);
    rect(position.x, position.y, size.x, size.y); // hurt box 
  }
}
