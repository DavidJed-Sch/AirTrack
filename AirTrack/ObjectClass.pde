
// everything rendered will reference this code here.
/*
Class: Object   //all drawn objects will be an extension of this

Fields 
    PVector Position 
    ShapePart[] parts // each part is a shape (list of points) with its own colors
    Image  //could be a custom loaded image of objects instead
    PVector Scale   // x,y size constraints for the image
    Int ID     //Custom ID that's unique to the object
    float rotation // radians, 0 = pointing right (+x)

Methods

    Void draw()
    Void debug()    //general debugging information
    Void update()  // called on heartbeat(?)

    Shape helpers (RELATIVE TO CENTER)
    addShape(points, fill)        // custom list of DrawPos
    addRect(cx, cy, w, h, fill)   // rectangle centered on (cx, cy) | Good for debugging!
    addPolygon(fill, x1,y1, x2,y2, ...)  // quick polygon from number pairs | makes my life easier when converting a LOT of stuff


Class ShapePart
Fields:
    DrawPos[] points
    color fillColor
    color strokeColor
    float strokeW // width
    boolean hasStroke
Methods:
    void Outline() // create outline around shape
    void draw() // drawing logic of SHAPES here; draw in function calls these
*/

int IDCount = 0; // global increase counter
int incremementID() { // maybe just do it manugally but idk if we want more stuff to happen :melt:
    IDCount +=1;
    return IDCount;
}


ObjectClass getObjectByName(String name) { // O(N)
    for (ObjectClass objectItem : Objects) {
        if (objectItem.objectName.equals(name)) {
            return objectItem;
        }
    }
    return null; // sometimes none can be found
}

ObjectClass getObjectByID(int ID) { // O(N)
    for (ObjectClass objectItem : Objects) {
        if (objectItem.ID == ID) {
            return (ObjectClass) objectItem;
        }
    }
    return null; 
}

class Renderer { // this just encapsulates all rendering-based functions for like getting objects by id or string.
    float scale = 1.0;
    float globalX = 0;
    float globalY = 0; 


}


class DrawPos {
    String drawType;
    PVector pos;

    DrawPos(String drawType, PVector pos) {
        this.drawType = drawType;
        this.pos = pos;
    }
}

// Shapes inside Object class
class ShapePart {
    DrawPos[] points;
    color fillColor;
    color strokeColor = color(0);
    float strokeW = 1;
    boolean hasStroke = false; // no outline by default

    ShapePart(DrawPos[] points, color fillColor) {
        this.points = points;
        this.fillColor = fillColor;
    }

    // highlighting if selected (future)
    void outline(color c, float weight) {
        hasStroke = true;
        strokeColor = c;
        strokeW = weight;
    }

    void draw() {
        fill(fillColor);
        if (hasStroke) {
            stroke(strokeColor);
            strokeWeight(strokeW);
        } else {
            noStroke();
        }

        beginShape();
        for (DrawPos p : points) {
            if (p.drawType.equals("curve")) {
                curveVertex(p.pos.x, p.pos.y);
            } else if (p.drawType.equals("point")) {
                vertex(p.pos.x, p.pos.y);
            } // im not doing bezier because we dont really need it right now | maybe in future update?
        }
        endShape(CLOSE);
    }
}

class ObjectClass {

    PVector Position;
    float rotation = 0; // radians | for rotation matrix
    ArrayList<ShapePart> parts = new ArrayList<ShapePart>(); // drawn in the order they're added
    String ImageDir = null; // not existant for now
    PVector Scale; // Scaling in full release when I get to it; better to have than not :yum:
    int ID;
    String objectName;
    boolean visible; // seems important to add as well
    
    // void ObjectClass() { // test one ?
    //    return;
    //}

    // default constructor | empty object stuff for testing
    ObjectClass(float centerX, float centerY, String objectName) {
        this.Position = new PVector(centerX, centerY);
        this.ID = incremementID();
        this.objectName = objectName;
        this.visible = true;
    }

    // adds a simple custom shape inside the object
    ObjectClass(float centerX, float centerY, String objectName, DrawPos[] coordinates) {
        this(centerX, centerY, objectName); // handy trick
        addShape(coordinates, color(255));
    }

    // adding the ShapeParts;
    ShapePart addShape(DrawPos[] points, color fillColor) {
        ShapePart part = new ShapePart(points, fillColor);
        parts.add(part);
        return part;
    }

    ShapePart addRect(float cx, float cy, float w, float h, color fillColor) {
        return addPolygon(fillColor,
            cx - w/2, cy - h/2,
            cx + w/2, cy - h/2,
            cx + w/2, cy + h/2,
            cx - w/2, cy + h/2);
    }

    // https://stackoverflow.com/questions/6062618/java-unpacking-argument-lists | quite useful!
    ShapePart addPolygon(color fillColor, float... xy) {
        DrawPos[] points = new DrawPos[xy.length / 2];
        for (int i = 0; i < points.length; i++) {
            points[i] = new DrawPos("point", new PVector(xy[i*2], xy[i*2 + 1]));
        }
        return addShape(points, fillColor);
    }

    void draw() { // any screen related functions
        // TODO: SCALING eventually ?
        if (this.visible == false)
            return;
        pushMatrix();
        translate(Position.x * simulation.scale, Position.y * simulation.scale); // centerize!! (0,0) is now the object's position
        rotate(rotation); // spin everything after this around that point | I love the matrix operations!!
        scale(simulation.scale);
        for (ShapePart part : parts) {
            part.draw();
        }
        popMatrix();
    }

    void update() { // yadda yiddy yadoo heartbeats

    }

    void debug() { // debugging for myself during testing and maybe later who knows :eyes:
        println("Object ID: " + ID);
        println("Object Name: " + objectName);
        println("Position: " + Position);
        println("Coordinates: " + parts.size());
    }
}