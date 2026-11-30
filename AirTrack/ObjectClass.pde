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
int IDCount = 0; // global increase counter
int incremementID() { // maybe just do it manugally but idk if we want more stuff to happen :melt:
    IDCount +=1;
    return IDCount
}

class ObjectClass () {
    record drawPos(String drawType, PVector pos) {} // boilerplate class for just to draw

    PVector Position;
    ArrayList<drawPos> coordinates = new ArrayList<>(); // point coordinates
    //ArrayList<drawPos> coordinates; // in case the above doesnt work?
    String ImageDir = null; // not existant for now
    PVector Scale;
    int ID;
    String ObjectName;

    
    // void ObjectClass() { // test one ?
    //    return;
    //}
    ObjectClass(float centerX, float centerY, String name, ArrayList<drawPos> coordinates) { // real constructor
        this.coordinates = coordinates; // test
        this.Position = new PVector(centerX, centerY);
        this.ID = incremementID();
        this.ObjectName = name;

    }


    void draw() { // any screen related functions
        // TODO: Center around the center point!!!
        //          ALSO SCALING

        beginShape();
        for (drawPos coordinates : ObjectDrawCoordinates) {
            if (coordinates.drawType.equals("curve")) {
                curveVertex(coordinates.pos.x, coordinates.pos.y);

            } else if (coordinates.drawType.equals("point")) {
                Vertex(coordinates.pos.x, coordinates.pos.y);
            } // im not doing bezier because we dont really need it right now | maybe in future update?

        }
        endShape(CLOSE);

    }


    void update() { // yadda yiddy yadoo heartbeats
        this.draw() // for now

    }
}