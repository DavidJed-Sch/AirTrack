class Dock extends ObjectClass {
  
   //FIELDS 
  int peopleWaiting = 0;
  int capactiy = 400;
  Plane dockedPlane = null;
  PVector gatePoint;
  
  //CONSTRUCTOR
  Dock (float centerX, float centerY,String name) {   
    super(centerX, centerY, name);
     
   //drawing docks <-- for right now these are the same for each airport 
   addRect (0, 0, 200, 150, color(60));
   addPolygon (color(255),  0,-22.5,  -15,-7.5,  -7.5,-7.5,  -7.5,22.5,  7.5,22.5,  7.5,-7.5,   15,-7.5); //arrow
  }//end of method 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
}//end of class
