//your variable declarations here
ArrayList <Bullet> shots = new ArrayList <Bullet>();
Spaceship Pax = new Spaceship();
ArrayList <Asteroid> Cormac = new ArrayList <Asteroid>();
Star [] Paxson = new Star[1000];
public void setup() 
{
  size(400,400);
  for (int i =0; i<1000; i++) {
    Paxson[i]= new Star();
  }
  for(int i =0; i<10; i++) {
    Cormac.add(new Asteroid());
    Cormac.get(i).setRotSpeed((Math.random()*5)-2);
  }//end of for loop 1
}
public void draw() 
{
  background(0,0,0);
  noStroke();
  for(int i =0; i<1000; i++) {
    Paxson[i].show();
  }
  for(int i =0; i<shots.size(); i++){
    shots.get(i).show();
    shots.get(i).move();
  }
  for(int i =0; i<Cormac.size(); i++) {
    Cormac.get(i).show();
    Cormac.get(i).move();
    float d = dist((float)Pax.getCenterX(), (float)Pax.getCenterY(), (float)Cormac.get(i).getCenterX(), (float)Cormac.get(i).getCenterY());
    if(d<10){
      Cormac.remove(i);
    }
  }
  for(int i =0; i<Cormac.size(); i++) {
     for(int j =0; j<shots.size(); j++) {
       float b = dist((float)shots.get(j).getCenterX(), (float)shots.get(j).getCenterY(), (float)Cormac.get(i).getCenterX(), (float)Cormac.get(i).getCenterY());
       if(b<10){
         shots.remove(j);
         Cormac.remove(i);
         break;
       }
     }
   }
  Pax.move();
  Pax.show();
}
public void keyPressed(){
  if (key=='a'){
    Pax.turn(-3);
  }
  if (key=='d'){
    Pax.turn(3);
  }
  if (key=='w'){
    Pax.accelerate(1);
  }
  if (key=='s'){
    Pax.setCenterX(Math.random()*400);
    Pax.setCenterY(Math.random()*400);
    Pax.setDirection(Math.random()*360);
    Pax.setSpeedX(0);
    Pax.setSpeedY(0);
  }
  if (key==' '){
    shots.add(new Bullet(Pax));
  }
}
