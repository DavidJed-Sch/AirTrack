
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
    ObjectClass lastHighlightedObject = null;

    ArrayList<ObjectClass> findObjectsInPoint(float xPos, float yPos) {
        ArrayList<ObjectClass> foundObjects = new ArrayList<ObjectClass>();

        //printArray(Objects);
        for (ObjectClass objectItem : Objects) {
            //println(objectItem.isPointInObject(xPos, yPos));
            if (objectItem.isPointInObject(xPos, yPos))
                foundObjects.add(objectItem);

        }
        return foundObjects; // last item in order is PRIORITY by draw engine
    }

    void selectObject(ObjectClass objectItem) {
        if (lastHighlightedObject != null)
            lastHighlightedObject.highlighted = false;
        objectItem.highlighted = true;
        lastHighlightedObject = objectItem;
        redraw();
    }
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
    boolean highlighted = false;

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
        // check to see if we highlighted object
        if (highlighted) {
            stroke(color(255));
            strokeWeight(2);
        }

        beginShape();
        for (DrawPos p : points) {
            if (p.drawType.equals("curve")) {
                curveVertex(p.pos.x, p.pos.y);
            } else if (p.drawType.equals("point")) {
                vertex(p.pos.x, p.pos.y);
            }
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
    boolean highlighted;
    
    // void ObjectClass() { // test one ?
    //    return;
    //}

    // default constructor | empty object stuff for testing
    ObjectClass(float centerX, float centerY, String objectName) {
        this.Position = new PVector(centerX, centerY);
        this.ID = incremementID();
        this.objectName = objectName;
        this.visible = true;
        this.highlighted = false;
        Objects.add(this);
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

    PVector getAbsolutePosition(float xPos, float yPos) { // return a PVector, with absolute positions
        // this essentially does what draw function does; however this is manual implementation so we can get the true coordinates
        // might replace the matrix tools with this function for simplicity so I dont have to update both.

        // rotate object
        float xPosR = (xPos * cos(this.rotation)) - (yPos * sin(this.rotation)); // quite useful we learned this!
        float yPosR = (xPos * sin(this.rotation)) + (yPos * cos(this.rotation));

        // translate and scale object
        return new PVector(
            (Position.x + xPosR) * simulation.scale,
            (Position.y + yPosR) * simulation.scale
        );

    }



    // Even-odd rule
    // https://en.wikipedia.org/wiki/Point_in_polygon -- in case anyone is interested in also reading it!!
    boolean isPointInObject(float xPos, float yPos) {
        boolean isInsideAnywhere = false;
        if (!this.visible)
            return false; // dont check invisible objects.

        for (ShapePart shape : parts) {

            boolean isInsidePart = false; // might not be needed
            DrawPos coord2DrawPos = shape.points[shape.points.length - 1]; // get last point in polygon (p2 = p1 - 1)
            PVector coord2 = getAbsolutePosition(coord2DrawPos.pos.x, coord2DrawPos.pos.y);
            
            for (DrawPos coord1DrawPos : shape.points) {
                // find intersections within the y dimention.
                PVector coord1 = getAbsolutePosition(coord1DrawPos.pos.x, coord1DrawPos.pos.y); // 
                boolean crossesY = (coord1.y > yPos) != (coord2.y > yPos); // is point between 2 coordinates

                if (crossesY) {
                    float intersectX = (coord2.x - coord1.x) * (yPos - coord1.y) / (coord2.y - coord1.y) + coord1.x; // Linear interpolate point coordinates

                    if (intersectX > xPos)
                        isInsidePart = !isInsidePart;
                }
                coord2 = coord1;

            }
            if (isInsidePart) {
                isInsideAnywhere = true;
                return isInsideAnywhere; // skip redundant checks, unless we want to know the EXACT parts point intersects in object
            }
        }


        return isInsideAnywhere;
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
            if (this.highlighted) {
                part.highlighted = true;
            } else {
                part.highlighted = false;

            }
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

    // NOTE TO ANAUM, JASON: WHEN OVERRIDING THIS CLASS, MAKE 
    JSONObject toJSON() { // using JSON to store data nicely cuz wdym theres so much data :SOB:
        JSONObject j = new JSONObject();
        j.setString("type", getClass().getSimpleName()); // "Plane", "Runway", etc...
        j.setInt("id", ID); // cant store objects, so we store our OWN references of their ID
        j.setString("name", objectName);
        j.setFloat("x", Position.x);
        j.setFloat("y", Position.y);
        j.setFloat("rotation", rotation);
        j.setBoolean("visible", visible);
        return j;
    }

    void loadJSON(JSONObject j) {
        ID = j.getInt("id");
        Position.set(j.getFloat("x"), j.getFloat("y"));
        rotation = j.getFloat("rotation");
        visible = j.getBoolean("visible");
    }

    void applyState(JSONObject j) {
        ID = j.getInt("id");
        Position.set(j.getFloat("x"), j.getFloat("y"));
        rotation = j.getFloat("rotation");
        visible = j.getBoolean("visible");

        if (j.hasKey("parts")) { // render shapes 
            parts = new ArrayList<ShapePart>();

            JSONArray partsJ = j.getJSONArray("parts");

            for (int i = 0; i < partsJ.size(); i++) { // if custom made. (ShapePart)
                JSONObject pj = partsJ.getJSONObject(i);
                JSONArray pts = pj.getJSONArray("points");
                DrawPos[] points = new DrawPos[pts.size()];

                for (int k = 0; k < pts.size(); k++) { // DrawType
                    JSONObject dp = pts.getJSONObject(k);
                    points[k] = new DrawPos(dp.getString("drawType"), new PVector(dp.getFloat("x"), dp.getFloat("y")));
                }

                ShapePart part = addShape(points, pj.getInt("fill"));


                if (pj.getBoolean("hasStroke"))
                    part.outline(pj.getInt("strokeColor"), pj.getFloat("strokeW"));

            }
        }
    }

    void resolveID(JSONObject j) { // temp features. but would resolve ID mismatches.
        //println("BUG: All object classes should have this initialized!!");
        //println("Object name: " + this.objectName);
    }
}