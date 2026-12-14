float x=width/2;
float y=height/2;
float size=50;
float speed=5;
float dir=random(0, 360);
float vx, vy;

void setup() {
  size(800, 600);
  x=width/2;
  y=height/2;
  vx=speed*cos(dir);
  vy=speed*sin(dir);
}

void draw() {
  background(100);

  mouseDetection();
  updatePosition();

  fill(255);
  circle(x, y, size);

  fill(0);
  circle(mouseX, mouseY, 35);
}

void updatePosition() {

  x+=vx;
  y+=vy;

  float r=size/2;

  //touches right wall
  if (x>width-r) {
    vx*=-1;
    //  vx*=0.5;
    x=width-r;
  }

  //touches left wall
  if (x<0+r) {
    vx*=-1;
    vx*=0.5;
    x=0+r;
  }

  //touches bottom wall
  if (y>height-r) {
    vy*=-1;
    vy*=0.5;
    y=height-r;
  }

  //touches top wall
  if (y<0+r) {
    vy*=-1;
    vy*=0.5;
    y=0+r;
  }
}

void mouseDetection() {
  float distance = dist(mouseX, mouseY, x, y); //checks distance from mouse

  //if mouse is REALLY CLOSE (practically touching), bounce circle away
  if (distance<30+size/2) {
    dir = atan2(y-mouseY, x-mouseX);
    speed=constrain(speed+1, 5, 15);
    vx=speed*cos(dir);
    vy=speed*sin(dir);
  }
}

void mousePressed() {
  if (mouseButton==LEFT)
    size = size + 10;

  if (mouseButton==RIGHT && size>10) //prevents ball from being 0 pixels
    size = size - 10;
}
