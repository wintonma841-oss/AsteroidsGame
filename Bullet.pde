class Bullet extends Floater{
  public Bullet(Spaceship Pax){
    myCenterX=Pax.getCenterX();
    myCenterY=Pax.getCenterY();
    myXspeed=Pax.getSpeedX();
    myYspeed=Pax.getSpeedY();
    myPointDirection=Pax.getDirection();
    accelerate(6);
  }//end of public
  public void show(){
    fill(255);
    ellipse((float)myCenterX,(float)myCenterY,10,10);
  }//end of show
  public double getCenterX(){
    return myCenterX;
  }
  public double getCenterY(){
    return myCenterY;
  }
}//end of bullet class
