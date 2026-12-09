// drawn right side | points ->
// BOILERPLATE CODE FOR JASON TO START WORKING WITH
// PLANE WILL HAVE TO HAVE CONNECTIONS TO EITHER TAXIWAY, ATC, RUNWAY, ETC.
// It should know its location, where to land and whatnot. worst case LERP the positions for now for landing?
class Plane extends ObjectClass {
    float speed; // pixels per frame
    int passengersonBoard = 0;
    int maxPassengers = 300;
    String status; //"docking", "boarding" etc
    float turnRate = 0;
    PVector target = null;
    PVector End = null;
    color bodyColor;
    Dock targetDock;
    Taxiway targetTaxiway;
    Runway targetRunway;
    
    Plane(float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name) {
        super(centerX, centerY, name);
        this.rotation = radians(headingDeg);
        this.speed = speed;
        this.passengersonBoard = 0;
        this.bodyColor = bodyColor;
        
        // Color difference
        color wingColor = color(red(bodyColor) * 0.75, green(bodyColor) * 0.75, blue(bodyColor) * 0.75);

        // wings and tail of plane
        addPolygon(wingColor,   4, -3,   -6, -22,  -10, -22,  -6, -3);  // left wing
        addPolygon(wingColor,   4,  3,   -6,  22,  -10,  22,  -6,  3);  // right wing
        addPolygon(wingColor, -14, -3,  -20, -10,  -22, -10, -19, -3);  // left tail
        addPolygon(wingColor, -14,  3,  -20,  10,  -22,  10, -19,  3);  // right tail

        // It is quite difficult to map out... :melt:
        // Future idea maybe? change size of body/wings for variations of the plane? can create extended classes of planes maybe.

        // body
        ShapePart body = addPolygon(bodyColor,  20, 0,  14, -3,  -18, -3,  -20, 0,  -18, 3,  14, 3);
        body.outline(color(0), 2); // black outline, 2px thick
    }




  void update() {

    if (target != null) {

        PVector dir = PVector.sub(target, Position);

        if (dist(Position.x, Position.y, target.x, target.y) <= max(speed, 1)) {

            Position.set(target.x, target.y);

            // 1. PLANE REACHES DOCK
            if ("Docking".equals(status)) {

                if (targetDock != null) {
                    targetDock.dockToPlane(this);
                }

                // Move to taxiway
                if (targetTaxiway != null) {
                    goOnTaxiway(targetTaxiway);
                }

                return;
            }

            // 2. PLANE REACHES TAXIWAY START
            if ("Taxiing".equals(status) && End != null) {

                target = End;
                End = null;
                return;
            }

            // 3. PLANE REACHES TAXIWAY END
            if ("Taxiing".equals(status) && End == null) {

                if (targetRunway != null) {
                    enterRunway(targetRunway);
                    return;
                }
            }

            // 4. PLANE REACHES RUNWAY START
            if ("Departing".equals(status) && End != null) {

                target = End;
                End = null;
                return;
            }

            // 5. PLANE REACHES RUNWAY END
            if ("Departing".equals(status) && End == null) {

                status = "Flying";
                target = null;
                targetRunway = null;
                return;
            }

            // 6. OTHER MOVEMENT
            if (End != null) {
                target = End;
                End = null;
                return;
            }

            target = null;
            return;
        }

        // Move towards target
        dir.setMag(speed);
        Position.add(dir);
        rotation = dir.heading();
        return;
    }

    // 7. NORMAL FLIGHT
    turnRate *= 0.99;
    rotation += turnRate;

    float actualSpeed = max(this.speed * 0.5,
                            this.speed - windSpeed * 0.2);

    Position.x += cos(rotation) * actualSpeed;
    Position.y += sin(rotation) * actualSpeed;
  }


   
    
    void enterRunway (Runway r){
      this.status = "Departing";
      target = r.startPoint; //r.getAbsolutePosition(0, r.runwayLength / 2);
      End = r.endPoint; //r.getAbsolutePosition(0, -r.runwayLength / 2);
    }
    
    
    void goOnTaxiway (Taxiway t){
      this.status = "Taxiing";
      target = t.startPoint; //t.getAbsolutePosition(0, r.runwayLength / 2);
      End = t.endPoint; //t.getAbsolutePosition(0, -r.runwayLength / 2);
    }
    
    
    void dock (Dock d, Taxiway t, Runway r) {
      this.status = "Docking";
      this.targetDock = d;
      this.targetTaxiway = t;
      this.targetRunway = r;

      d.dockedPlane = this;

      target = d.getAbsolutePosition(0, -100);
      End = null; //so that the airplane continues to taxiways and runways
    }
    
    JSONObject toJSON() {
        JSONObject j = super.toJSON();
        j.setFloat("speed", speed);
        j.setInt("passengers", passengersonBoard);
        j.setInt("passengersonBoard", passengersonBoard);
        j.setInt("maxPassengers", maxPassengers);
        j.setFloat("turnRate", turnRate);

        // future: add coloring
        j.setInt("bodyColor", this.bodyColor);

        j.setFloat("targetX", target == null ? -1 : target.x); // target should never be -1. but there could be a case where it is? super unlikely
        j.setFloat("targetY", target == null ? -1 : target.y);
        j.setFloat("endX", End == null ? -1 : End.x);
        j.setFloat("endY", End == null ? -1 : End.y);
        //j.setInt("targetID", target == null ? -1 : target.ID); // if we used runway as a reference so when we move planes adjust?
        return j;
    }

    void applyState(JSONObject j) { // update the variables that are randomly initialized
      super.applyState(j);
      passengersonBoard = j.getInt("passengers");
      maxPassengers = j.getInt("maxPassengers");
      turnRate = j.getFloat("turnRate");

      // update target position
      float tx = j.getFloat("targetX"), ty = j.getFloat("targetY");
      target = (tx == -1 && ty == -1) ? null : new PVector(tx, ty);
      float ex = j.getFloat("endX"), ey = j.getFloat("endY");
      End = (ex == -1 && ey == -1) ? null : new PVector(ex, ey);
    }
}
