// Dear Data Project - Checking the time

Clock[] clocks = new Clock[100];

int[] hours = {
  7, 8, 8, 11, 16, 21, 7, 8, 8, 10,
  14, 20, 8, 10, 11, 12, 17, 22, 9, 10,
  12, 15, 18, 23, 7, 8, 9, 12, 15, 19,
  9, 11, 13, 16, 19, 23, 8, 10, 13, 15,
  18, 21, 7, 8, 8, 11, 15, 22, 7, 8,
  10, 12, 17, 21, 9, 10, 12, 14, 18, 22,
  8, 10, 11, 14, 17, 21, 7, 8, 8, 11,
  16, 22, 9, 11, 13, 15, 18, 23, 9, 10,
  13, 16, 19, 22, 7, 8, 8, 12, 15, 20,
  7, 8, 10, 14, 21, 8, 10, 12, 15, 17
};

int[] minutes = {
  12, 18, 53, 37, 8, 46, 24, 11, 47, 56,
  38, 17, 39, 17, 43, 58, 26, 34, 26, 41,
  16, 8, 47, 13, 8, 36, 2, 23, 49, 54,
  42, 18, 7, 24, 36, 28, 57, 32, 46, 19,
  12, 53, 16, 22, 51, 9, 37, 6, 34, 43,
  24, 51, 14, 39, 13, 48, 37, 26, 3, 57,
  26, 9, 52, 17, 42, 18, 3, 27, 56, 31,
  21, 43, 28, 6, 39, 47, 26, 9, 11, 54,
  28, 6, 17, 38, 19, 39, 58, 14, 43, 52,
  27, 46, 38, 29, 57, 51, 16, 42, 33, 18
};

int[] devices = {
  1, 1, 1, 2, 1, 1, 1, 1, 1, 2,
  1, 2, 1, 1, 1, 1, 2, 1, 1, 2,
  1, 2, 3, 1, 1, 1, 2, 1, 1, 2,
  1, 1, 3, 1, 1, 1, 1, 2, 3, 2,
  1, 1, 1, 1, 1, 2, 1, 1, 1, 1,
  2, 1, 1, 2, 1, 2, 1, 2, 3, 1,
  1, 1, 1, 2, 1, 1, 1, 1, 1, 2,
  1, 1, 1, 1, 3, 1, 1, 1, 1, 2,
  1, 2, 3, 1, 1, 1, 1, 2, 1, 2,
  1, 1, 2, 1, 1, 1, 2, 3, 2, 1
};

void setup() {
  size(560, 630);

  for (int i = 0; i < 100; i++) {
    int x = 76 + (i % 10) * 72;
    int y = 120 + (i / 10) * 72;

    clocks[i] = new Clock(x, y, hours[i], minutes[i], devices[i]);
  }
}

void draw() {
  background(255);
 scale(0.7);
  fill(0);
  textAlign(CENTER);
  textSize(28);
  text("100 Moments in Time", 400, 40);

  textSize(16);
  text("How often do I check the time?", 400, 70);

  for (int i = 0; i < 100; i++) {
    clocks[i].display();
  }

  fill(0);
  textSize(15);
  text("Each clock represents one recorded observation", 400, 840);

  noStroke();
  fill(114, 168, 220);
  ellipse(230, 870, 15, 15);

  fill(0);
  text("Phone", 275, 875);

  fill(120, 184, 155);
  ellipse(360, 870, 15, 15);

  fill(0);
  text("Laptop", 405, 875);

  fill(229, 183, 94);
  ellipse(490, 870, 15, 15);

  fill(0);
  text("Clock", 535, 875);
}

class Clock {

  int x;
  int y;
  int hour;
  int minute;
  int device;

  Clock(int xpos, int ypos, int h, int m, int d) {
    x = xpos;
    y = ypos;
    hour = h;
    minute = m;
    device = d;
  }

  void display() {

    stroke(0);
    strokeWeight(1);

    if (device == 1) {
      fill(114, 168, 220);
    }
    else if (device == 2) {
      fill(120, 184, 155);
    }
    else {
      fill(229, 183, 94);
    }

    ellipse(x, y, 50, 50);

    float minuteAngle = minute * 6;
    float hourAngle = hour * 30 + minute * 0.5;

    pushMatrix();
    translate(x, y);
    rotate(radians(minuteAngle));
    strokeWeight(1);
    line(0, 0, 0, -20);
    popMatrix();

    pushMatrix();
    translate(x, y);
    rotate(radians(hourAngle));
    strokeWeight(2);
    line(0, 0, 0, -13);
    popMatrix();

    fill(0);
    noStroke();
    ellipse(x, y, 4, 4);

    textSize(10);
    text(nf(hour, 2) + ":" + nf(minute, 2), x, y + 35);
  }
}
