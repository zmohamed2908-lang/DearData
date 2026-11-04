// Dear Data Project - Checking the time
// Clock image Refrence 
// source : unsplash 
// https://unsplash.com/photos/round-wall-clock-with-cracked-face-wOG9fKsjG84
// Genarative design refrence 
// source : http://www.generative-gestaltung.de/2/sketches/?02_M/M_1_5_02
// Not done yet with the genarative design background but this where i got the idea from.
PImage clock;
void setup() {
    size(600,600);
    background(255);
    clock = loadImage("clock.jpg.jpg");
}
void draw() {
    background(0);
    randomSeed(42);

    for (int i = 0; i < 10000; i++) {
        float x = random(width);   
        float y = random(height);

    float angle = noise( x * 0.01, y * 0.01) * TWO_PI * 2;

    stroke(180,90);
    line(x, y, x + cos(angle) * 10, y + sin(angle) * 10);
    }
    float newWidth = 750.0;
    float newHeight = newWidth * clock.height / clock.width;
    float x = (width - newWidth) / 2;
    float y = (height - newHeight) / 2;
    image(clock, x, y, newWidth, newHeight);
}