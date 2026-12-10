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
    this.velocity = new PVector (random(-2,2), random(-2,2));
    this.speed = random(10, 20);
    this.jumpiness = 30;
  }
  
  //METHODS 
  
  void drawAnimal() {
    //draws the cow 
    noStroke();
    fill (255, 0, 0);
    image( cow, this.position.x, this.position.y);
  }
  
  void move() {
   //randomly change the direction of the cow
   if (random(0,100) < this.jumpiness) {
     this.pickNewDirection(); 
   
   //add the current velocity to the position of the cow
   this.position.add(this.velocity);
  }
  }
  
  void pickNewDirection() {
    //Chooses a random angle, creates a unit vector and updates the velocity
    float randomAngle = random (0, TWO_PI);
    PVector unitVector = new PVector (cos(randomAngle), sin(randomAngle));
    this.velocity = PVector.mult(unitVector, this.speed);
  }
  
  
  void checkBoundaries() { //if the cow is ever off-screen, stop drawing it and reset position
    if (this.position.x > width+40 || this.position.x < 0-40){
      drawAnimal = false;
      this.position.x = width/2;
      this.position.y = height/2;
    }
      
    else if (this.position.y > height+40 || this.position.y < 0-40){
       drawAnimal = false;
       this.position.x = width/2;
       this.position.y = height/2;
    }
    
        
  if (!drawAnimal) 
    Emergency.setSelected(0);
  }
   
  //EVERYTHING BELOW IS USED FOR SAVING AND LOADING 
  //saves all values of the cow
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
