// Tarea 3: Gravedad. La bola cae y rebota al tocar el suelo.
// + / -  : aumentar / disminuir la gravedad (velocidad de caida)
// R      : reiniciar la bola
// 1/2    : menos / mas rebote (altura del rebote)
float x, y, vy;
float g = 0.5;
float restitution = 0.8;
float ground;

void setup() {
  size(800, 600);
  ground = height - 40;
  x = 400;
  reset();
}

void draw() {
  background(25);

  // Suelo
  stroke(200);
  strokeWeight(3);
  line(0, ground, width, ground);

  // Gravedad
  vy += g;
  y += vy;

  // Rebote
  if (y > ground) {
    y = ground;
    vy = -vy * restitution;
    if (abs(vy) < 1) vy = 0;
  }

  // Bola
  noStroke();
  fill(255, 120, 80);
  ellipse(x, y, 50, 50);
}

void reset() {
  y = 100;
  vy = 0;
}

void keyPressed() {
  if (key == '+') {
    g += 0.2;
  } else if (key == '-') {
    g -= 0.2;
    if (g < 0.1) g = 0.1;
  } else if (key == '1') {
    restitution -= 0.1;
    if (restitution < 0.1) restitution = 0.1;
  } else if (key == '2') {
    restitution += 0.1;
    if (restitution > 1) restitution = 1;
  } else if (key == 'r' || key == 'R') {
    reset();
  }
}
