class Cannon {
  PVector position;
  PVector size;
  color col;
  
  Cannon (float x, float y) {
    position = new PVector(x, y);
    size = new PVector(30, 30);
    col = color(0, 0, 0);
  }
  
  void display() {
    noStroke();
    fill(col);
    ellipse(position.x, position.y, size.x, size.y);
  }
  
}
    
    
