// Tarea 5: Click genera particulas que se mueven al azar y desaparecen.
ArrayList<Particula> particulas = new ArrayList<Particula>();

void setup() {
  size(800, 600);
}

void draw() {
  background(15);

  for (int i = particulas.size() - 1; i >= 0; i--) {
    Particula p = particulas.get(i);
    p.update();
    p.display();
    if (p.isDead()) {
      particulas.remove(i);
    }
  }
}

void mousePressed() {
  for (int i = 0; i < 40; i++) {
    particulas.add(new Particula(mouseX, mouseY));
  }
}

class Particula {
  float x, y, vx, vy;
  float life;
  float maxLife;
  float size;
  color c;

  Particula(float px, float py) {
    x = px;
    y = py;
    float a = random(TWO_PI);
    float sp = random(1, 4);
    vx = cos(a) * sp;
    vy = sin(a) * sp;
    maxLife = random(40, 140);
    life = maxLife;
    size = random(4, 12);
    c = color(random(255), random(255), random(255));
  }

  void update() {
    // Movimiento aleatorio
    vx += random(-0.2, 0.2);
    vy += random(-0.2, 0.2);
    x += vx;
    y += vy;
    life--;
  }

  void display() {
    float alpha = map(life, 0, maxLife, 0, 255);
    noStroke();
    fill(red(c), green(c), blue(c), alpha);
    ellipse(x, y, size, size);
  }

  boolean isDead() {
    return life <= 0;
  }
}
