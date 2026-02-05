function AH_buzzer()
	buzzer:beep(1000,500)
	
	-- Loop through outputs 0 to 23
	for i = 0, 23 do
		ev:set("OUT" .. i)
		msleep(100)
	end
	
	buzzer:beep(1000,500)
	
	-- Reset outputs 0 to 23
	for i = 0, 23 do
		ev:reset("OUT" .. i)
		msleep(100)
	end
end
