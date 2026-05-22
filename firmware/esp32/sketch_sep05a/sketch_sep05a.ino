#include "HardwareSerial.h"
#include "BluetoothSerial.h"

HardwareSerial de0_serial(2);
BluetoothSerial SerialBT;

#define tx 17
#define rx 16

void setup() {
  Serial.begin(115200);
  SerialBT.begin("ESP32Test"); // Bluetooth device name
  de0_serial.begin(115200, SERIAL_8N1, rx, tx);

  Serial.println("Init success. Bluetooth device can now pair.");
}

// Acts as a serial relay between a bluetooth 
// device and the DE0 to transfer commands back and forth.
void loop() {
  char dat;
  while(SerialBT.available()){
    dat = SerialBT.read();
    de0_serial.write(dat);
    
    Serial.print("Got char from BT: ");
    Serial.println(dat);
  }

  while(de0_serial.available()){
    dat = de0_serial.read();

    Serial.print("Got char from DE0: ");
    Serial.println(dat);
  }

  delay(20);
}
