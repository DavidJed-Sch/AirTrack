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
    
    Plane(float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name) {
        super(centerX, centerY, name);
        this.rotation = radians(headingDeg);
        this.speed = speed;
        this.passengersonBoard = (int) round(random(this.maxPassengers));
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
        PVector dir = PVector.sub(target, Position);      //From plane to centre of runway     
        
        if (dist(Position.x, Position.y, target.x, target.y) <= max(speed, 1)){
          Position.set(target.x, target.y);
          
          if (End != null){
            target = End;
            End = null;
            return;
          }
          
          speed = 0;
          target = null;
          visible = false;
          return;
        }
        
        dir.setMag(speed); //set to speed
        Position.add(dir); //move closer to the runway
        rotation = dir.heading(); //plane still faces the right way
        return;
      }
      
        turnRate *= 0.99;
        rotation += turnRate;
        // move forward along the heading for now
        float actualSpeed = max(this.speed*0.5, this.speed - windSpeed*0.2);    //makes windspeed affect plane movement a bit
        Position.x += cos(rotation) * actualSpeed;
        Position.y += sin(rotation) * actualSpeed;
    }
   
    
    void land(Runway r){
      target = r.getAbsolutePosition(0, r.runwayLength / 2);
      End = r.getAbsolutePosition(0, -r.runwayLength / 2);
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
