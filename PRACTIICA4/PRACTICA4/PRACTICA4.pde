//192.168.16.182/
/*
import java.net.*;
import java.io.*;*/
import processing.net.*;
Client cliente;
BufferedReader leer;
String dato ="";
int r=255;
int g = 255;
int b = 255;
ArrayList<Float> gra = new ArrayList<Float>();

void setup(){
size(600,400);
try{
cliente  = new Client(this,"192.168.16.182",12345);
//leer=new BufferedReader (new InputStreamReader(socket.getInputStream()));
println("Conectado a la ESP32");

}catch(Exception e){
  println("Error en la conexion");
}
}

void draw(){
 int ancho = 50;
 int espacio=100;
 int base = 300;
 int x=50;
background(255);
textSize(40);
fill(0,0,0);
text("grafica wifi",15,35);

if(cliente.available()>0){
  String mens=cliente.readStringUntil('\n');

if (mens!=null){
dato= mens.trim();
gra.add(float(dato));
if(gra.size() > 20 ){
gra.remove(0);
}
/*
String []d = dato.split("-");
println(d[0]);
println(d[1]);
println(d[2]);
r = int (d[0]);
g = int (d[1]);
b = int (d[2]);
//dato=;
*/
}

}
beginShape();
noFill();
  for (int i = 0; i < gra.size(); i++) {
    float y = gra.get(i); 
    stroke(0);
    fill(0,0,255);
    line(45,30,45,300);//vertical
   line(45,300,width -20,300);//horizontal
    textSize(20);
    text(y,x+ancho/2,base-y-20);
    rect(x,base - y , ancho,y);
    x+= espacio;
    //vertex(i * (width / float(2
    //)), y);
  }
  endShape();

}
