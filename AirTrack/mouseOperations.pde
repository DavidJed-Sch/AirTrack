void mousePressed() {
    float setPosX = mouseX;
    float setPosY = mouseY;
            
    placeObject(setPosX, setPosY);
    
    trackedObjects = simulation.findObjectsInPoint(setPosX, setPosY);

    if (trackedObjects != null && !trackedObjects.isEmpty()) {                  
      simulation.selectObject(trackedObjects.get(trackedObjects.size() - 1));
      simulation.lastHighlightedObject.debug();
      objectInteract();
    }   
  }
  
  
  void mouseDragged() {
       updatePosition();     
  }
