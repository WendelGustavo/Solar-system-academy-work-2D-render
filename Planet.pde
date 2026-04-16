// Learning Processing
// Daniel Shiffman
// http://www.learningprocessing.com

// Example 14-18: Object-oriented solar system

class Planet {
  float theta;      // Rotation around sun
  float diameter;   // Size of planet
  float distance;   // Distance from sun
  float orbitspeed; // Orbit speed
  color c;          // Planet color

  Moon[] moons;

  Planet(float distance_, float diameter_, color c_, int numMoons) {
    distance = distance_;

    diameter = diameter_;

    c = c_;

    theta = random(TWO_PI);

    orbitspeed = 1.5 / distance;

    moons = new Moon[numMoons];

    for (int i = 0; i < numMoons; i++) {
      float speed = 0.05 + i * 0.02;
      
      if (i % 2 == 1) speed *= -1;

      moons[i] = new Moon(32 + i*16, 6 + i*3, speed);

    }
  }

  void update() {
    theta += orbitspeed;
    
    for (int i = 0; i < moons.length; i++) {
      moons[i].update();
    }
  }

  void display() {
    pushMatrix();

    rotate(theta);

    translate(distance, 0);

    noStroke();

    fill(c);

    ellipse(0, 0, diameter, diameter);
    
    for (int i = 0; i < moons.length; i++) {
      moons[i].display();
    }
    
    popMatrix();
  }
}