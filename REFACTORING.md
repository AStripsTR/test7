# AH_buzzer Function Refactoring

## Original Code (OUT0-OUT6)
The original code manually set and reset outputs OUT0 through OUT6:

```lua
function AH_buzzer()
	buzzer:beep(1000,500)
	ev:set("OUT0")
	msleep(100)
	ev:set("OUT1")
	msleep(100)
	ev:set("OUT2")
	msleep(100)
	ev:set("OUT3")
	msleep(100)
	ev:set("OUT4")
	msleep(100)
	ev:set("OUT5")
	msleep(100)	
	ev:set("OUT6")
	msleep(100)
	buzzer:beep(1000,500)	
	ev:reset("OUT0")
	msleep(100)
	ev:reset("OUT1")
	msleep(100)
	ev:reset("OUT2")
	msleep(100)
	ev:reset("OUT3")
	msleep(100)
	ev:reset("OUT4")
	msleep(100)
	ev:reset("OUT5")
	msleep(100)	
	ev:reset("OUT6")
	msleep(100)
end
```

## Refactored Code (OUT0-OUT23)
The refactored code uses loops to handle outputs OUT0 through OUT23:

```lua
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
```

## Benefits of Refactoring
1. **Cleaner code**: Reduced from ~30 lines to ~16 lines
2. **Easier to maintain**: Changes to timing or behavior only need to be made in one place
3. **Extended range**: Now handles OUT0-OUT23 (24 outputs) instead of OUT0-OUT6 (7 outputs)
4. **Scalable**: Easy to change the range by modifying the loop bounds
