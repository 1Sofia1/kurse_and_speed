#include <math.h> 

float Plane_Kurse, Plane_Speed,Plane_Kurse_rad;

void setup() {
  // put your setup code here, to run once:
  Serial.begin(9600);
  
}

void loop() {
  Serial.print("Введите курс самолета:  ");
  while (Serial.available() == 0) {}
  Plane_Kurse = Serial.parseFloat();
  Serial.println(Plane_Kurse);


  while (Serial.available() > 0) { Serial.read(); }


  Serial.print("Введите скорость самолета:  ");
  while (Serial.available() == 0) {}
    Plane_Speed = Serial.parseFloat();
  
  while (Serial.available() > 0) { Serial.read(); }

  Serial.println(Plane_Speed);
  Plane_Kurse_rad = Plane_Kurse*(PI/180.0);
  Serial.println("Итог в декартовых координатах:  ");
  Serial.print("X_plane = ");
  Serial.println(  cos(Plane_Kurse_rad)*Plane_Speed );
  Serial.print("Y_plane = ");
  Serial.println(  sin(Plane_Kurse_rad)*Plane_Speed );
}
  // Ввод курса
 /*Serial.print("Введите курс самолета: ");
  while (Serial.available() == 0) {}  // Ждём ввода
  Plane_Kurse = Serial.parseFloat();  // Читаем float (а не int!)
  Serial.println(Plane_Kurse);
  
  // Очищаем буфер от лишних символов (например, '\n')
  while (Serial.available() > 0) { Serial.read(); }

  // Ввод скорости
  Serial.print("Введите скорость самолета: ");
  while (Serial.available() == 0) {}  // Ждём ввода
  Plane_Speed = Serial.parseFloat();  // Читаем float
  Serial.println(Plane_Speed);
  
  // Очищаем буфер снова
  while (Serial.available() > 0) { Serial.read(); }

  // Пересчёт в радианы и декартовы координаты
  Plane_Kurse_rad = Plane_Kurse * (PI / 180.0);
  Serial.println("Итог в декартовых координатах: ");
  Serial.print("X_plane = ");
  Serial.println(cos(Plane_Kurse_rad) * Plane_Speed, 2);  // 2 знака после запятой
  Serial.print("Y_plane = ");
  Serial.println(sin(Plane_Kurse_rad) * Plane_Speed, 2);
  
  delay(1000); } */// Пауза перед повторным запросом