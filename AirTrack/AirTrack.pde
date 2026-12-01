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

ObjectClass test;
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
    test.debug();
}

void draw() {
    background(0); //temp bg
    
    weather.snow();
    weather.rain();
    weather.storm();

    x_t++;
    test.Position = new PVector(x_t, 100);
    test.rotation = x_t;
    test.draw();
}
