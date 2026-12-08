class Airport extends ObjectClass {
  
  //FIELDS 
  ArrayList <ObjectClass> airComponents;    //includes runways, planes, docks etc
  ArrayList <Dock> allDocks;
  int numPeople;
  // maybe make this a list of ids/strings? I have a function to get the object by ID & Name :melt:
 
 
  //CONSTRUCTOR
  Airport (String name){
   super( width/2, height/2, name); 
   this.airComponents = new ArrayList();
   this.allDocks = new ArrayList();
  }
  
  //METHODS
  void addComponent (ObjectClass obj) {
    this.airComponents.add(obj);
  }//end of method  
  
  
}//end of class
