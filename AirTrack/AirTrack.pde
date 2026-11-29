// This is the main Processing file.

//GLOBAL VARIABLES
Weather weather = new Weather("clear");
PVector[] snowPos = new PVector [200];
float[] snowSize = new float [200]; 
float[] snowSpeed = new float [200];
PVector[] rainPos = new PVector [100];
float[] rainSize = new float [100]; 
float[] rainSpeed = new float [100];


void setup() {
    size(1000, 600); //temp size
    println("Hello from AirTrack!!");

    
    weather.snowvals();
    weather.rainvals();
}

void draw() {
    background(0); //temp bg
    
    weather.snow();
    weather.rain();
    weather.storm();
}
