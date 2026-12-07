// boxes for selecting units, upgrades etc. 
class Select_Box {
  PVector position;
  PVector size;
  color col;
  String content; // determines what the content of the box is
  
  boolean isSelected; // visual for what box is selected
  
  Select_Box (float x, float y, float tempSize, String tempContent) { // box position is passed through, as well as its contents.
   position = new PVector(x, y);
   size = new PVector(tempSize, tempSize);
   col = color(255, 255, 255);
   content = tempContent;
   isSelected = false;
  }
  
  void display(){
    rectMode(CENTER);
    stroke(0);
    fill(col);
    rect(position.x, position.y, size.x, size.y);
    
    if (isMouseOnBox() && !isSelected) { // works the same as a tile
      rect(position.x, position.y, size.x - 10, size.y - 10);
    }
    
    if (isSelected) {
      stroke(255, 0, 0);
      rect(position.x, position.y, size.x - 10, size.y - 10);
    }
    
    // shows text of unit type
    textAlign(CENTER);
    textSize(10);
    fill(0);
    text(content, position.x, position.y);
  }
  
  
  boolean isMouseOnBox(){
   if(mouseX > position.x - size.x/2 && mouseX < position.x + size.x/2 && mouseY > position.y - size.y/2 && mouseY < position.y + size.y/2){
     return true;
   }
   else {
     return false;
   }
  }
}
