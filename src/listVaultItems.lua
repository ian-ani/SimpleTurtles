-- Program: listVaultItems

local kSTORAGE_NAME = "functionalstorage:oak_1"

function listVaultItems()
	local storage = peripheral.find(kSTORAGE_NAME)

	for slot, item in pairs(storage.list()) do
		print(("%d x %s en espacio %d"):format(item.count, item.name, slot))
	end
end

-- Call to listVaultItems()
listVaultItems()