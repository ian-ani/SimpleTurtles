-- Program: chopTree

-- Change values here
local kSEED_NAME = "minecraft:oak_sapling"
local kLOG_NAME = "minecraft:oak_log"
local kWAIT_TIME = 5
local kWAIT_REFUEL = 20
local kSOUND = "immersiveengineering:alert"
local speaker = peripheral.find("speaker")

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

function checkInventoryFull()
	local isInventoryFull = false

	for i = 1, 16, 1 do
		local item = turtle.getItemDetail(i)
		
		-- _isInventoryFull = (item ~= nil) ? true : false
		isInventoryFull = (item ~= nil) and true or false
	end
	
	return isInventoryFull
end

-- Main loop
function main()
	local maxHeight = 6
	local currentHeight = 0

	while true do
		if turtle.getFuelLevel() <= 0 then
			print("Sin combustible... zzz...")
			speaker.playSound(kSOUND)
			sleep(kWAIT_REFUEL)
		end

		-- Uncomment if you want to 'stop' when inventory is full
		--[[ if checkInventoryFull() then
			print("¡Inventario lleno!")
			break
		end ]]--
		
		if not turtle.detect() then
			placeSapling(kSEED_NAME)
		end
		
		if checkChop(kLOG_NAME) and not checkChop(kSEED_NAME) then
			chop(kLOG_NAME)
			
			while currentHeight < maxHeight do
				turtle.digUp()
				turtle.Up()
				chop(kLOG_NAME)
				
				currentHeight = currentHeight + 1
			end		
			
			repeat
				turtle.down()
				chop(kLOG_NAME)
			until turtle.detectDown()
			
			-- Reset currentHeight
			currentHeight = 0
		else
			print("Pero aún no puedo talar... :)")
			sleep(kWAIT_TIME)
		end
	end
end

-- Call to main()
main()