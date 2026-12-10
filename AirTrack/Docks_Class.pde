class Dock extends ObjectClass {
  
  //FIELDS 
  int peopleWaiting = 0;
  int capacity = 400;
  Plane dockedPlane = null;
  PVector gatePoint;
  
  //CONSTRUCTOR
  Dock (float centerX, float centerY,String name) {   
    super(centerX, centerY, name);
     
   //drawing the dock 
   addRect (0, 0, 200, 150, color(60));
  }//end of constructor 
  
  
  //METHODS
  void dockToPlane (Plane p) {
    if (p == null)  //if there is no plane
        return;     //do nothing
     
    //otherwise..
    this.dockedPlane = p;
    int openSeats = p.maxPassengers - p.passengersonBoard;        //calculate the number of open seats on the plane
    int passengersBoarding = min(this.peopleWaiting, openSeats);  //fill the plane with passengers
      
    p.passengersonBoard += passengersBoarding;   //updates the number of people on the plane
    peopleWaiting -= passengersBoarding;         //updates the number of people at the doc
  }//end of method
  
  
  //EVERYTHING BELOW IS FOR SAVING AND LOADING
  //saves all values of the dock (position, rotation, capacity etc)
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
