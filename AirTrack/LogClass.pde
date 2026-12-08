// I really dont want to do this; however I need these fields for PICKLING the data!
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;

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
    
    // my test constants. likely will remove later lmao.
    // edit: I removed them
    arr.append(world);

    for (ObjectClass obj : Objects) {
        arr.append(obj.toJSON());
    }

    saveJSONArray(arr, "saves/"+saveFileName+".json");
    println("Saved " + Objects.size() + " objects to saves/" + saveFileName + ".json");
}
