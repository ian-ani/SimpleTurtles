-- Program: resetDown

local kWAIT_REFUEL = 20
local kSOUND = "immersiveengineering:alert"
local speaker = peripheral.find("speaker")

-- Functions
function resetDown()
	repeat
		if turtle.getFuelLevel() <= 0 then
			print("Sin combustible... zzz...")
			speaker.playSound(kSOUND)
			sleep(kWAIT_REFUEL)
		end
	
		turtle.down()
	until turtle.detectDown()
end

-- Call to resetDown()
resetDown()
