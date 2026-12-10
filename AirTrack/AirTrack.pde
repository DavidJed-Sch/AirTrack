// This is the main Processing file.

import g4p_controls.*;
//GLOBAL VARIABLES
Weather CurrWeather = new Weather("clear");
PVector[] snowPos = new PVector [200];
float[] snowSize = new float [200]; 
float[] snowSpeed = new float [200];
PVector[] rainPos = new PVector [100];
float[] rainSize = new float [100]; 
float[] rainSpeed = new float [100];
float windSpeed = 1;
ArrayList<ObjectClass> Objects = new ArrayList<ObjectClass>(); // add object information here..
color BgColor = color(50, 150, 60);
Renderer simulation = new Renderer(); // global rendering parameters
ArrayList<ObjectClass> trackedObjects = new ArrayList<>();
boolean displayTime = true;
boolean paused = false;
int screen = 0;
boolean placingObject = false;
String selectedObject;
int dockCount = 1;
int taxiwayCount = 1;
int lastSpawn = 0; 
float spawnSeconds = 5;
int totalPassengers = 100;
int passengersCreated = 0; 
int prevPassengerBatch = 0;
int newPassengerTimeInterval = 3000; //new passengers will "arrive" every 2 seconds
float timeOfDay = 0;
float daySeconds = 60;
int dayCount = 1;
boolean drawAnimal = false;
boolean StartSimulation = false;

Animal animal;
ObjectClass test;
Runway testRunway;
Airport userAirport;
int x_t = 0;

void setup() {
    size(1000, 600); //temp size
    createGUI();
    println("Hello from AirTrack!!");
    println("Created by David, Anaum and Jason.");

    // for our "Guests" and beta testers
    println("------ TIPS ------");
    println("Don't know what to do? Load a demo!");
    println("Want to make airport? make sure you have a dock and runway. connect them by overlapping the two objects!");

    //Initializing values and screens
    designerScreen();
    CurrWeather.snowvals();
    CurrWeather.rainvals();
    animal = new Animal (width/2, height/2);
    userAirport = new Airport ("UserAirport"); // only takes a name

    
    //test = new ObjectClass(100, 100, "Test", new DrawPos[] { // float centerX, float centerY, String objectName, DrawPos[] coordinates
    //    new DrawPos("point", new PVector(0, 0)),
    //    new DrawPos("point", new PVector(50, 0)),
    //    new DrawPos("point", new PVector(0, 50))
    //});
    //test.visible = false;

    
    //testRunway = new Runway (300, 300, 300, PI,  "runwayTest");  //float centerX, float centerY, float length, float rotation(radians), String name
    //testRunway.rotation = 0;
    

    //Plane plane1 = new Plane(100, 150, 0, 0.5, color(230), "Test Plane1"); // float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name


    //Plane plane2 = new Plane(100, 400, 20, 0.5, color(230), "Test Plane2"); // float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name
    
    //plane1.land(testRunway);
    //plane2.land(testRunway);
    
       //test.debug();
    
}
  //void spawnDeparture(){
  //  float heading = degrees(testRunway.rotation - HALF_PI) + random(-30, 30);
  //  Plane p = new Plane(testRunway.Position.x, testRunway.Position.y, heading, 2, color(230), "Departing");
  //  p.status = "Departing";
    
  //  float[] turns = {0, 0, 0.01, -0.01}; //4 possible turn rates, 0 is straight, positive curves clockwise, negative curves counterclockwise
  //  p.turnRate = turns[int(random(turns.length))]; //picks on value form the list at random and makes plane turn in that direction
  //  //Objects.add(p);
    
  //}
    

void draw() {
    background(BgColor); //temp bg
    
    //When the simulation is paused
    if (!paused) {
      timeOfDay = timeOfDay + 24 / (daySeconds * frameRate);   //stops the clock from updating
      if (timeOfDay >=24){
        timeOfDay = 0;
        dayCount += 1;
      }
      
      
      userAirport.passengerFlow();
      objectInteract();
      lengthSliderVisibility();
    
    
    //testRunway.draw();
    
    
    //generates new airplanes at regukar intervals
    if(frameCount - lastSpawn >= spawnSeconds * frameRate) {
      //spawnDeparture();
      if (StartSimulation)
        spawnPlanes();
      lastSpawn = frameCount;
      }
      
      //update all object positions
      for (int i = Objects.size() -1; i >= 0; i--){
        ObjectClass obj = Objects.get(i);
        obj.update();        

        //if an object is off-screen delete it to reduce processing time
        if (obj.Position.x < 0 || obj.Position.x > 1000 || obj.Position.y <0 || obj.Position.y > 600) {
          Objects.remove(i);
        }
      }
        

      //x_t++;
      //test.Position = new PVector(x_t, 100);
      //test.rotation = (float) x_t/100;
      //test.draw();
      
      //testRunway.draw();
      userAirport.draw();


      //for (ObjectClass obj : Objects) {
      //    obj.draw();    
      //}
      
      fill(255);
      textSize(16);
      
      //Updates clock
      int hours = int(timeOfDay);
      int minutes = int((timeOfDay - hours) * 60);
      
      String ampm = "AM";
      if (hours >= 12){
        ampm = "PM";
      }
      
      int shownHour = hours % 12;
      if (shownHour == 0){
        shownHour = 12;
      }

      String minuteText = "" + minutes;
      if (minutes < 10){
        minuteText = "0" + minutes;
      }
      
      if (displayTime) {
        textSize(25);
        text("Day " + dayCount, 10, 25);
        text(shownHour + ":" + minuteText + " " + ampm, 10, 50);
      }
      
     //draw an animal screen when needed 
     if (drawAnimal){
      animal.drawAnimal();
      animal.move();
      animal.checkBoundaries();
    } 
      
    }
     
     //only draw if the simulation is NOT paused
     //printArray(Objects);
     for (ObjectClass obj : Objects) {
        //obj.debug();
        obj.draw(); 
     }
     userAirport.draw();
    

    //for (ObjectClass obj : Objects) {
    //  obj.draw();
    //}
    //printArray(trackedObjects);
    
    //weather conditions
    CurrWeather.snow();
    CurrWeather.rain();
    CurrWeather.storm();
    
}
