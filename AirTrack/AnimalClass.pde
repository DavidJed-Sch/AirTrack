class Animal extends ObjectClass {
  
  //FIELDS
  PVector position, velocity; 
  float speed, jumpiness;
  String name;
  
  //CONSTRUCTOR 
  Animal (float x, float y) {
    super(x, y, "AnimalObject");

    this.name = "animal";
    this.position = new PVector (x, y);
    this.velocity = new PVector (random(-3,3), random(-3,3));
    this.speed = random(10, 30);
    this.jumpiness = 20;

  }
  
  //METHODS 
  
  void drawAnimal() {
    //eventually change this to an image of a HORSE!!
    noStroke();
    fill (255, 0, 0);
    square (this.position.x, this.position.y, 40);    
  }
  
  void move() {
   if (random(0,100) < this.jumpiness) {
     this.pickNewDirection(); 
   
   this.position.add(this.velocity);
  }
  }
  
  void pickNewDirection() {
    float randomAngle = random (0, TWO_PI);
    PVector unitVector = new PVector (cos(randomAngle), sin(randomAngle));
    this.velocity = PVector.mult(unitVector, this.speed);
  }
  
  void checkBoundaries() {
    if (this.position.x > width+40 || this.position.x < 0-40)
      drawAnimal = false;
      
    if (this.position.y > height+40 || this.position.y < 0-40)
       drawAnimal = false;
  }
  
  //Anaum will do this!!!!! :)
  //just basic animal movement 
  //after around 1-2 minute the animal will jsut dissappear(?)
  //no planes move while an animal is on site!
  
  JSONObject toJSON() {
    JSONObject j = super.toJSON();

    j.setString("name", name);
    j.setFloat("speed", speed);
    j.setFloat("jumpiness", jumpiness);

    j.setFloat("positionX", position.x);
    j.setFloat("positionY", position.y);

    j.setFloat("velocityX", velocity.x);
    j.setFloat("velocityY", velocity.y);

    return j;
  }

  void applyState(JSONObject j) {
    super.applyState(j);
    return;
  }
  
}//end of class
