// Learning Processing
// Daniel Shiffman
// http://www.learningprocessing.com

// Example 14-18: Object-oriented solar system

int numStars = 300;
float[] starX;
float[] starY;
float[] starSize;
float[] starBright;

Planet[] planets = new Planet[3];

void setup() {
  size(800, 500);

  starX = new float[numStars];

  starY = new float[numStars];

  starSize = new float[numStars];

  starBright = new float[numStars];
  
  for (int i = 0; i < numStars; i++) {
    starX[i] = random(width);

    starY[i] = random(height);

    starSize[i] = random(1, 2.5);

    starBright[i] = random(120, 255);
  }


  planets[0] = new Planet(90, 24, color(100, 150, 255), 1);    // azul, 1 lua

  planets[1] = new Planet(160, 32, color(255, 100, 100), 2);   // vermelho, 2 luas

  planets[2] = new Planet(230, 26, color(100, 200, 100), 1);   // verde, 1 lua

    for (int i = 0; i < numStars; i++) {
    float b = starBright[i] + random(-20, 20);

    fill(b);

    ellipse(starX[i], starY[i], starSize[i], starSize[i]);
  }
}

void draw() {
  background(10, 10, 30);

  noStroke();

  for (int i = 0; i < numStars; i++) {
    float b = starBright[i] + random(-20, 20);

    fill(b);

    ellipse(starX[i], starY[i], starSize[i], starSize[i]);
  }

  pushMatrix();

  translate(width/2, height/2);

  noStroke();

  fill(255, 200, 50);

  ellipse(0, 0, 64, 64);

 
  for (int i = 0; i < planets.length; i++ ) {
    planets[i].update();

    planets[i].display();

  }

  popMatrix();
}
