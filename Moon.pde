// Learning Processing
// Daniel Shiffman
// http://www.learningprocessing.com

// Moon object

class Moon {
  float theta;      // Rotation around planet
  float diameter;   // Size of moon
  float distance;   // Distance from planet
  float orbitspeed; // Orbit speed

  Moon(float distance_, float diameter_, float orbitspeed_) {
    distance = distance_;
    diameter = diameter_;
    theta = random(TWO_PI);
    orbitspeed = orbitspeed_;
  }

  void update() {
    theta += orbitspeed;
  }

  void display() {
    pushMatrix();

    rotate(theta);

    translate(distance, 0);

    noStroke();

    fill(200);

    ellipse(0, 0, diameter, diameter);

    popMatrix();
  }
}
