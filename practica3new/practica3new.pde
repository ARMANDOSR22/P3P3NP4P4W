
import processing.serial.*;
String dato="";
ArrayList<Float> datos = new ArrayList<Float>();
Serial puerto ;

void setup(){
  size(600,400);
puerto = new Serial(this,"COM6",115200);//SALIDA OUTPUT
  
}

void draw(){
  background(255,255,255);
  int ancho = 50;
int espacio = 50;
int base = 300;
int x = 70;
  
  //lineas de referencia 
  strokeWeight(1);
  stroke(255,0,0);
  line(45, 300, width -20, 300);
  line(45, 30, 45, 300);
  //graficas
  
  strokeWeight(10);
  for(int i=0; i<datos.size();i++){
    float altura = datos.get(i);
      /*if(altura > 100){
        stroke(255,0,0);
      }else{
        stroke(random(255),random(255),random(255));//0
        fill(random(255),random(255),random(255));//0
      }
     */
      stroke(0);
     // rect(x, base - altura, ancho, altura);
     float y = 300-  altura ;
     point(x,y);
      textSize(14);
      fill(255,0,0);
      text(altura, x + ancho/2, base - altura - 10);
   x  += ancho + espacio;
  
   }
  
}
void serialEvent(Serial puerto){
dato = puerto.readStringUntil('\n');
if (dato !=null){
dato = trim(dato);//Eliminar espacios en blanco 
println(dato);
float v=map(float(dato),1,1000,1,100);
datos.add(float(dato));
if(datos.size()>5){
  datos.remove(0);

    }
  }
} 
