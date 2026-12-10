
// encapsulates features needed for logging statistics and writing data for our program
class Log {
    String logType;

    Log(String logType) {
        this.logType = logType;

    }
}


class logger {
    ArrayList<Log> LogList = new ArrayList<Log>();


}


void saveAirport(String saveFileName) {
    JSONArray arr = new JSONArray();

    JSONObject world = new JSONObject();

    // save world constants
    world.setString("type", "World");
    world.setFloat("timeOfDay", timeOfDay);
    world.setInt("dayCount", dayCount);
    world.setFloat("windSpeed", windSpeed);
    world.setString("weather", CurrWeather.condition);
    world.setFloat("zoom", simulation.scale);
    
    // my test constants. likely will remove later lmao.
    // edit: I removed them
    arr.append(world);

    for (ObjectClass obj : Objects) {
        arr.append(obj.toJSON());
    }

    saveJSONArray(arr, "saves/"+saveFileName+".json");
    println("Saved " + Objects.size() + " objects to saves/" + saveFileName + ".json");
}

// needs to load the object
ObjectClass createFromJSON(JSONObject j) {
    float x = j.getFloat("x");
    float y = j.getFloat("y");
    String name = j.getString("name");
    String type = j.getString("type");

    switch (type) {
        case "Plane":
            return new Plane(x, y, 0, j.getFloat("speed"), j.getInt("bodyColor"), name);
        case "Runway":
            return new Runway(x, y, j.getFloat("runwayLength"), j.getFloat("rotation"), name);
        case "Dock":
            return new Dock(x, y, name);
        case "Airport":
            return new Airport(name);
        case "Animal":
            return new Animal(x, y);
        case "Taxiway":
            return new Taxiway(x, y, j.getFloat("taxiwayLength"),  j.getFloat("rotation"), name);
        default:
            if (!type.equals("ObjectClass"))
                println("Unknown type '" + type + "' in save file, loading as plain ObjectClass");
            return new ObjectClass(x, y, name);
    }
}


void loadAirport(String saveFileName) {
    String path = "saves/"+saveFileName+".json";
    JSONArray arr;

    try {
        arr = loadJSONArray(path);
    } catch (Exception e){
        println(" Cannot load the path: " + saveFileName + ". Does not exist");
        println(e);
        return;
    }
    Objects.clear();
    simulation.lastHighlightedObject = null; // remove all old objects
    trackedObjects.clear();

    JSONObject world = null;
    int maxID = 0;

    // pass 1: create objects + plain values
    for (int i = 0; i < arr.size(); i++) {
        JSONObject j = arr.getJSONObject(i);
        if (j.getString("type").equals("World")) {
            world = j;
            continue;
        }
        ObjectClass obj = createFromJSON(j);
        obj.applyState(j); // override the ids
        maxID = max(maxID, obj.ID);
    }
    IDCount = maxID; // new objects continue after the highest saved ID

    // pass 2: get real objects from stored iD
    for (int i = 0; i < arr.size(); i++) {
        JSONObject j = arr.getJSONObject(i);
        if (j.getString("type").equals("World")) continue;
        try {
            getObjectByID(j.getInt("id")).resolveID(j); // can return null...
        } catch (Exception e) {
            println("non-fatal ERR: Could not find any object for ID: " + j.getInt("id"));
        }
    }

    if (world != null) {
        timeOfDay = world.getFloat("timeOfDay");
        dayCount = world.getInt("dayCount");
        CurrWeather.condition = world.getString("weather");
        windSpeed = world.getFloat("windSpeed");
        Wind_Speed.setValue(windSpeed);
        simulation.scale = world.getFloat("zoom");
    }

    for (ObjectClass obj : Objects) { // THIS WAS THE MAIN BUG. forgot to add this :sob:
        if (obj instanceof Airport) {
            String keepName = userAirport.name;
            userAirport = (Airport) obj;
            userAirport.name = keepName;
        }
    }

    println("Debug: Loaded " + Objects.size() + " objects from saves/" + saveFileName + ".json");
}
