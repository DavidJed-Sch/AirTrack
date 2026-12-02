// drawn right side | points ->
// BOILERPLATE CODE FOR JASON TO START WORKING WITH
// PLANE WILL HAVE TO HAVE CONNECTIONS TO EITHER TAXIWAY, ATC, RUNWAY, ETC.
// It should know its location, where to land and whatnot. worst case LERP the positions for now for landing?
class Plane extends ObjectClass {
    float speed; // pixels per frame

    Plane(float centerX, float centerY, float headingDeg, float speed, color bodyColor, String name) {
        super(centerX, centerY, name);
        this.rotation = radians(headingDeg);
        this.speed = speed;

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
        // move forward along the heading for neow
        Position.x += cos(rotation) * speed;
        Position.y += sin(rotation) * speed;
    }
}
