// Tarea 4: Generador de patrones en una cuadricula.
// + / -  : mas / menos celdas en la cuadricula
int cols = 8;
int rows = 8;

void setup() {
  size(800, 600);
}

void draw() {
  background(15);

  float cw = width / cols;
  float ch = height / rows;

  for (int i = 0; i < cols; i++) {
    for (int j = 0; j < rows; j++) {
      float cx = i * cw + cw / 2;
      float cy = j * ch + ch / 2;
      float s = cw * 0.7;
      int choice = (i + j) % 3;
      float t = millis() / 1000.0;

      pushMatrix();
      translate(cx, cy);
      rotate(t * 0.5 + i * 0.4 + j * 0.4);

      noStroke();
      if (choice == 0) {
        fill(255, 90, 90);
        ellipse(0, 0, s, s);
      } else if (choice == 1) {
        fill(90, 220, 90);
        rect(0, 0, s, s);
      } else {
        fill(90, 130, 255);
        triangle(0, -s / 2, -s / 2, s / 2, s / 2, s / 2);
      }
      popMatrix();
    }
  }
}

void keyPressed() {
  if (key == '+') {
    cols++;
    rows++;
  } else if (key == '-') {
    if (cols > 1) cols--;
    if (rows > 1) rows--;
  }
}
