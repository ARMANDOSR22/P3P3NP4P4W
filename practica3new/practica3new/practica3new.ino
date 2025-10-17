#include "BluetoothSerial.h"
#include <DHT.h>
#define pin 32
BluetoothSerial conexion;

#define DHTTYPE DHT11 // componente que usamos el de temperatura

DHT dht(pin, DHTTYPE);
String cad = ""; //para bluettoth
#define pin 32
void setup() {

  Serial.begin(115200);
  conexion.begin("ESPFransuacaradeperro");
  dht.begin();

}

void loop() {
  delay(500);
  int h= analogRead(pin);
  float valor =map(h,1,1000,1,100);
  Serial.println(valor);
  delay(50);

}