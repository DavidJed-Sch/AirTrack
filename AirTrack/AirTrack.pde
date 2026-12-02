// This is the main Processing file.

//GLOBAL VARIABLES
Weather weather = new Weather("clear");
PVector[] snowPos = new PVector [200];
float[] snowSize = new float [200]; 
float[] snowSpeed = new float [200];
PVector[] rainPos = new PVector [100];
float[] rainSize = new float [100]; 
float[] rainSpeed = new float [100];
ArrayList<ObjectClass> Objects = new ArrayList<ObjectClass>(); // add object information here..
Renderer simulation = new Renderer(); // global rendering parameters


ObjectClass test;
Runway testRunway;
Airport testairport;
int x_t = 0;



void setup() {
    size(1000, 600); //temp size
    println("Hello from AirTrack!!");

    
    weather.snowvals();
    weather.rainvals();
    test = new ObjectClass(100, 100, "Test", new DrawPos[] { // float centerX, float centerY, String objectName, DrawPos[] coordinates
        new DrawPos("point", new PVector(0, 0)),
        new DrawPos("point", new PVector(50, 0)),
        new DrawPos("point", new PVector(0, 50))
    });


    Objects.add(
        new Plane(100, 150, 0, 1.5, color(230), "Test Plane1") // float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name
    );
    Objects.add(
        new Plane(100, 150, 20, 1.5, color(230), "Test Plane2") // float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name
    );
    
    testRunway = new Runway (300, 300, 300, PI,  "runwayTEst");  //float centerX, float centerY, float length, float rotation(radians), String name
    testairport = new Airport ("test"); // only takes a name
        
    test.debug();
    
}

void draw() {
    background(0); //temp bg

    for (ObjectClass obj : Objects) {
        obj.update();
        obj.draw();
    }
    weather.snow();
    weather.rain();
    weather.storm();

    x_t++;
    test.Position = new PVector(x_t, 100);
    test.rotation = (float) x_t/100;
    test.draw();
    
    testRunway.draw();
    testairport.draw();
    
}


 
void mousePressed() {    // here temporarily just testing things...
     //click to move the runway to your mouse
     float setPosX = mouseX;
     float setPosY = mouseY;
     testRunway.Position.x = setPosX;
     testRunway.Position.y = setPosY;
     simulation.scale*=0.97; // scaling works; however movement based tasks will have to be accounted for as well.
    }
