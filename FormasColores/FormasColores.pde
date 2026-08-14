// Tarea 1: Circulo, cuadrado y triangulo que cambian de color al hacer clic
float r1, g1, b1;
float r2, g2, b2;
float r3, g3, b3;

void setup() {
  size(800, 600);
  r1 = 255; g1 = 60; b1 = 60;
  r2 = 60; g2 = 200; b2 = 60;
  r3 = 60; g3 = 120; b3 = 255;
}

void draw() {
  background(30);

  // Circulo
  fill(r1, g1, b1);
  ellipse(200, 300, 180, 180);

  // Cuadrado
  fill(r2, g2, b2);
  rect(350, 200, 200, 200);

  // Triangulo
  fill(r3, g3, b3);
  triangle(680, 170, 560, 430, 800, 430);
}

void mousePressed() {
  r1 = random(255); g1 = random(255); b1 = random(255);
  r2 = random(255); g2 = random(255); b2 = random(255);
  r3 = random(255); g3 = random(255); b3 = random(255);
}
