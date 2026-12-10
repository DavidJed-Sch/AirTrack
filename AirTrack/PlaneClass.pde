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
    int satisfaction;
    Dock targetDock;
    Taxiway targetTaxiway;
    Runway targetRunway;

    // taxi system
    ArrayList<PVector> path = null; // points rendered that plane will follow (queued pathfinding)
    int pathIndex = 0;
    Dock assignedDock;
    Runway assignedRunway;
    float boardProgress = 0;
    float boardSeconds = 0;   // proprietary algorithm called "randomness" works best. Don't tell the consumers!
    int targetPassengers = 0; // same here.. super duper advanced!
    
    Plane(float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name) {
        super(centerX, centerY, name);
        this.rotation = radians(headingDeg);
        this.speed = speed;
        this.passengersonBoard = 0;
        this.bodyColor = bodyColor;
        this.satisfaction = int(random(4, 10));
        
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

    // circle until the airport gives us a runway + dock
    if ("Holding".equals(status)) {
        rotation += 0.08; // sum number for now; maybe in future release update it?
        Position.x += cos(rotation) * speed;
        Position.y += sin(rotation) * speed;
        if (frameCount % 60 == 0) // simulates ATC clearance and wait times..
            userAirport.requestLanding(this);
        return;
    }

    if ("Boarding".equals(status)) {
        board();
        return;
    }

    if (path != null) {
        followPath();
        return;
    }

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

    // Airport.requestLanding | plane should have reserved hopefully
    void land(Runway r, Dock d, ArrayList<PVector> path) {
      assignedRunway = r;
      assignedDock = d;
      this.path = path;
      pathIndex = 0;
      status = "Landing";
    }

    void followPath() {
      
      if ("Departing".equals(status) && pathIndex >= path.size() - 3 && assignedRunway.occupiedBy != this) { // nullpointer exception here when loading. FREAK ME
        if (userAirport.isTaken(assignedRunway.occupiedBy, this))
          return;
        assignedRunway.occupiedBy = this;
      }

      PVector p = path.get(pathIndex);
      float stepSpeed = (pathIndex == 0) ? speed : speed * 0.5; // plane should go taxispeeds
      if (dist(Position.x, Position.y, p.x, p.y) > stepSpeed) {
        PVector dir = PVector.sub(p, Position);
        dir.setMag(stepSpeed);
        Position.add(dir);
        rotation = dir.heading();
        return;
      }

      Position.set(p.x, p.y);
      pathIndex++;

      if ("Landing".equals(status) && pathIndex == 2) { // left ruinway
        assignedRunway.occupiedBy = null;
        status = "Taxiing";
      }
      if ("Departing".equals(status) && pathIndex == 2 && assignedDock.dockedPlane == this) // left the dock
        assignedDock.dockedPlane = null;

      if (pathIndex >= path.size()) {
        if ("Departing".equals(status)) {
          assignedRunway.occupiedBy = null;
          status = "Flying";
          path = null;
          float[] turns = {0, 0, 0.01, -0.01};
          turnRate = turns[int(random(turns.length))];
        } else {
          status = "Boarding";
          boardProgress = 0;
          boardSeconds = random(4, 10);
          targetPassengers = int(random(maxPassengers * 0.7, maxPassengers));
        }
      }
    }

    void board() {
      boardProgress = min(1, boardProgress + 1.0 / (boardSeconds * frameRate));
      passengersonBoard = int(targetPassengers * boardProgress);

      if (boardProgress >= 1) {
        ArrayList<PVector> reversed = new ArrayList<PVector>(); // reverse order since thats the way we laeve
        for (int i = path.size() - 1; i >= 0; i--)
            reversed.add(path.get(i));
        path = reversed;

        path.add(assignedRunway.getAbsolutePosition(0, -assignedRunway.runwayLength / 2));
        pathIndex = 1; // 0 is the current dock
        status = "Departing";
      }
    }

    void enterRunway (Runway r){
      this.status = "Departing";
      target = r.startPoint; //r.getAbsolutePosition(0, r.runwayLength / 2);
      End = r.endPoint;
    }
    
    
    void goOnTaxiway (Taxiway t){ // same idea as above
      this.status = "Taxiing";
      target = t.startPoint;
      End = t.endPoint;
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
        // HOLY CRAP THIS TOOK FOREVER TO FIGURE OUT BUGS IN :SOB:
        JSONObject j = super.toJSON();
        j.setFloat("speed", speed);
        j.setInt("passengers", passengersonBoard);
        j.setInt("passengersonBoard", passengersonBoard);
        j.setInt("maxPassengers", maxPassengers);
        j.setFloat("turnRate", turnRate);
        j.setInt("satisfaction", satisfaction);

        // future: add coloring
        j.setInt("bodyColor", this.bodyColor);

        j.setFloat("targetX", target == null ? -1 : target.x); // target should never be -1. but there could be a case where it is? super unlikely
        j.setFloat("targetY", target == null ? -1 : target.y);
        j.setFloat("endX", End == null ? -1 : End.x);
        j.setFloat("endY", End == null ? -1 : End.y);

        j.setInt("targetTaxiwayID", targetTaxiway == null ? -1 : targetTaxiway.ID);

        // taxi system
        if (status != null) j.setString("status", status);
        j.setInt("pathIndex", pathIndex);
        j.setFloat("boardProgress", boardProgress);
        j.setFloat("boardSeconds", boardSeconds);
        j.setInt("targetPassengers", targetPassengers);
        j.setInt("assignedDockID", assignedDock == null ? -1 : assignedDock.ID);
        j.setInt("assignedRunwayID", assignedRunway == null ? -1 : assignedRunway.ID);
        if (path != null) {
            JSONArray pts = new JSONArray();
            for (PVector pt : path) {
                JSONObject pj = new JSONObject();
                pj.setFloat("x", pt.x);
                pj.setFloat("y", pt.y);
                pts.append(pj);
            }
            j.setJSONArray("path", pts);
        }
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

      // taxi system (defaults so old saves still load)
      status = j.getString("status", null);
      pathIndex = j.getInt("pathIndex", 0);
      boardProgress = j.getFloat("boardProgress", 0);
      boardSeconds = j.getFloat("boardSeconds", 0);
      targetPassengers = j.getInt("targetPassengers", 0);
      path = null;
      if (j.hasKey("path")) {
          path = new ArrayList<PVector>();
          JSONArray pts = j.getJSONArray("path");
          for (int i = 0; i < pts.size(); i++)
              path.add(new PVector(pts.getJSONObject(i).getFloat("x"), pts.getJSONObject(i).getFloat("y")));
      }
    }

    void resolveID(JSONObject j) {
        super.applyState(j);

        // fix IDs
        targetTaxiway = (Taxiway) getObjectByID(j.getInt("targetTaxiwayID", -1));
        targetRunway = (Runway) getObjectByID(j.getInt("targetRunwayID", -1));

        // for taxiing
        assignedDock = (Dock) getObjectByID(j.getInt("assignedDockID", -1));
        if (assignedDock != null && !"Departing".equals(status))
            assignedDock.dockedPlane = this;

        assignedRunway = (Runway) getObjectByID(j.getInt("assignedRunwayID", -1));
        if (assignedRunway != null && ("Landing".equals(status) || "Departing".equals(status)))
            assignedRunway.occupiedBy = this;
    }
}
