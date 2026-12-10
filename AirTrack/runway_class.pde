class Runway extends ObjectClass {        

  //FIELDS 
  float runwayWidth;
  float runwayLength;
  PVector startPoint, endPoint; 
  Plane occupiedBy = null; // so the runway cant be used..
  
  //CONSTRUCTOR
  Runway (float centerX, float centerY, float rLength, float rotation, String name) {
    
    super(centerX, centerY, name);
    this.runwayLength = rLength;
    this.runwayWidth = 100;      //set for right now, but can be made user-adjustable
    this.rotation = rotation;
    updateRunwayEndpoints();
    
    addRect (0, 0, this.runwayWidth, this.runwayLength, color(100));
    addPolygon (color(255),  0,-22.5,  -15,-7.5,  -7.5,-7.5,  -7.5,22.5,  7.5,22.5,  7.5,-7.5,   15,-7.5); //arrow
    //lane markers
    addRect (0, -this.runwayLength/2.75, 10, this.runwayLength/10, color(255));  
    addRect (0, -this.runwayLength/6, 10, this.runwayLength/10, color(255));  
    addRect (0, this.runwayLength/6, 10, this.runwayLength/10, color(255));
    addRect (0, this.runwayLength/2.75, 10, this.runwayLength/10, color(255));
  }

  //METHODS
  void updateRunway(float newLength) {
        
    this.runwayLength = newLength;

    this.updateRunwayEndpoints();

    parts = new ArrayList<ShapePart>();

    
    addRect (0, 0, this.runwayWidth, this.runwayLength, color(100));
    addPolygon (color(255),  0,-22.5,  -15,-7.5,  -7.5,-7.5,  -7.5,22.5,  7.5,22.5,  7.5,-7.5,   15,-7.5); //arrow
    //lane markers
    addRect (0, -this.runwayLength/2.75, 10, this.runwayLength/10, color(255));  
    addRect (0, -this.runwayLength/6, 10, this.runwayLength/10, color(255));  
    addRect (0, this.runwayLength/6, 10, this.runwayLength/10, color(255));
    addRect (0, this.runwayLength/2.75, 10, this.runwayLength/10, color(255));
    
  }//end of method 
  
  
  //updates the start and end psoitons
  void updateRunwayEndpoints() {
    PVector newStart = getAbsolutePosition(0, runwayLength / 2);
    PVector newEnd = getAbsolutePosition(0, -runwayLength / 2);

    if (startPoint == null) {
        startPoint = new PVector(newStart.x, newStart.y);
        endPoint = new PVector(newEnd.x, newEnd.y);
    }
    else {
        startPoint.set(newStart.x, newStart.y);
        endPoint.set(newEnd.x, newEnd.y);
    }
  }
  
  //FOR LOADING AND SAVING RUNWAYS
  //stores the fields and parameters
  JSONObject toJSON() {
    JSONObject j = super.toJSON();
    j.setFloat("runwayWidth", runwayWidth);
    j.setFloat("runwayLength", runwayLength);

    j.setFloat("startPointX", startPoint.x);
    j.setFloat("startPointY", startPoint.y);
    j.setFloat("endPointX", endPoint.x);
    j.setFloat("endPointY", endPoint.y);

    //j.setInt("targetID", target == null ? -1 : target.ID); // if we used runway as a reference so when we move planes adjust?
    return j;
  }

  void applyState(JSONObject j) {
    super.applyState(j);
    return; // nothing else to do here
  }
}//end of class
