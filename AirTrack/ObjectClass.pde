// everything rendered will reference this code here.
/*
Class: Object   //all drawn objects will be an extension of this

Fields 
    PVector Position 
    PVector Shape[] // this will be a custom shape object with points
    Image  //could be a custom loaded image of objects instead
    PVector Scale   // x,y size constraints for the image
    Int ID     //Custom ID that's unique to the object

Methods

    Void draw()
    Void debug()    //general debugging information
    Void update()  // called on heartbeat(?)
*/

class ObjectClass () {
    PVector Position;
    PVector Shape[]; // point coordinates
    String ImageDir = null; // not existant for now
    PVector Scale;
    int ID;
    
    void ObjectClass() { // constructor
        return;
    }


    void draw() { // any screen related functions


    }


    void update() { // yadda yiddy yadoo heartbeats


    }
}