--[[
	Key Pad Script
]]

--[[
	Wrapper Functions
]]

-- get scripting values
local function GET__values_folder()
	return script.Parent.Parent.Values
end

-- get buttons folder
local function GET__buttons_folder()
	return script.Parent.Parent.Parent.Buttons
end

-- get sounds folder
local function GET__sounds_folder()
	return script.Parent.Parent.Parent.Sounds
end

-- get the inputted value
local function GET__inputted_value()
	return GET__values_folder().InputtedValue.Value
end

-- get the key value
local function GET__key_value()
	return GET__values_folder().KeyValue.Value
end

-- set the inputted value
local function SET__inputted_value(value)
	GET__values_folder().InputtedValue.Value = value
end

-- set the key value
local function SET__key_value(value)
	GET__values_folder().KeyValue.Value = value
end

--[[
	Assets
]]

-- button texture assets
local assets = {
	-- buttons
	buttons = {
		B0 = {
			pushed = "2767674",
			not_pushed = "2761903"
		},
		B1 = {
			pushed = "2767677",
			not_pushed = "2761913"
		},
		B2 = {
			pushed = "2767680",
			not_pushed = "2761922"
		},
		B3 = {
			pushed = "2767686",
			not_pushed = "2761927"
		},
		B4 = {
			pushed = "2767693",
			not_pushed = "2761938"
		},
		B5 = {
			pushed = "2767695",
			not_pushed = "2761943"
		},
		B6 = {
			pushed = "2767699",
			not_pushed = "2761948"
		},
		B7 = {
			pushed = "2767701",
			not_pushed = "2761956"
		},
		B8 = {
			pushed = "2767707",
			not_pushed = "2761961"
		},
		B9 = {
			pushed = "2767714",
			not_pushed = "2761971"
		},
		B10 = {
			pushed = "2761996",
			not_pushed = "2761996"
		},
		B11 = {
			pushed = "2761987",
			not_pushed = "2761987"
		}
	}
}

-- calculate asset_ID string
local function CALCULATE__asset_ID_string(asset_ID)
	return "rbxassetid://" .. asset_ID
end

--[[
	Play Sound
]]

-- play sound
function PLAY__sound(name)
	-- play sound
	GET__sounds_folder():FindFirstChild(name):Play()
end

--[[
	Functionality
]]

-- calculate button name
local function CALCULATE__button_name(button_ID)
	return "B" .. button_ID
end

-- append button press digit
local function APPEND__digit(button_ID)
	-- append digit
	SET__inputted_value(GET__inputted_value() .. tostring(button_ID))
end

-- set button texture
local function SET__button_texture(button_ID, asset_ID)
	-- change texture
	GET__buttons_folder():FindFirstChild(CALCULATE__button_name(button_ID)).Decal.Texture = CALCULATE__asset_ID_string(asset_ID)
end

-- handle one click
local function HANDLE__click(button_ID)
	-- change to pushed texture
	SET__button_texture(button_ID, assets.buttons[CALCULATE__button_name(button_ID)].pushed)
	
	-- play audio
	PLAY__sound("Beep")
	
	-- hold button down
	wait(0.1)
	
	-- change to unpushed texture
	SET__button_texture(button_ID, assets.buttons[CALCULATE__button_name(button_ID)].not_pushed)
	
	-- act upon key press
	if button_ID < 10 then
		-- append digit
		APPEND__digit(button_ID)
	elseif button_ID == 10 then
		-- clear input
		SET__inputted_value("")
		
		-- DEBUG
		print("Input Cleared!")
	elseif button_ID == 11 then
		-- check to see if correct input was entered
		if GET__inputted_value() == GET__key_value() then
			-- congratulations! you entered the correct code
			print("Congratulations! You entered the correct code!")
			
			-- add code here for when correct code is entered
			-- TODO
		else
			-- incorrect code
			print("I'm afraid that '" .. GET__inputted_value() .. "' is not the correct code.")
			
			-- add code here for when incorrect code is entered
			-- TODO
		end
		
		-- clear code
		SET__inputted_value("")
	end
end

-- handle clicks
local function HANDLE__clicks()
	-- setup click events
	for button_ID = 0, 11 do
		GET__buttons_folder()[CALCULATE__button_name(button_ID)].ClickDetector.MouseClick:Connect(function() HANDLE__click(button_ID) end)
	end
end

-- init keypad
HANDLE__clicks()
