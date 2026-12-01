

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
    return IDCount;
}

class DrawPos {
    String drawType;
    PVector pos;

    DrawPos(String drawType, PVector pos) {
        this.drawType = drawType;
        this.pos = pos;
    }
}

class ObjectClass {

    PVector Position;
    drawPos[] coordinates = new ArrayList<>(); // point coordinates
    //ArrayList<drawPos> coordinates; // in case the above doesnt work?
    String ImageDir = null; // not existant for now
    PVector Scale;
    int ID;
    String objectName;

    
    // void ObjectClass() { // test one ?
    //    return;
    //}
    ObjectClass(float centerX, float centerY, String objectName, drawPos[] coordinates) { // real constructor
        this.coordinates = coordinates; // test
        this.Position = new PVector(centerX, centerY);
        this.ID = incremementID();
        this.objectName = objectName;

    }


    void draw() { // any screen related functions
        // TODO: Center around the center point!!!
        //          ALSO SCALING eventually ?

        beginShape();
        for (drawPos shapeInfoPoint : coordinates) {
            if (shapeInfoPoint.drawType.equals("curve")) {
                curveVertex(shapeInfoPoint.pos.x, shapeInfoPoint.pos.y);

            } else if (shapeInfoPoint.drawType.equals("point")) {
                Vertex(shapeInfoPoint.pos().x + Position.x, shapeInfoPoint.pos().y + Position.y);
            } // im not doing bezier because we dont really need it right now | maybe in future update?

        }
        endShape(CLOSE);

    }


    void update() { // yadda yiddy yadoo heartbeats

    }

    void debug() { // debugging for myself during testing and maybe later who knows :eyes:
        println("Object ID: " + ID);
        println("Object Name: " + ObjectName);
        println("Position: " + Position);
        println("Coordinates: " + coordinates.size());
    }
}