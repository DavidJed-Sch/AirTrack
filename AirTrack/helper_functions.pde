// helper functions 

  //environment tab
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
    LengthSlider.setVisible(false);
    runwayLengthLabel.setVisible(false);
    DockInfo.setVisible(false); 
    DockCustomInfo.setVisible(false); 
    UserAirportNameLabel.setVisible(false);
    userAirportName.setVisible(false);
    demoButton.setVisible(false);
    startSimulationButton.setVisible(false);
    influxOfPlanesSlider.setVisible(false);
    influxPlaneLabel.setVisible(false);
  }
  
  
  //designer tab
  void designerScreen() {
    PlaceObjectsLabel.setVisible(true); 
    placeObjectChooser.setVisible(true);
    designTabLabel.setVisible(true);
    rotationSlider.setVisible(true);
    rotationLabel.setVisible(true);
    UserAirportNameLabel.setVisible(true);
    userAirportName.setVisible(true);
    
    if (StartSimulation){
      startSimulationButton.setVisible(false);
      showTimeCheckBox.setVisible(true);
      pauseButton.setVisible(true); 
    }
      
    else {
      startSimulationButton.setVisible(true);
      showTimeCheckBox.setVisible(false);
      pauseButton.setVisible(false);
    }
      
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
    DockInfo.setVisible(false); 
    DockCustomInfo.setVisible(false); 
    demoButton.setVisible(false);
    influxOfPlanesSlider.setVisible(false);
    influxPlaneLabel.setVisible(false);
  }
  
  //economics tab
  void economicsScreen() {
    influxPeopleLabel.setVisible(true);
    economicsLabel.setVisible(true);
    influxPeopleSlider.setVisible(true);
    demoButton.setVisible(true);
    influxOfPlanesSlider.setVisible(true);
    influxPlaneLabel.setVisible(true);
    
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
    LengthSlider.setVisible(false);
    runwayLengthLabel.setVisible(false);
    DockInfo.setVisible(false); 
    DockCustomInfo.setVisible(false); 
    UserAirportNameLabel.setVisible(false);
    userAirportName.setVisible(false);
    startSimulationButton.setVisible(false);

  }
  
  //interactive tab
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
    LengthSlider.setVisible(false);
    runwayLengthLabel.setVisible(false);
    UserAirportNameLabel.setVisible(false);
    userAirportName.setVisible(false);
    demoButton.setVisible(false);
    startSimulationButton.setVisible(false);
    influxOfPlanesSlider.setVisible(false);
    influxPlaneLabel.setVisible(false);
 }
  
  
  //If object clicked in designer tab
  void lengthSliderVisibility() {
    if (designTabLabel.isVisible()) {
      
      //if it's a a runway or taxiway shhow the sliders
      if (simulation.lastHighlightedObject instanceof Runway || simulation.lastHighlightedObject instanceof Taxiway) {
        LengthSlider.setVisible(true);
        runwayLengthLabel.setVisible(true);   
      }
      
      //or else don't
      else {
        LengthSlider.setVisible(false);
        runwayLengthLabel.setVisible(false);  
      }
    }
    
    else {
      LengthSlider.setVisible(false);
      runwayLengthLabel.setVisible(false);  
    }   
  }//end of method 
  
  
    
  
  //If an object is selected in Interactive tab
  void objectInteract() {
    
    if (interactiveLabel.isVisible()) {
    
     //if the object is a runway or taxiway, allow rotation and length  changes
    if (simulation.lastHighlightedObject instanceof Runway || simulation.lastHighlightedObject instanceof Taxiway) {
      interactiveRotations.setVisible(true);
      interactiveRotation.setVisible(true);

    }
    else {
      interactiveRotations.setVisible(false);
      interactiveRotation.setVisible(false); 
    }
    
    //if its a plane show the info
    if (simulation.lastHighlightedObject instanceof Plane)  {
      Plane selectedPlane = (Plane) (simulation.lastHighlightedObject);
      PlaneInfo.setVisible(true);   
      CustomAirplaneInfoText.setText("" + selectedPlane.status + "\n" + " " + "\n" + selectedPlane.maxPassengers + "\n" + " " + "\n" + selectedPlane.passengersonBoard + "\n" + " " + "\n"+ selectedPlane.satisfaction);
      CustomAirplaneInfoText.setVisible(true);      
    }//end of if  
    else {
      PlaneInfo.setVisible(false); 
      CustomAirplaneInfoText.setVisible(false);   
    } 
   
    //show dock info
    if (simulation.lastHighlightedObject instanceof Dock) {
      Dock selectedDock = (Dock)(simulation.lastHighlightedObject);
      DockInfo.setVisible(true);
      DockCustomInfo.setText("" + selectedDock.peopleWaiting);  
      DockCustomInfo.setVisible(true);
    }
    else {
      DockInfo.setVisible(false); 
      DockCustomInfo.setVisible(false); 
    }
   
    }//end of if
  }//end of function
   
   
   
  //udates the position of the endpoints of taxiway and urnways if adjusted 
  void updatePosition() {
    if (designTabLabel.isVisible() && simulation.lastHighlightedObject != null) {
        ObjectClass selected = simulation.lastHighlightedObject;

        selected.Position.x = mouseX;
        selected.Position.y = mouseY;

        if (selected instanceof Runway) {
            ((Runway) selected).updateRunwayEndpoints();   //update the endpoints too
        }

        else if (selected instanceof Taxiway) {
            ((Taxiway) selected).updateTaxiwayEndpoints();  //updates the endpoints too
        }
    }
  }//end of method


  
  //allows for objects to be placed
  void placeObject(float x, float y) {
    if (placingObject){
      if (selectedObject.equals("Runway")) {
        Runway userRunway = new Runway (x, y, 300, 0, "UserRunway " + IDCount);
        userAirport.allRunways.add(userRunway); //adds it as a component of the airport
      }
    
      else if (selectedObject.equals("Taxiway")) {
       Taxiway userTaxiway = new Taxiway (x, y, 200, 0, "UserTaxiway" + IDCount);   
       userAirport.allTaxiways.add(userTaxiway); //adds it as a component of the airport
       taxiwayCount += 1;
      }
    
      else if (selectedObject.equals("Dock")) {
         Dock userDock = new Dock (x, y, "UserDock" + dockCount);  
         //Objects.add(userDock);
         userAirport.allDocks.add(userDock); //adds it as a component of the airport
         dockCount += 1;
       }

    else 
      return;
      
    placingObject = false;
    return;
  }  
 }

 
  //spawns planes at regular intervals of time
  void spawnPlanes() {
   if (!StartSimulation || userAirport.allDocks.size() == 0 || userAirport.allRunways.size() == 0)
     return;

   int holding = 0; // max 3 planes circling at once to not clutter the screen (user will never know...)
   for (ObjectClass obj : Objects)
     if (obj instanceof Plane && ((Plane) obj).status.equals("Holding"))
     
       holding++;
   if (holding >= 3)
     return;

   Plane userPlane = new Plane (random(150, width - 150), random(150, height - 150), random(360), 8.5, color(230), "Plane!!");
   userPlane.status = "Holding";
 }


    
