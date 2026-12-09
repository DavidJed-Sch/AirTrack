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
    updateTaxiwayEndpoints();

    addRect (0, 0, this.taxiwayWidth, this.taxiwayLength, color(100));
    addPolygon (color(255),  0,-22.5,  -15,-7.5,  -7.5,-7.5,  -7.5,22.5,  7.5,22.5,  7.5,-7.5,   15,-7.5); //arrow
  }
  
  
  //METHODS
    void updateTaxiway(float newLength) {
        
      this.taxiwayLength = newLength;

      this.updateTaxiwayEndpoints();
      parts = new ArrayList<ShapePart>();

      addRect (0, 0, this.taxiwayWidth, this.taxiwayLength, color(100));
      addPolygon (color(255),  0,-22.5,  -15,-7.5,  -7.5,-7.5,  -7.5,22.5,  7.5,22.5,  7.5,-7.5,   15,-7.5); //arrow
  }//end of method 
  
  
  //updates taxiway endpoints
  void updateTaxiwayEndpoints() {
    PVector newStart = getAbsolutePosition(0, taxiwayLength / 2);
    PVector newEnd = getAbsolutePosition(0, -taxiwayLength / 2);

    if (startPoint == null) {
        startPoint = new PVector(newStart.x, newStart.y);
        endPoint = new PVector(newEnd.x, newEnd.y);
    }
    else {
        startPoint.set(newStart.x, newStart.y);
        endPoint.set(newEnd.x, newEnd.y);
    }
  }
  

  
}//end of class
