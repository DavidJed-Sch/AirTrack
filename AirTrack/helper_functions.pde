// helper functions 


//screen control
   // economics    ---- influx of people, emergencies on ground, "shutdown" button
   // environment       ---- weather, wind, accidents
   // designer          --- place runways, docks, taxiways etc
   
   
   
  // interactive      ---- this will be done on the main screen
  

 
  void environmentScreen(){
    Weather.setVisible(true);
    Wind_Speed.setVisible(true);
    Emergency.setVisible(true);
    environmentTab.setVisible(true);
    weatherLabel.setVisible(true);
    WindSpeed.setVisible(true);
    EmergencyLabel.setVisible(true);
    
    ///false things
    influxPeopleLabel.setVisible(false);
    PlaceObjectsLabel.setVisible(false);
    placeObjectChooser.setVisible(false);
    designTabLabel.setVisible(false);
    rotationSlider.setVisible(false);
    rotationLabel.setVisible(false);
    economicsLabel.setVisible(false);
    influxPeopleSlider.setVisible(false);
    interactiveLabel.setVisible(false);
    interactiveTabInstructions.setVisible(false);
    interactiveRotations.setVisible(false);
    interactiveRotation.setVisible(false); 
    PlaneInfo.setVisible(false); 
    CustomAirplaneInfoText.setVisible(false);
  }
  
  
  void designerScreen() {
    PlaceObjectsLabel.setVisible(true); 
    placeObjectChooser.setVisible(true);
    designTabLabel.setVisible(true);
    rotationSlider.setVisible(true);
    rotationLabel.setVisible(true);
    
    //false things
    influxPeopleLabel.setVisible(false);
    Weather.setVisible(false);
    Wind_Speed.setVisible(false);
    Emergency.setVisible(false);
    weatherLabel.setVisible(false);
    WindSpeed.setVisible(false);
    environmentTab.setVisible(false);
    EmergencyLabel.setVisible(false);
    economicsLabel.setVisible(false);
    influxPeopleSlider.setVisible(false);
    interactiveLabel.setVisible(false);
    interactiveTabInstructions.setVisible(false);
    interactiveRotations.setVisible(false);
    interactiveRotation.setVisible(false);
    PlaneInfo.setVisible(false);  
    CustomAirplaneInfoText.setVisible(false);
  }
  
  
  void economicsScreen() {
    influxPeopleLabel.setVisible(true);
    economicsLabel.setVisible(true);
    influxPeopleSlider.setVisible(true);
    
    //false stuff
    PlaceObjectsLabel.setVisible(false); 
    placeObjectChooser.setVisible(false);
    designTabLabel.setVisible(false);
    rotationSlider.setVisible(false);
    rotationLabel.setVisible(false);
    Weather.setVisible(false);
    Wind_Speed.setVisible(false);
    Emergency.setVisible(false);
    weatherLabel.setVisible(false);
    WindSpeed.setVisible(false);
    environmentTab.setVisible(false);
    EmergencyLabel.setVisible(false);    
    interactiveLabel.setVisible(false);
    interactiveTabInstructions.setVisible(false);
    interactiveRotations.setVisible(false);
    interactiveRotation.setVisible(false); 
    PlaneInfo.setVisible(false); 
    CustomAirplaneInfoText.setVisible(false);

  }
  
  
  void interactiveScreen() {
    interactiveLabel.setVisible(true);
    interactiveTabInstructions.setVisible(true);
    
    //false 
    influxPeopleLabel.setVisible(false);
    economicsLabel.setVisible(false);
    influxPeopleSlider.setVisible(false);    
    PlaceObjectsLabel.setVisible(false); 
    placeObjectChooser.setVisible(false);
    designTabLabel.setVisible(false);
    rotationSlider.setVisible(false);
    rotationLabel.setVisible(false);
    Weather.setVisible(false);
    Wind_Speed.setVisible(false);
    Emergency.setVisible(false);
    weatherLabel.setVisible(false);
    WindSpeed.setVisible(false);
    environmentTab.setVisible(false);
    EmergencyLabel.setVisible(false); 
    interactiveRotations.setVisible(false);
    interactiveRotation.setVisible(false); 
    PlaneInfo.setVisible(false);   
    CustomAirplaneInfoText.setVisible(false);

  }
  
  
  //Displaying the interactive info 
  
  
  
  //If runway selected
  void objectInteract() {
    if (simulation.lastHighlightedObject instanceof Runway && interactiveLabel.isVisible()) {
      interactiveRotations.setVisible(true);
      interactiveRotation.setVisible(true);
    }
    
    else {
      interactiveRotations.setVisible(false);
      interactiveRotation.setVisible(false);      
    }
    
    
    if (simulation.lastHighlightedObject instanceof Plane && interactiveLabel.isVisible())  {
      Plane selectedPlane = (Plane) (trackedObjects.get(trackedObjects.size() - 1));
      PlaneInfo.setVisible(true);   
      CustomAirplaneInfoText.setText("" + selectedPlane.objectName + "\n" + " " + "\n" + selectedPlane.maxPassengers + "\n" + " " + "\n" + selectedPlane.passengersonBoard);
      CustomAirplaneInfoText.setVisible(true);
      
    }//end of if
    
    else {
      PlaneInfo.setVisible(false); 
      CustomAirplaneInfoText.setVisible(false);
    }
    
    
  }//end of function
  
  
  
  
    
