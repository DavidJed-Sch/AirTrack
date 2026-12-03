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
    PlaceObjectsLabel.setVisible(false);
    placeObjectChooser.setVisible(false);
    designTabLabel.setVisible(false);
  }
  
  
  void designerScreen() {
    PlaceObjectsLabel.setVisible(true); 
    placeObjectChooser.setVisible(true);
    designTabLabel.setVisible(true);

    
    //false things
    Weather.setVisible(false);
    Wind_Speed.setVisible(false);
    Emergency.setVisible(false);
    weatherLabel.setVisible(false);
    WindSpeed.setVisible(false);
    environmentTab.setVisible(false);
    EmergencyLabel.setVisible(false);
  }
  
    
