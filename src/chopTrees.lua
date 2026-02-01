-- Program: chopTree

-- Change values here
local seedName = "minecraft:oak_sapling"
local logName = "minecraft:oak_log"
local fuelDangerLvl = 50
local waitTime = 30

-- Functions
function selectByName(_name)
	for i = 1, 16, 1 do
		local item = turtle.getItemDetail(i)

		if item ~= nil then
			if item.name == _name then
				turtle.select(i)
				print("¡Item encontrado! " .. item.name)
				return true
			end
		end
	end
	
	print("No he podido encontrar ese item... :( " .. _name)
	return false
end

function placeSapling(_name)
	if selectByName(_name) and then
		turtle.place()
		print("Plantando... " .. _name)
		return true
	end
	
	print("No he podido plantar " .. _name)
	return false
end

function checkChop(_name)
  selectByName(_name)
  
  if turtle.compare() then
	return true
  end
  
  return false
end

function chop(_name)  
  if turtle.dig() then
	print("Talando... " .. _name)
	return true
  end
  
  print("Uy, no puedo talar eso.")
  return false
end

-- Main loop
while turtle.getFuelLevel() > 0 do
	--[[ if turtle.getFuelLevel() < fuelDangerLvl then
		turtle.refuel()
	end ]]--
	
	if not turtle.detect() then
		placeSapling(seedName)
	end
	
	if checkChop(logName) then
		chop(logName)
		-- TODO: arreglar esta parte y el siguiente while
		turtle.up()
		chop(logName)
		
		while turtle.detectUp() do
			turtle.digUp()
			turtle.up()
			chop(logName)
		end		
		
		repeat
			turtle.down()
		until turtle.detectDown()
	else
		print("Pero aún no puedo talar... :)")
		sleep(waitTime)
	end
end
