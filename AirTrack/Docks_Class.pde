class Dock extends ObjectClass {
  
   //FIELDS 
  int peopleWaiting = 0;
  int capacity = 400;
  Plane dockedPlane = null;
  PVector gatePoint;
  
  //CONSTRUCTOR
  Dock (float centerX, float centerY,String name) {   
    super(centerX, centerY, name);
     
   //drawing docks <-- for right now these are the same for each airport 
   addRect (0, 0, 200, 150, color(60));
   addPolygon (color(255),  0,-22.5,  -15,-7.5,  -7.5,-7.5,  -7.5,22.5,  7.5,22.5,  7.5,-7.5,   15,-7.5); //arrow
  }//end of constructor 
  
  
  
  //METHODS
  
  void dockToPlane (Plane p) {
    if (p == null)
        return;
      
    if (p.status.equals("docking")) {
      int openSeats = p.maxPassengers - p.passengersonBoard;
      
      int passengersBoarding = min(this.peopleWaiting, openSeats);
      
      p.passengersonBoard += passengersBoarding;

      peopleWaiting -= passengersBoarding;

      }
  }//end of method
  
  JSONObject toJSON() {
    JSONObject j = super.toJSON();
    j.setInt("peopleWaiting", peopleWaiting);
    j.setInt("capacity", capacity);

    j.setFloat("gatePointX", gatePoint == null ? -1 : gatePoint.x);
    j.setFloat("gatePointY", gatePoint == null ? -1 : gatePoint.y);

    j.setInt("dockedPlaneID", dockedPlane == null ? -1 : dockedPlane.ID); // for storing references
    return j;
  }

  void applyState(JSONObject j) {
    super.applyState(j);
    int targetID = j.getInt("dockedPlaneID");
    if (targetID != -1)
      this.dockedPlane = (Plane) getObjectByID(targetID); // i hope this works..
  }
  
  
}//end of class
