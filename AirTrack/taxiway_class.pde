class Taxiway extends ObjectClass {
  
  //FIELDS
  float taxiwayWidth;
  float taxiwayLength;
  PVector startPoint, endPoint;
  
  //CONSTRUCTOR
    Taxiway (float centerX, float centerY, float rLength, float rotation, String name) {
    
    super(centerX, centerY, name);
    this.taxiwayLength = rLength;
    this.taxiwayWidth = 80;      //set for right now, but can be made user-adjustable
    this.rotation = rotation;
    this.startPoint = new PVector (centerX, centerY + this.taxiwayLength/2);
    this.endPoint = new PVector (centerX, centerY - this.taxiwayLength/2);

    addRect (0, 0, this.taxiwayWidth, this.taxiwayLength, color(100));
    addPolygon (color(255),  0,-22.5,  -15,-7.5,  -7.5,-7.5,  -7.5,22.5,  7.5,22.5,  7.5,-7.5,   15,-7.5); //arrow
  }
  
  
  //METHODS
    void updateTaxiway(float newLength) {
        
    this.taxiwayLength = newLength;

    this.startPoint = getAbsolutePosition(0, this.taxiwayLength/2);
    this.endPoint = getAbsolutePosition(0, -this.taxiwayLength/2);

    parts = new ArrayList<ShapePart>();

    
    addRect (0, 0, this.taxiwayWidth, this.taxiwayLength, color(100));
    addPolygon (color(255),  0,-22.5,  -15,-7.5,  -7.5,-7.5,  -7.5,22.5,  7.5,22.5,  7.5,-7.5,   15,-7.5); //arrow
    
  }//end of method 
  
  
  
  
  
  
  
  
  
  
  
  
  
}//end of class
