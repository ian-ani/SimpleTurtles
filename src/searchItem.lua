-- Program: searchItem

local kSTORAGE_NAME = "create:item_vault"

-- Functions
function searchItem()
	local storage = peripheral.find(kSTORAGE_NAME)
	local turtleItem = turtle.getItemDetail(1)
	
	if turtleItem == nil then
	  print("Por favor, introduce un item en la posición 1.")
	  return false
	end

	for slot, vaultItem in pairs(storage.list()) do	
		if vaultItem ~= nil then
			if vaultItem.name == turtleItem.name then
				print(("%d x %s en espacio %d"):format(vaultItem.count, vaultItem.name, slot))
				return true
			end
		end
	end
	
	print("No he podido encontrar ese item... :(")
	return false
end

-- Call to searchItem()
searchItem()
