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

int lastSpawn = 0; 
float spawnSeconds = 3;

float timeOfDay = 0;
float daySeconds = 60;
int dayCount = 1;

ObjectClass test;
Runway testRunway;
Airport testairport;
int x_t = 0;



void setup() {
    size(1000, 600); //temp size
    createGUI();
    println("Hello from AirTrack!!");

    designerScreen();
    
    CurrWeather.snowvals();
    CurrWeather.rainvals();
    
    test = new ObjectClass(100, 100, "Test", new DrawPos[] { // float centerX, float centerY, String objectName, DrawPos[] coordinates
        new DrawPos("point", new PVector(0, 0)),
        new DrawPos("point", new PVector(50, 0)),
        new DrawPos("point", new PVector(0, 50))
    });
    test.visible = false;

    
    testRunway = new Runway (300, 300, 300, PI,  "runwayTest");  //float centerX, float centerY, float length, float rotation(radians), String name
    testRunway.rotation = 0;
    

    Plane plane1 = new Plane(100, 150, 0, 0.5, color(230), "Test Plane1"); // float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name


    Plane plane2 = new Plane(100, 400, 20, 0.5, color(230), "Test Plane2"); // float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name
    
    Objects.add(plane1);
    Objects.add(plane2);
    
    plane1.land(testRunway);
    plane2.land(testRunway);
    
    
    

    testairport = new Airport ("test"); // only takes a name
    test.debug();
    
}
  void spawnDeparture(){
    float heading = degrees(testRunway.rotation - HALF_PI) + random(-30, 30);
    Plane p = new Plane(testRunway.Position.x, testRunway.Position.y, heading, 2, color(230), "Departing");
    
    float[] turns = {0, 0, 0.01, -0.01}; //4 possible turn rates, 0 is straight, positive curves clockwise, negative curves counterclockwise
    p.turnRate = turns[int(random(turns.length))]; //picks on value form the list at random and makes plane turn in that direction
    Objects.add(p);
    
  }
    

void draw() {
    background(BgColor); //temp bg

    if (!paused) {
      timeOfDay = timeOfDay + 24 / (daySeconds * frameRate);
      if (timeOfDay >=24){
        timeOfDay = 0;
        dayCount += 1;
      
      }
      
      
      testRunway.draw();
      
    if(frameCount - lastSpawn >= spawnSeconds * frameRate) {
      spawnDeparture();
      lastSpawn = frameCount;
      }
      
      for (int i = Objects.size() -1; i >= 0; i--){
        ObjectClass obj = Objects.get(i);
        obj.update();
    
        obj.draw();
        
        
        
        if (obj.Position.x < 0 || obj.Position.x > 1000 || obj.Position.y <0 || obj.Position.y > 600) {
          Objects.remove(i);
        }
      }
        

      x_t++;
      test.Position = new PVector(x_t, 100);
      test.rotation = (float) x_t/100;
      test.draw();
      
      testRunway.draw();
      testairport.draw();


      for (ObjectClass obj : Objects) {
          obj.update();    
      }
      
      fill(255);
      textSize(16);
      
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
        text(shownHour + ":" + minuteText + "" + ampm, 10, 50);
      }
      
    }

    for (ObjectClass obj : Objects) {
      obj.draw();
    }
    //printArray(trackedObjects);
    
    CurrWeather.snow();
    CurrWeather.rain();
    CurrWeather.storm();
}


 
void mousePressed() {    // here temporarily just testing things...
    float setPosX = mouseX;
    float setPosY = mouseY;
    
    
     if (placingObject){
      if (selectedObject.equals("Runway")) {
        Runway demo = new Runway (setPosX, setPosY, 300, 0, "demo Runway");
        Objects.add(demo);      
      }
    placingObject = false;
    return;
    }
    
    //click to move the runway to your mouse

    //testRunway.Position.x = setPosX;
    //testRunway.Position.y = setPosY;
    //simulation.scale*=0.97; // scaling works; however movement based tasks will have to be accounted for as well.

    //printArray(simulation.findObjectsInPoint(setPosX, setPosY)); // testing
    trackedObjects = simulation.findObjectsInPoint(setPosX, setPosY);

    if (trackedObjects != null && !trackedObjects.isEmpty()) {
      simulation.selectObject(trackedObjects.get(trackedObjects.size() - 1));
      simulation.lastHighlightedObject.debug();
      objectInteract();
    }
    
  }
