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
  
  JSONObject toJSON() {
    JSONObject j = super.toJSON();
    j.setFloat("taxiwayWidth", taxiwayWidth);
    j.setFloat("taxiwayLength", taxiwayLength);

    j.setFloat("startPointX", startPoint == null ? -1 : startPoint.x); // target should never be -1. but there could be a case where it is? super unlikely
    j.setFloat("startPointY", startPoint == null ? -1 : startPoint.y);
    j.setFloat("endPointX", endPoint == null ? -1 : endPoint.x);
    j.setFloat("endPointY", endPoint == null ? -1 : endPoint.y);
    //j.setInt("targetID", target == null ? -1 : target.ID); // if we used runway as a reference so when we move planes adjust?
    return j;
  }

  //FOR SAVING AND LOADING
  void applyState(JSONObject j) { // update the variables that are randomly initialized
    super.applyState(j);
    //passengersonBoard = j.getInt("passengers");
    //maxPassengers = j.getInt("maxPassengers");
    //turnRate = j.getFloat("turnRate");

    // update target position
    float tx = j.getFloat("startPointX"), ty = j.getFloat("startPointY");
    startPoint = (tx == -1 && ty == -1) ? null : new PVector(tx, ty);
    float ex = j.getFloat("endPointX"), ey = j.getFloat("endPointY");
    endPoint = (ex == -1 && ey == -1) ? null : new PVector(ex, ey);
  }
  
}//end of class
