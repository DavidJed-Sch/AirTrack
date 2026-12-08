class Airport extends ObjectClass {
  
  //FIELDS 
  ArrayList <ObjectClass> airComponents;    //includes runways, planes, docks etc
  ArrayList <Dock> allDocks;
  int numPeople;
  String name;
  // maybe make this a list of ids/strings? I have a function to get the object by ID & Name :melt:
 
 
  //CONSTRUCTOR
  Airport (String name){
   super( width/2, height/2, name); 
   this.name = name;
   this.airComponents = new ArrayList();
   this.allDocks = new ArrayList();
  }
  
  //METHODS
  void addComponent (ObjectClass obj) {
    this.airComponents.add(obj);
  }//end of method  
  
  
  
  void passengerFlow() {
    if (millis() - prevPassengerBatch >= newPassengerTimeInterval) {  //if enough time has passed for new arrivals

    prevPassengerBatch = millis();
    int thisBatch = int(random(5, 31));    //5-30 arrivals at a time

    thisBatch = min(thisBatch, totalPassengers - passengersCreated);  //makes sure no new passengers go over capacity

    //checking which docks have roomms for passengers
    ArrayList<Dock> availableDocks = new ArrayList<Dock>();

    for (int i =0; i < this.allDocks.size(); i++) {

      if (this.allDocks.get(i).peopleWaiting < this.allDocks.get(i).capacity) {
        availableDocks.add(this.allDocks.get(i));
      }
    }

    //moving waiting passengers in to docks
    for (int i = 0; i < thisBatch; i++) {

      if (availableDocks.size() == 0)      //if there are no available docks, don't do anything
        break;

      int randomDock = int(random(availableDocks.size()));   //otherwise distribute them into random docks

      Dock selectedDock = availableDocks.get(randomDock);

      selectedDock.peopleWaiting += 1;
      passengersCreated += 1;

      if (selectedDock.peopleWaiting >= selectedDock.capacity) {  //if a dock reaches capacity, they are no longer receiving fliers
        availableDocks.remove(randomDock);
      }
    }
  }
}
  
  
}//end of class
