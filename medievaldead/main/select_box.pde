// boxes for selecting units, upgrades etc. 
class Select_Box {
  PVector position;
  PVector size;
  color col;
  String content; // determines what the content of the box is
  
  boolean isSelected; // visual for what box is selected
  
  PImage cannonBuy;
  PImage rusherBuy;
  PImage minerBuy;
  PImage toasterBuy;
  PImage playButtonImg;
  PImage retryButtonImg;
  PImage redX;
  
  Select_Box (float x, float y, float tempSize, String tempContent) { // box position is passed through, as well as its contents.
   position = new PVector(x, y);
   size = new PVector(tempSize, tempSize);
   col = color(255, 255, 255);
   content = tempContent;
   isSelected = false;
   
   cannonBuy = loadImage("animation/towers/cannon/cannonCost.png");
   rusherBuy = loadImage("animation/towers/rusher/rusherCost.png");
   toasterBuy = loadImage("animation/towers/electrictoaster/electrictoasterCost.png");
   minerBuy = loadImage("animation/towers/miners/minerCost.png");
   playButtonImg = loadImage("enviornment/playButton.png");
   retryButtonImg = loadImage("animation/retryButton.png");
   redX = loadImage("enviornment/xButton.png");

   cannonBuy.resize(int(size.x), int(size.y));
   rusherBuy.resize(int(size.x), int(size.y));  
   minerBuy.resize(int(size.x), int(size.y));
   toasterBuy.resize(int(size.x), int(size.y));
   playButtonImg.resize(80, 40);
   retryButtonImg.resize(80, 40);
   redX.resize(50, 50);
   if (content == "playButton") {
     size.x = 80;
     size.y = 40;
   }
   
   if (content == "retryButton") {
     size.x = 80;
     size.y = 40;
   }
  if (content == "tutorialStop") {
     size.x = 50;
     size.y = 50;
   }
  }
  
  void display(){
    rectMode(CENTER);
    stroke(0);
    noFill();
    
    if (content == "Cannon") {
     image(cannonBuy, position.x, position.y);
    } else if (content == "Rusher") {
      image(rusherBuy, position.x, position.y);
    } else if (content == "Miner") {
      image(minerBuy, position.x, position.y);
    } else if (content == "Toaster") {
      image(toasterBuy, position.x, position.y);
    } else if (content == "playButton") {
      image(playButtonImg, position.x, position.y);
    } else if (content == "retryButton") {
      image(retryButtonImg, position.x, position.y);
    } else if (content == "tutorialStop") {
      image(redX, position.x, position.y);
    }
    
    
    if (isMouseOnBox() && !isSelected) { // works the same as a tile
     rect(position.x, position.y, size.x, size.y);  
    }
    
    if (isSelected) {
      stroke(255, 0, 0);
      rect(position.x, position.y, size.x, size.y);
    }
    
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
