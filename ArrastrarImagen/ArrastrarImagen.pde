// Tarea 2: Arrastrar la imagen con el mouse, desaparece con ESPACIO
float x, y;
boolean visible = true;
boolean dragging = false;
float offsetX, offsetY;

void setup() {
  size(800, 600);
  x = 400;
  y = 300;
}

void draw() {
  background(30);
  if (visible) {
    drawImagen(x, y);
  }
}

void mousePressed() {
  if (visible && dist(mouseX, mouseY, x, y) < 80) {
    dragging = true;
    offsetX = mouseX - x;
    offsetY = mouseY - y;
  }
}

void mouseDragged() {
  if (dragging) {
    x = mouseX - offsetX;
    y = mouseY - offsetY;
  }
}

void mouseReleased() {
  dragging = false;
}

void keyPressed() {
  if (key == ' ') {
    visible = false;
  }
}

void drawImagen(float cx, float cy) {
  pushMatrix();
  translate(cx, cy);

  // Sol
  fill(255, 220, 60);
  noStroke();
  ellipse(0, 0, 120, 120);

  // Rayos
  stroke(255, 220, 60);
  strokeWeight(5);
  for (int i = 0; i < 8; i++) {
    float a = i * TWO_PI / 8;
    line(cos(a) * 75, sin(a) * 75, cos(a) * 100, sin(a) * 100);
  }

  // Cara
  noStroke();
  fill(40);
  ellipse(-20, -20, 14, 14);
  ellipse(20, -20, 14, 14);
  arc(0, 15, 50, 35, 0.2, PI - 0.2);
  popMatrix();
}
