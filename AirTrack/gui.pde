/* =========================================================
 * ====                   WARNING                        ===
 * =========================================================
 * The code in this tab has been generated from the GUI form
 * designer and care should be taken when editing this file.
 * Only add/edit code inside the event handlers i.e. only
 * use lines between the matching comment tags. e.g.

 void myBtnEvents(GButton button) { //_CODE_:button1:12356:
     // It is safe to enter your event code here  
 } //_CODE_:button1:12356:
 
 * Do not rename this tab!
 * =========================================================
 */

synchronized public void win_draw1(PApplet appc, GWinData data) { //_CODE_:AirTrack_Controls:702572:
  appc.background(230);
} //_CODE_:AirTrack_Controls:702572:

public void weatherPicked(GDropList source, GEvent event) { //_CODE_:Weather:768088:
  
  int weatherType = Weather.getSelectedIndex();
  
  if (weatherType == 0){
    BgColor = color(50, 150, 60);
    CurrWeather.condition = "clear";
    Wind_Speed.setValue(1);
  }
    
  else if (weatherType == 1) {
    BgColor = color(50, 150, 60);
    CurrWeather.condition = "rain";
    Wind_Speed.setValue(3);
    }
    
  else if (weatherType == 2){
    BgColor = color(50, 150, 60);
    CurrWeather.condition  = "storm";
    Wind_Speed.setValue(5);
   }   
   
  else if (weatherType == 3){
    CurrWeather.condition = "snow";
    BgColor = color (#1A6F42);
    Wind_Speed.setValue(4);
  }
  
} //_CODE_:Weather:768088:

public void windSpeedChange(GSlider source, GEvent event) { //_CODE_:Wind_Speed:206192:
  windSpeed = Wind_Speed.getValueF();
  
} //_CODE_:Wind_Speed:206192:

public void emergencySelected(GDropList source, GEvent event) { //_CODE_:Emergency:413760:
  String thisEmergency = Emergency.getSelectedText();
  
  if (thisEmergency.equals("Animal")) {
    drawAnimal = true;     
  }
  
  else
    drawAnimal = false;
} //_CODE_:Emergency:413760:

public void environmentTabClicked(GButton source, GEvent event) { //_CODE_:button1:500464:
  
  environmentScreen();
  
} //_CODE_:button1:500464:

public void designerTabClicked(GButton source, GEvent event) { //_CODE_:designerTab:866276:
  
  designerScreen();
} //_CODE_:designerTab:866276:

public void economicsTabClicked(GButton source, GEvent event) { //_CODE_:economicsTab:338188:
  economicsScreen();
} //_CODE_:economicsTab:338188:

public void placeObjects(GDropList source, GEvent event) { //_CODE_:placeObjectChooser:620167:
  selectedObject = placeObjectChooser.getSelectedText();
  placingObject = true;
  
  println("selected  " + selectedObject);
} //_CODE_:placeObjectChooser:620167:

public void interactiveTabClicked(GButton source, GEvent event) { //_CODE_:interactiveTab:778377:
  interactiveScreen();
} //_CODE_:interactiveTab:778377:

public void changeRotation(GSlider source, GEvent event) { //_CODE_:rotationSlider:632705:
   trackedObjects.get(trackedObjects.size() - 1).rotation = rotationSlider.getValueF() * PI/2; 
} //_CODE_:rotationSlider:632705:

public void changeInfluxPeople(GSlider source, GEvent event) { //_CODE_:influxPeopleSlider:373112:
  totalPassengers = influxPeopleSlider.getValueI();
  
  println(influxPeopleSlider.getValueI());
  
} //_CODE_:influxPeopleSlider:373112:

public void interactiveRotation_change(GSlider source, GEvent event) { //_CODE_:interactiveRotation:283034:
  trackedObjects.get(trackedObjects.size() - 1).rotation = interactiveRotation.getValueF() * PI/2; 
} //_CODE_:interactiveRotation:283034:

public void TimeCheckboxClicked(GCheckbox source, GEvent event) { //_CODE_:showTimeCheckBox:311214:
  
  if (showTimeCheckBox.isSelected()) 
    displayTime = true;
    
  else
    displayTime = false;
} //_CODE_:showTimeCheckBox:311214:

public void simulationPaused(GButton source, GEvent event) { //_CODE_:pauseButton:362249:
  
  if (!paused) {
    pauseButton.setText("unpause");
    pauseButton.setLocalColorScheme(6);
  }
  
  else {
   loop();
   pauseButton.setText("pause");
   pauseButton.setLocalColorScheme(5);
  }
  
  paused = !paused;
  
} //_CODE_:pauseButton:362249:

public void lengthChanged(GSlider source, GEvent event) { //_CODE_:LengthSlider:887479:
  if (trackedObjects.get(trackedObjects.size() - 1) instanceof Runway){
    ((Runway) trackedObjects.get(trackedObjects.size() - 1)).updateRunway(LengthSlider.getValueF());
  }
  
  else if (trackedObjects.get(trackedObjects.size() - 1) instanceof Taxiway){
   ((Taxiway) trackedObjects.get(trackedObjects.size() - 1)).updateTaxiway(LengthSlider.getValueF()); 
  }
  
  else 
    return;
  
} //_CODE_:LengthSlider:887479:

public void userAirportNamed(GTextField source, GEvent event) { //_CODE_:userAirportName:483600:
  userAirport.name = userAirportName.getText();
} //_CODE_:userAirportName:483600:

public void saveButtonClicked(GButton source, GEvent event) { //_CODE_:saveButton:751649:
  println("saveLoadButton - GButton >> GEvent." + event + " @ " + millis());
  saveAirport(userAirport.name);
} //_CODE_:saveButton:751649:

public void demoButtonClicked(GButton source, GEvent event) { //_CODE_:demoButton:419619:
  println("demoButton - GButton >> GEvent." + event + " @ " + millis());
  loadAirport("RegionalAirport");
} //_CODE_:demoButton:419619:

public void loadButtonClicked(GButton source, GEvent event) { //_CODE_:loadButton:343771:
  println("loadButton - GButton >> GEvent." + event + " @ " + millis());
  loadAirport(userAirport.name);
} //_CODE_:loadButton:343771:

public void simulationButtonClicked(GButton source, GEvent event) { //_CODE_:startSimulationButton:748232:
  StartSimulation = true;
  startSimulationButton.setVisible(false);
  designerScreen();
} //_CODE_:startSimulationButton:748232:

public void influxPlanesChanged(GSlider source, GEvent event) { //_CODE_:influxOfPlanesSlider:677231:
  spawnSeconds = 25 - influxOfPlanesSlider.getValueI();
} //_CODE_:influxOfPlanesSlider:677231:



// Create all the GUI controls. 
// autogenerated do not edit
public void createGUI(){
  G4P.messagesEnabled(false);
  G4P.setGlobalColorScheme(GCScheme.BLUE_SCHEME);
  G4P.setMouseOverEnabled(false);
  surface.setTitle("Air Track");
  AirTrack_Controls = GWindow.getWindow(this, "AirTrack_Controls", 0, 0, 300, 300, JAVA2D);
  AirTrack_Controls.noLoop();
  AirTrack_Controls.setActionOnClose(G4P.KEEP_OPEN);
  AirTrack_Controls.addDrawHandler(this, "win_draw1");
  environmentTab = new GLabel(AirTrack_Controls, 0, 40, 300, 36);
  environmentTab.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  environmentTab.setText("Environment");
  environmentTab.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  environmentTab.setOpaque(true);
  Weather = new GDropList(AirTrack_Controls, 140, 105, 124, 84, 3, 10);
  Weather.setItems(loadStrings("list_768088"), 0);
  Weather.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  Weather.addEventHandler(this, "weatherPicked");
  Wind_Speed = new GSlider(AirTrack_Controls, 129, 138, 120, 45, 10.0);
  Wind_Speed.setShowLimits(true);
  Wind_Speed.setLimits(1.0, 0.0, 5.0);
  Wind_Speed.setNbrTicks(9);
  Wind_Speed.setShowTicks(true);
  Wind_Speed.setNumberFormat(G4P.DECIMAL, 1);
  Wind_Speed.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  Wind_Speed.setOpaque(false);
  Wind_Speed.addEventHandler(this, "windSpeedChange");
  Emergency = new GDropList(AirTrack_Controls, 139, 206, 119, 120, 3, 10);
  Emergency.setItems(loadStrings("list_413760"), 0);
  Emergency.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  Emergency.addEventHandler(this, "emergencySelected");
  weatherLabel = new GLabel(AirTrack_Controls, 26, 99, 80, 20);
  weatherLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  weatherLabel.setText("Weather");
  weatherLabel.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  weatherLabel.setOpaque(false);
  WindSpeed = new GLabel(AirTrack_Controls, 15, 148, 80, 20);
  WindSpeed.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  WindSpeed.setText("Wind Speed");
  WindSpeed.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  WindSpeed.setOpaque(false);
  EmergencyLabel = new GLabel(AirTrack_Controls, 15, 210, 95, 20);
  EmergencyLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  EmergencyLabel.setText("Emergencies");
  EmergencyLabel.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  EmergencyLabel.setOpaque(false);
  button1 = new GButton(AirTrack_Controls, 70, 0, 78, 40);
  button1.setText("Environment");
  button1.setLocalColorScheme(GCScheme.GREEN_SCHEME);
  button1.addEventHandler(this, "environmentTabClicked");
  designerTab = new GButton(AirTrack_Controls, 0, 0, 70, 40);
  designerTab.setText("Design");
  designerTab.addEventHandler(this, "designerTabClicked");
  economicsTab = new GButton(AirTrack_Controls, 147, 0, 75, 40);
  economicsTab.setText("Economics");
  economicsTab.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  economicsTab.addEventHandler(this, "economicsTabClicked");
  PlaceObjectsLabel = new GLabel(AirTrack_Controls, 26, 99, 80, 20);
  PlaceObjectsLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  PlaceObjectsLabel.setText("Place Object");
  PlaceObjectsLabel.setOpaque(false);
  placeObjectChooser = new GDropList(AirTrack_Controls, 141, 104, 111, 80, 3, 10);
  placeObjectChooser.setItems(loadStrings("list_620167"), 0);
  placeObjectChooser.addEventHandler(this, "placeObjects");
  designTabLabel = new GLabel(AirTrack_Controls, 0, 40, 300, 36);
  designTabLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  designTabLabel.setText("Design");
  designTabLabel.setOpaque(true);
  interactiveTab = new GButton(AirTrack_Controls, 223, 0, 75, 40);
  interactiveTab.setText("Interactive");
  interactiveTab.setLocalColorScheme(GCScheme.RED_SCHEME);
  interactiveTab.addEventHandler(this, "interactiveTabClicked");
  rotationLabel = new GLabel(AirTrack_Controls, 17, 167, 80, 20);
  rotationLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  rotationLabel.setText("Rotation");
  rotationLabel.setOpaque(false);
  rotationSlider = new GSlider(AirTrack_Controls, 129, 138, 121, 44, 10.0);
  rotationSlider.setLimits(0.0, 0.0, 3.0);
  rotationSlider.setNbrTicks(4);
  rotationSlider.setShowTicks(true);
  rotationSlider.setNumberFormat(G4P.DECIMAL, 2);
  rotationSlider.setOpaque(false);
  rotationSlider.addEventHandler(this, "changeRotation");
  economicsLabel = new GLabel(AirTrack_Controls, 0, 40, 300, 36);
  economicsLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  economicsLabel.setText("Economics");
  economicsLabel.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  economicsLabel.setOpaque(true);
  influxPeopleLabel = new GLabel(AirTrack_Controls, 25, 99, 96, 20);
  influxPeopleLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  influxPeopleLabel.setText("Influx of People");
  influxPeopleLabel.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  influxPeopleLabel.setOpaque(false);
  influxPeopleSlider = new GSlider(AirTrack_Controls, 141, 92, 100, 40, 10.0);
  influxPeopleSlider.setLimits(100.0, 100.0, 1000.0);
  influxPeopleSlider.setNumberFormat(G4P.DECIMAL, 2);
  influxPeopleSlider.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  influxPeopleSlider.setOpaque(false);
  influxPeopleSlider.addEventHandler(this, "changeInfluxPeople");
  interactiveLabel = new GLabel(AirTrack_Controls, 0, 40, 300, 36);
  interactiveLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  interactiveLabel.setText("Interactive");
  interactiveLabel.setLocalColorScheme(GCScheme.RED_SCHEME);
  interactiveLabel.setOpaque(true);
  interactiveTabInstructions = new GLabel(AirTrack_Controls, 50, 85, 200, 20);
  interactiveTabInstructions.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  interactiveTabInstructions.setText("Click on an Object to Interact!");
  interactiveTabInstructions.setLocalColorScheme(GCScheme.RED_SCHEME);
  interactiveTabInstructions.setOpaque(false);
  interactiveRotations = new GLabel(AirTrack_Controls, 29, 119, 68, 25);
  interactiveRotations.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  interactiveRotations.setText("Rotation");
  interactiveRotations.setLocalColorScheme(GCScheme.RED_SCHEME);
  interactiveRotations.setOpaque(false);
  interactiveRotation = new GSlider(AirTrack_Controls, 141, 115, 100, 40, 10.0);
  interactiveRotation.setLimits(0, 0, 3);
  interactiveRotation.setNbrTicks(4);
  interactiveRotation.setStickToTicks(true);
  interactiveRotation.setShowTicks(true);
  interactiveRotation.setNumberFormat(G4P.INTEGER, 0);
  interactiveRotation.setLocalColorScheme(GCScheme.RED_SCHEME);
  interactiveRotation.setOpaque(false);
  interactiveRotation.addEventHandler(this, "interactiveRotation_change");
  showTimeCheckBox = new GCheckbox(AirTrack_Controls, 13, 270, 54, 20);
  showTimeCheckBox.setIconAlign(GAlign.LEFT, GAlign.MIDDLE);
  showTimeCheckBox.setText("Time");
  showTimeCheckBox.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  showTimeCheckBox.setOpaque(true);
  showTimeCheckBox.addEventHandler(this, "TimeCheckboxClicked");
  showTimeCheckBox.setSelected(true);
  pauseButton = new GButton(AirTrack_Controls, 84, 270, 57, 20);
  pauseButton.setText("pause");
  pauseButton.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  pauseButton.addEventHandler(this, "simulationPaused");
  PlaneInfo = new GLabel(AirTrack_Controls, 17, 120, 185, 114);
  PlaneInfo.setTextAlign(GAlign.LEFT, GAlign.TOP);
  PlaneInfo.setText("Flight Status:\n \nMax Passenegers:\n \nCurrent # Passengers:\n \nPassenger Satisfaction:");
  PlaneInfo.setLocalColorScheme(GCScheme.RED_SCHEME);
  PlaneInfo.setOpaque(false);
  CustomAirplaneInfoText = new GLabel(AirTrack_Controls, 102, 120, 185, 114);
  CustomAirplaneInfoText.setTextAlign(GAlign.RIGHT, GAlign.TOP);
  CustomAirplaneInfoText.setText("...");
  CustomAirplaneInfoText.setLocalColorScheme(GCScheme.RED_SCHEME);
  CustomAirplaneInfoText.setOpaque(false);
  LengthSlider = new GSlider(AirTrack_Controls, 128, 186, 120, 40, 10.0);
  LengthSlider.setLimits(200.0, 200.0, 700.0);
  LengthSlider.setShowTicks(true);
  LengthSlider.setNumberFormat(G4P.DECIMAL, 2);
  LengthSlider.setOpaque(false);
  LengthSlider.addEventHandler(this, "lengthChanged");
  runwayLengthLabel = new GLabel(AirTrack_Controls, 15, 195, 102, 20);
  runwayLengthLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  runwayLengthLabel.setText("Length");
  runwayLengthLabel.setOpaque(false);
  DockInfo = new GLabel(AirTrack_Controls, 20, 120, 103, 20);
  DockInfo.setText("People Waiting");
  DockInfo.setLocalColorScheme(GCScheme.RED_SCHEME);
  DockInfo.setOpaque(false);
  DockCustomInfo = new GLabel(AirTrack_Controls, 177, 120, 80, 20);
  DockCustomInfo.setTextAlign(GAlign.RIGHT, GAlign.MIDDLE);
  DockCustomInfo.setText("      ");
  DockCustomInfo.setLocalColorScheme(GCScheme.RED_SCHEME);
  DockCustomInfo.setOpaque(false);
  UserAirportNameLabel = new GLabel(AirTrack_Controls, 17, 234, 80, 20);
  UserAirportNameLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  UserAirportNameLabel.setText("Airport Name");
  UserAirportNameLabel.setOpaque(false);
  userAirportName = new GTextField(AirTrack_Controls, 127, 235, 121, 22, G4P.SCROLLBARS_NONE);
  userAirportName.setPromptText("Your Airport Name");
  userAirportName.setOpaque(true);
  userAirportName.addEventHandler(this, "userAirportNamed");
  saveButton = new GButton(AirTrack_Controls, 162, 270, 52, 20);
  saveButton.setTextAlign(GAlign.CENTER, GAlign.CENTER);
  saveButton.setText("save");
  saveButton.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  saveButton.addEventHandler(this, "saveButtonClicked");
  demoButton = new GButton(AirTrack_Controls, 21, 196, 80, 30);
  demoButton.setText("Demo");
  demoButton.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  demoButton.addEventHandler(this, "demoButtonClicked");
  loadButton = new GButton(AirTrack_Controls, 233, 270, 50, 20);
  loadButton.setText("load");
  loadButton.setLocalColorScheme(GCScheme.CYAN_SCHEME);
  loadButton.addEventHandler(this, "loadButtonClicked");
  startSimulationButton = new GButton(AirTrack_Controls, 5, 263, 147, 30);
  startSimulationButton.setText("Start Simulation");
  startSimulationButton.setLocalColorScheme(GCScheme.RED_SCHEME);
  startSimulationButton.addEventHandler(this, "simulationButtonClicked");
  influxOfPlanesSlider = new GSlider(AirTrack_Controls, 139, 140, 102, 40, 10.0);
  influxOfPlanesSlider.setLimits(5.0, 5.0, 20.0);
  influxOfPlanesSlider.setNbrTicks(5);
  influxOfPlanesSlider.setNumberFormat(G4P.DECIMAL, 2);
  influxOfPlanesSlider.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  influxOfPlanesSlider.setOpaque(false);
  influxOfPlanesSlider.addEventHandler(this, "influxPlanesChanged");
  influxPlaneLabel = new GLabel(AirTrack_Controls, 18, 150, 95, 20);
  influxPlaneLabel.setTextAlign(GAlign.CENTER, GAlign.MIDDLE);
  influxPlaneLabel.setText("Influx of Planes");
  influxPlaneLabel.setLocalColorScheme(GCScheme.ORANGE_SCHEME);
  influxPlaneLabel.setOpaque(false);
  AirTrack_Controls.loop();
}

// Variable declarations 
// autogenerated do not edit
GWindow AirTrack_Controls;
GLabel environmentTab; 
GDropList Weather; 
GSlider Wind_Speed; 
GDropList Emergency; 
GLabel weatherLabel; 
GLabel WindSpeed; 
GLabel EmergencyLabel; 
GButton button1; 
GButton designerTab; 
GButton economicsTab; 
GLabel PlaceObjectsLabel; 
GDropList placeObjectChooser; 
GLabel designTabLabel; 
GButton interactiveTab; 
GLabel rotationLabel; 
GSlider rotationSlider; 
GLabel economicsLabel; 
GLabel influxPeopleLabel; 
GSlider influxPeopleSlider; 
GLabel interactiveLabel; 
GLabel interactiveTabInstructions; 
GLabel interactiveRotations; 
GSlider interactiveRotation; 
GCheckbox showTimeCheckBox; 
GButton pauseButton; 
GLabel PlaneInfo; 
GLabel CustomAirplaneInfoText; 
GSlider LengthSlider; 
GLabel runwayLengthLabel; 
GLabel DockInfo; 
GLabel DockCustomInfo; 
GLabel UserAirportNameLabel; 
GTextField userAirportName; 
GButton saveButton; 
GButton demoButton; 
GButton loadButton; 
GButton startSimulationButton; 
GSlider influxOfPlanesSlider; 
GLabel influxPlaneLabel; 
