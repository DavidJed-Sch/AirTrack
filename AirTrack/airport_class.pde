boolean debugPaths = false; // for myself to see what im doing LMAO

class Airport extends ObjectClass {
  
  //FIELDS 
  ArrayList <ObjectClass> airComponents;    //includes runways, planes, docks etc
  ArrayList <Dock> allDocks;
  ArrayList <Taxiway> allTaxiways;
  ArrayList <Runway> allRunways;
  int numPeople;
  String name;
  // maybe make this a list of ids/strings? I have a function to get the object by ID & Name :melt:
 
 
  //CONSTRUCTOR
  Airport (String name){
   super( width/2, height/2, name); 
   this.name = name;
   this.airComponents = new ArrayList();
   this.allDocks = new ArrayList();
   this.allTaxiways = new ArrayList();
   this.allRunways = new ArrayList();
  }
  
  //METHODS
  void addComponent (ObjectClass obj) {
    this.airComponents.add(obj);
    print(airComponents);
  }//end of method  
  
  
  
  void passengerFlow() {
    if (millis() - prevPassengerBatch >= newPassengerTimeInterval) {  //if enough time has passed for new arrivals

    prevPassengerBatch = millis();
    int thisBatch = int(random(5, 31));    //5-30 arrivals at a time

    thisBatch = min(thisBatch, totalPassengers - passengersCreated);  //makes sure no new passengers go over capacity

    //checking which docks have roomms for passengers
    ArrayList<Dock> availableDocks = new ArrayList<Dock>();

    for (int i =0; i < this.allDocks.size(); i++) {

      if (this.allDocks.get(i).peopleWaiting < this.allDocks.get(i).capacity) {
        availableDocks.add(this.allDocks.get(i));
      }
    }

    //moving waiting passengers in to docks
    for (int i = 0; i < thisBatch; i++) {

      if (availableDocks.size() == 0)      //if there are no available docks, don't do anything
        break;

      int randomDock = int(random(availableDocks.size()));   //otherwise distribute them into random docks

      Dock selectedDock = availableDocks.get(randomDock);

      selectedDock.peopleWaiting += 1;
      passengersCreated += 1;

      if (selectedDock.peopleWaiting >= selectedDock.capacity) {  //if a dock reaches capacity, they are no longer receiving fliers
        availableDocks.remove(randomDock);
      }
    }
  }
  }

  JSONObject toJSON() {
    JSONObject j = super.toJSON();
    JSONArray ids = new JSONArray();
    for (ObjectClass obj : airComponents)
      ids.append(obj.ID); // references -> IDs
    j.setJSONArray("components", ids);
  
    ids = new JSONArray();
    for (Dock obj : allDocks)
      ids.append(obj.ID); // references -> IDs
    j.setJSONArray("allDocks", ids);

    ids = new JSONArray();
    for (Taxiway obj : allTaxiways)
      ids.append(obj.ID); // references -> IDs
    j.setJSONArray("allTaxiways", ids);

    ids = new JSONArray();
    for (Runway obj : allRunways)
      ids.append(obj.ID); // references -> IDs
    j.setJSONArray("allRunways", ids);
    return j;
  }

  void resolveID(JSONObject j) {
    airComponents.clear();
    JSONArray ids = j.getJSONArray("components");
    for (int i = 0; i < ids.size(); i++) {
      ObjectClass obj = getObjectByID(ids.getInt(i));
      if (obj != null)
        airComponents.add(obj);
    }
    // store all teh additional things anaum added into the save file.
    // I really wonder if I could've made it automatic and not this tedious :sob:
    // I feel like a legacy code maintainer just writing away teh save system.
    // NOTE: IT IS NOT BACKWARDS COMPATIBLE: MAKE SURE TO UPDATE ALL YOUR SAVES.
    // If you cant tell im lowk losing it hahah (NOTHING IS SAVING FOR THE LIFE OF IT)
    // Update: I always overlooked some stupid line of code; should work now? maybe there will be some error but thats why its alpha!
    // D.J

    allDocks.clear();
    ids = j.getJSONArray("allDocks");
    for (int i = 0; i < ids.size(); i++) {
      ObjectClass obj = getObjectByID(ids.getInt(i));
      if (obj != null && obj instanceof Dock)
        allDocks.add((Dock) obj);
    }

    allTaxiways.clear();
    ids = j.getJSONArray("allTaxiways");
    for (int i = 0; i < ids.size(); i++) {
      ObjectClass obj = getObjectByID(ids.getInt(i));
      if (obj != null && obj instanceof Taxiway)
        allTaxiways.add((Taxiway) obj);
    }

    allRunways.clear();
    ids = j.getJSONArray("allRunways");
    for (int i = 0; i < ids.size(); i++) {
      ObjectClass obj = getObjectByID(ids.getInt(i));
      if (obj != null && obj instanceof Runway)
        allRunways.add((Runway) obj);
    }
  // ArrayList <Dock> allDocks;
  // ArrayList <Taxiway> allTaxiways;
  // ArrayList <Runway> allRunways;

    printArray(allDocks);
    printArray(allRunways);
    printArray(allTaxiways);
    print(airComponents);
  }

  Dock getFreeDock() {
    for (Dock d : allDocks){
      if (d.dockedPlane == null)
        return d;
    }
    return null;
  }
  Runway getFreeRunway() {
    for (Runway r : allRunways){
      if (r.occupiedBy == null)
       return r; 
      }
    return null;
  }
  Taxiway getNearestTaxiway(PVector from) {
    Taxiway best = null;
    for (Taxiway t : allTaxiways) {
      if (best == null || PVector.dist(from, t.startPoint) < PVector.dist(from, best.startPoint))
        best = t;
    }
    return best;
  }

  // for taxi linking
  ArrayList<ObjectClass> taxiObjects() {
    ArrayList<ObjectClass> objs = new ArrayList<ObjectClass>();
    objs.addAll(allRunways);
    objs.addAll(allTaxiways);
    objs.addAll(allDocks);
    return objs;
  }

  // average points to make it seem "connected" (I cant think of a better system rn :sob:)
  // TODO: Future releases maybe add a better node system?
  PVector linkPoint(ObjectClass a, ObjectClass b) {
    PVector sum = new PVector();
    int count = 0;
    for (int k = 0; k < 2; k++) {
      ObjectClass from = (k == 0) ? a : b;
      ObjectClass other = (k == 0) ? b : a;
      for (ShapePart part : from.parts) {
        for (DrawPos p : part.points) {
          PVector abs = from.getAbsolutePosition(p.pos.x, p.pos.y);
          if (other.isPointInObject(abs.x, abs.y)) {
            sum.add(abs);
            count++;
          }
        }
      }
    }
    return count == 0 ? null : sum.div(count);
  }

  // make sure reservation isnt deadlocked and stuck.
  boolean isTaken(Plane holder, Plane asker) {
    return holder != null && holder != asker && Objects.contains(holder);
  }

  // search away from runway landed
  // search down the parent
  // This was adapted from a solution I saw with hashmaps and implemented.
  // Note to teammates: high level overview for you guys is that we just use runway
  // as the highest point, and recursively work backwards from the objects we find, and if its a dock
  // we check to see if its available; then write down the path we took to get there as the array.
  // we then check to see if any object is taxiing, and then chain.
  ArrayList<ObjectClass> findChainToDock(Runway start, Plane p) {

    ArrayList<ObjectClass> found = new ArrayList<ObjectClass>(); // every object reached, in search order
    ArrayList<Integer> parent = new ArrayList<Integer>();        // parent.get(i) = index in found we came from
    found.add(start);
    parent.add(-1); // runway is the highest point

    for (int i = 0; i < found.size(); i++) {
      ObjectClass cur = found.get(i);


      if (cur instanceof Dock && !isTaken(((Dock) cur).dockedPlane, p)) {
        ArrayList<ObjectClass> chain = new ArrayList<ObjectClass>();
        
        for (int k = i; k != -1; k = parent.get(k))
          chain.add(0, found.get(k)); // walk backwards to follow the chain till we reach highest point -1
        return chain;

      }

      for (ObjectClass o : taxiObjects()) {

        if (!found.contains(o) && linkPoint(cur, o) != null) { // can be null
          found.add(o);
          parent.add(i);

        }
      }
    }
    return null;
  }

  // a plane may only land if a runway is free AND a dock can be reached from it (otherwise its useless)
  boolean requestLanding(Plane p) {
    for (Runway r : allRunways) {
      if (isTaken(r.occupiedBy, p))
        continue;
      ArrayList<ObjectClass> chain = findChainToDock(r, p);
      if (chain == null)
        continue;

      // path: runway -> dock (with steps between so it doesnt just teleport like before lmao)
      ArrayList<PVector> path = new ArrayList<PVector>();
      path.add(r.getAbsolutePosition(0, r.runwayLength / 2));
      for (int i = 1; i < chain.size(); i++)
        path.add(linkPoint(chain.get(i - 1), chain.get(i)));
      Dock d = (Dock) chain.get(chain.size() - 1);
      path.add(d.getAbsolutePosition(0, 0));

      r.occupiedBy = p; // reserve 
      d.dockedPlane = p;
      p.land(r, d, path);
      return true;
    }
    return false;
  }

  void draw() {
    super.draw();


    // Anything past this is for my OWN personal needs as a dev.
    // Rather than guessing I figured it might acc be good to visualize the paths
    // upd: I AM SO DONE
    // ITS 10:08PM
    ArrayList<ObjectClass> objs = taxiObjects();
    noStroke();
    fill(255, 220, 0);
    for (int i = 0; i < objs.size(); i++) {
      for (int k = i + 1; k < objs.size(); k++) {
        PVector l = linkPoint(objs.get(i), objs.get(k));
        if (l != null)
          circle(l.x, l.y, 10);
      }
    }

    // debug code for myself
    // remaining path of every plane
    if (!debugPaths || this != userAirport)
      return;
    stroke(0, 200, 255);
    strokeWeight(2);
    for (ObjectClass o : Objects) {
      if (o instanceof Plane && ((Plane) o).path != null) {
        Plane p = (Plane) o;
        PVector prev = p.Position;
        for (int i = p.pathIndex; i < p.path.size(); i++) {
          line(prev.x, prev.y, p.path.get(i).x, p.path.get(i).y);
          prev = p.path.get(i);
        }
      }
    }
    noStroke();
  }
}

