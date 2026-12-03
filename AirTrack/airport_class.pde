class Airport extends ObjectClass {
  
  //FIELDS 
  ArrayList <ObjectClass> airComponents;    //includes runways, planes, docks etc
  // maybe make this a list of ids/strings? I have a function to get the object by ID & Name :melt:
 
  //CONSTRUCTOR
  Airport (String name){
   super( width/2, height/2, name); 
   
   //drawing docks <-- for right now these are the same for each airport 
   addRect (-width/3, height/2.5, 200, 150, color(60));       
   addRect (0, height/2.5, 200, 150, color(60));
   addRect (width/3, height/2.5, 200, 150, color(60));
   this.airComponents = new ArrayList();
  }
  
  //METHODS
  void addComponent (ObjectClass obj) {
    this.airComponents.add(obj);
  }//end of method
 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
}//end of class
