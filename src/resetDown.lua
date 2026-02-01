-- Program: resetDown

function resetDown()
	repeat
		turtle.down()
	until turtle.detectDown()
end

-- Call to resetDown()
resetDown()
