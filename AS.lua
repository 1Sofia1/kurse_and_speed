  
-- Объявление переменных
--print("Введите курс самолета:  ")
local Plane_curse = io.read("*n")
local Plane_curse_rad = math.rad(Plane_curse)
--print("Введите курс ветра:  ")
local Wind_curse = io.read("*n")
local Wind_curse_rad = math.rad(Wind_curse)

--print("Введите скорость самолета:  ")
local Plane_speed = io.read("*n")
--print("Введите скорость ветра:  ")
local Wind_speed = io.read("*n")



--[[ Объявление переменных
local Plane_curse = 90
local Plane_curse_rad = math.rad(Plane_curse)

local Wind_curse = 120
local Wind_curse_rad = math.rad(Wind_curse)

local Plane_speed = 140
local Wind_speed = 30]]

-- Угол ветра
local Angle_wind = Wind_curse - Plane_curse

-- Оптимальный угол ветра =ЕСЛИ(J3>0;ЕСЛИ(J3>180;360-J3;J3);ЕСЛИ(ABS(J3)>180;-360-J3;J3))
if Angle_wind > 0 then
    if Angle_wind > 180 then
	Angle_wind = 360-Angle_wind
	end
else 
    if math.abs(Angle_wind) > 180 then
	Angle_wind = -360-Angle_wind
	end
end
print("Оптимальный угол ветра:      ",Angle_wind)
-- Угол сноса((57,3*C12)/C10)*SIN(K10)
local Angle_wind_rad = math.rad(Angle_wind)
local AS = -((57.3*Wind_speed)/Plane_speed)*math.sin(Angle_wind_rad)
print("Угол сноса:", AS)
--print("Синус угла ветра:     ",math.sin(Angle_wind))
-- Путевой угол с поправкой на ветер
print("В градусах:    ",Plane_curse+AS)
print("В радианах:    ",math.rad(Plane_curse+AS))