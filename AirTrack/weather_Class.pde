class Weather {
  
  //FIELDS 
  String condition; //"snow", "rain", "storm"
  //int time;
  
  //CONSTRUCTOR 
  Weather (String c) {
    this.condition = c;
  }//end of constructor 
  
 
  //METHODS 
  void snowvals () { 
    for (int i = 0; i < 200; i++ ){
      snowPos[i] = new PVector (random(1, width), random(-150, 0));
      snowSize[i] = random(2, 5);
      snowSpeed[i] = random(0.5, 1.5);
    }
  }//end of method
  
  
  void snow() {
    if (this.condition.equals("snow")) {
      for (int i = 0; i < 200; i++) {
        fill(255);
        noStroke();
        circle (snowPos[i].x, snowPos[i].y, snowSize[i]);
    
        snowPos[i].x += random(-1,1);
        snowPos[i].y += snowSpeed[i];
      
        if (snowPos[i].y > height)
          snowPos[i].y = 0;
      }//end of for loop      
   }
  }//end of method
  

  void rainvals () { 
    for (int i = 0; i < 100; i++ ){
      rainPos[i] = new PVector (random(0, width), random(-300, 0));
      rainSize[i] = random(4, 20);
      rainSpeed[i] = random(4, 10);
    }
  }//end of method
  
  
  void rain() {
    if (this.condition.equals("rain") || this.condition.equals("storm")) {
    for (int i = 0; i < 100; i++) {
      stroke(0, 0, 255);
      strokeWeight(3);
      line(rainPos[i].x, rainPos[i].y, rainPos[i].x, rainPos[i].y + rainSize[i]);
    
      rainPos[i].y += rainSpeed[i];
      
      if (rainPos[i].y > height){
        rainPos[i].y = random(-100, 0);
        rainPos[i].x = random(0, width);
      }
     }//end of for loop
   }
  }//end of method
  
    
  void storm () {
    if (this.condition.equals("storm")) {
      float flash = random(0, 100);
      this.rain();
      
      if (flash < 5) {
        fill (255, 255, 255, 70);
        rect(0, 0, width, height);
      }//end of if

   }
  }//end of method
  
 
  
}//end of class
