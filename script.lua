local bus = workspace:WaitForChild("Bus")
local halte = workspace:WaitForChild("Halte")
local deuren = bus:WaitForChild("Deuren")
local seatsFolder = bus:WaitForChild("Seats")
local stopButton = bus:WaitForChild("StopButton")

local passenger = workspace:WaitForChild("Passenger")
local humanoid = passenger:WaitForChild("Humanoid")
local hrp = passenger:WaitForChild("HumanoidRootPart")

local busStopped = false
local doorsOpen = false
local wantsToGetOff = false


local function waitForBus()
	print("Passagier wacht op bus...")
	hrp:MoveTo(halte.Position)
end

local function boardBus()
	print("Bus is gestopt en deuren zijn open. Instappen...")
	humanoid:MoveTo(bus.Entrance.Position)
	humanoid.MoveToFinished:Wait()
end

local function scanCard()
	print("Pas wordt gescand...")
	task.wait(2)
	print("Scan succesvol!")
end

local function findFreeSeat()
	for _, seat in pairs(seatsFolder:GetChildren()) do
		if seat:IsA("Seat") and not seat.Occupant then
			print("Vrije stoel gevonden:", seat.Name)
			humanoid:MoveTo(seat.Position)
			humanoid.MoveToFinished:Wait()
			seat:Sit(humanoid)
			return seat
		end
	end
	print("Geen vrije stoel beschikbaar.")
	return nil
end

local function pressStopButton()
	task.wait(5) -- wacht even voor uitstappen
	print("Stopknop ingedrukt!")
	wantsToGetOff = true
end

local function leaveBus()
	print("Bus is gestopt. Uitstappen...")
	humanoid.Sit = false
	humanoid:MoveTo(bus.Exit.Position)
	humanoid.MoveToFinished:Wait()
	print("Passagier is uitgestapt.")
end


local function busCycle()
	while true do

		task.wait(5)
		busStopped = true
		doorsOpen = true
		print("Bus staat stil, deuren open.")

		if not wantsToGetOff then
			boardBus()
			scanCard()
			local seat = findFreeSeat()
			if seat then
				pressStopButton()
			end
		end


		task.wait(3)
		doorsOpen = false
		busStopped = false
		print("Bus rijdt...")


		task.wait(8)
		busStopped = true
		doorsOpen = true
		print("Bus staat opnieuw stil.")

		if wantsToGetOff then
			leaveBus()
			break
		end
	end
end

--------------------------------------------------
-- Start
--------------------------------------------------

waitForBus()
busCycle()
