  
-- Объявление переменных

local Plane_curse = io.read("*n")
local Plane_curse_rad = math.rad(Plane_curse)

local Wind_curse = io.read("*n")
local Wind_curse_rad = math.rad(Wind_curse)

local Plane_speed = io.read("*n")
local Wind_speed = io.read("*n")


-- разложение на X Y Z
function vector(Kurse)--work with normalize vector
	local Kurse_rad = math.rad(Kurse)
	local X_vector = math.sin(Kurse_rad)
	local Y_vector = math.cos(Kurse_rad)
	local Z_vector = 0
	return X_vector, Y_vector, Z_vector
 end
 
 
-- Оптимальный угол ветра 
function OptimizeAngleWind(Plane_curse, Wind_curse)
	local X_plane, X_wind
	local Y_plane, Y_wind
	local Z_plane, Z_wind
	local Angle_wind
	X_plane, Y_plane, Z_plane = vector(Plane_curse)
	X_wind, Y_wind, Z_wind = vector(Wind_curse)
	local sinus_part = X_plane*X_wind + Y_plane*Y_wind
	--local cosinus_part = X_plane*Z_wind - Z_plane*X_wind + Y_plane*Z_wind - Z_plane*Y_wind + X_plane*Y_wind - X_wind*Y_plane -- универсальная, но длинная
	local cosinus_part = X_plane*Y_wind - X_wind*Y_plane
	Angle_wind = math.atan2(cosinus_part, sinus_part)
	return Angle_wind
end
	
function DriftAngle(Plane_speed, Wind_speed)

	local Angle_wind = (OptimizeAngleWind(Plane_curse, Wind_curse))
	local AS = math.asin( (math.sin(Angle_wind)*Wind_speed)/Plane_speed)
	--local AS = -((57.3*Wind_speed)/Plane_speed)*math.sin(Angle_wind_rad)
	return Plane_curse+math.deg(AS)
	
end
-- Путевой угол с поправкой на ветер
print("Оптимальный угол ветра:      ",math.deg(OptimizeAngleWind(Plane_curse, Wind_curse)))
print("Новый курс:    ",DriftAngle(Plane_speed,Wind_speed) )
