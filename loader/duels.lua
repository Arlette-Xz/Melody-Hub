local _0xF802 = game:GetService("Players")
local _0x477F = game:GetService("UserInputService")
local _0x45B6 = game:GetService("TweenService")
local _0xCDB7 = game:GetService("RunService")
local _0x350E = game:GetService("ReplicatedStorage")
local _0x6021 = game:GetService("SoundService")
local _0x5774 = game:GetService("HttpService")
local _0x317E = game:GetService("Lighting")
local _0xC1AC = game:GetService("TeleportService")
local _0x0C08 = game:GetService("VirtualUser")
local _0xCC14 = game:GetService("CoreGui")
local _0x6264 = _0xF802.LocalPlayer
local _0x561E = _0x6264:WaitForChild("PlayerGui")
local _0x6DBB = _0x6264
local _0x3439 = _0x3439 or function() return _G end
local _0x9363 ="https://cdn.nexylight.xyz/audios/7zrxx444.mp3"local _0xC0D6 ="https://cdn.nexylight.xyz/audios/ypk5j3kn.mp3"local _0x0622 = true
local function _0x7FA4(fileName, webUrl)
task.spawn(function()
pcall(function()
if not isfile(fileName) then
local _0x373D = game:HttpGet(webUrl)
writefile(fileName, _0x373D)
end
local _0x7884 = (getcustomasset or getsynasset)(fileName)
local _0x6029 = Instance.new("Sound")
_0x6029.SoundId = _0x7884
_0x6029.Volume = 2
_0x6029.Parent = _0x6021
if _0x6021.PlayLocalSound then
_0x6021:PlayLocalSound(_0x6029)
else
_0x6029:Play()
end
_0x6029.Ended:Connect(function()
_0x6029:Destroy()
end)
task.delay(3, function()
if _0x6029 and _0x6029.Parent then
_0x6029:Destroy()
end
end)
end)
end)
end
local function _0xE037(_0x9684, force)
if not _0x0622 and not force then return end
if _0x9684 then
_0x7FA4("ryuzei_on.mp3", _0x9363)
else
_0x7FA4("ryuzei_off.mp3", _0xC0D6)
end
end
local _0x1F38 ="https://cdn.nexylight.xyz/files/fid411.jpeg"local _0x5907 ="melody_duels_fid411.jpeg"local _0xDD3F ="rbxassetid://76111147434526"local function _0xC451(fileName, webUrl, fallbackId)
local _0x05FD = fallbackId
pcall(function()
if not isfile(fileName) then
local _0x0464 = game:HttpGet(webUrl)
if _0x0464 and #_0x0464 > 0 then
writefile(fileName, _0x0464)
end
end
if isfile(fileName) then
local _0x131C = getcustomasset or getsynasset
if _0x131C then
_0x05FD = _0x131C(fileName)
end
end
end)
return _0x05FD
end
local _0x21E4, _0xE1B4, _0x7569
local _0x81EC, _0x41FF, _0x8CEB, _0x2B12, _0x2611
local _0x0CE0, _0xEC70
do
local _0x17BF = _0x6DBB:WaitForChild("PlayerGui")
local _0xB962
local _0x8FBF
local function _0xD29D(list)
if not list then return end
for i = #list, 1, -1 do
local _0xBC43 = list[i]
list[i] = nil
if _0xBC43 and _0xBC43.Connected then _0xBC43:Disconnect() end
end
end
local _0x9246
local function _0x11D7(_0x37FF)
local _0x4708 = _0x37FF
if typeof(_0x37FF) =="Instance"and _0x37FF:IsA("Player") then
_0x4708 = _0x37FF.Character
end
local _0xE690 = _0x4708 and _0x4708:FindFirstChildOfClass("Humanoid")
if not _0xE690 or _0xE690.Health <= 0 then return false end
if _0x9246 and _0x9246() then
return _0x4708:GetAttribute("InfectionDowned") ~= true
end
return _0xE690.Health >= 99
end
local function _0x91B4()
local _0x44AF = _0x6DBB:FindFirstChild("PlayerGui")
local _0x25D2 = _0x44AF and _0x44AF:FindFirstChild("Main")
local _0x0A80 = _0x25D2 and _0x25D2:FindFirstChild("MainGameFrame")
return _0x0A80 and _0x0A80:FindFirstChild("IngameScore") or nil
end
local _0x02AC = {
Snapshot = {},
Scoreboard = nil,
InGame = false,
LocalGame = nil,
LastRefresh = 0,
RefreshInterval = 2,
Dirty = true,
WatchConnections = {}
}
local function _0xB6DF()
_0x02AC.Dirty = true
end
local function _0xBD0F(_0xD27F)
local _0x9684 = _0x02AC
if _0x9684.Scoreboard == _0xD27F then return end
_0xD29D(_0x9684.WatchConnections)
_0x9684.Scoreboard = _0xD27F
if not _0xD27F then return end
local _0xAF7A
_0xAF7A = function()
_0xB6DF()
_0xD29D(_0x9684.WatchConnections)
_0x9684.WatchConnections[#_0x9684.WatchConnections + 1] = _0xD27F.ChildAdded:Connect(_0xAF7A)
_0x9684.WatchConnections[#_0x9684.WatchConnections + 1] = _0xD27F.ChildRemoved:Connect(_0xAF7A)
for _, _0xB2C3 in ipairs({"TeamRed","TeamBlue"}) do
local _0x1B5D = _0xD27F:FindFirstChild(_0xB2C3)
if _0x1B5D then
_0x9684.WatchConnections[#_0x9684.WatchConnections + 1] = _0x1B5D.ChildAdded:Connect(_0xB6DF)
_0x9684.WatchConnections[#_0x9684.WatchConnections + 1] = _0x1B5D.ChildRemoved:Connect(_0xB6DF)
end
end
end
_0xAF7A()
end
local function _0xB12D(force)
local _0x9684 = _0x02AC
local _0xAD01 = os.clock()
local _0xC752 = _0x6DBB:GetAttribute("Game")
if not force and not _0x9684.Dirty and _0xAD01 - _0x9684.LastRefresh < _0x9684.RefreshInterval
and _0x9684.LocalGame == _0xC752
and (not _0x9684.Scoreboard or _0x9684.Scoreboard.Parent) then
return _0x9684.Snapshot
end
_0x9684.LastRefresh = _0xAD01
_0x9684.LocalGame = _0xC752
local _0x0B2B = {}
local _0xD27F = _0x91B4()
if _0xD27F ~= _0x9684.Scoreboard then _0xBD0F(_0xD27F) end
for _, teamName in ipairs({"TeamRed","TeamBlue"}) do
local _0x0F8D = _0xD27F and _0xD27F:FindFirstChild(teamName)
if _0x0F8D then
local _0xBC85 = teamName =="TeamRed"and"Red"or"Blue"for _, _0xCCDF in ipairs(_0x0F8D:GetChildren()) do
if _0xCCDF:IsA("GuiObject") then
_0x0B2B[string.lower(_0xCCDF.Name)] = _0xBC85
end
end
end
end
_0x9684.Snapshot = _0x0B2B
_0x9684.Dirty = false
_0x9684.InGame = _0xD27F ~= nil and _0x0B2B[string.lower(_0x6DBB.Name)] ~= nil
return _0x0B2B
end
local _0xC1AD = {"InfectionInfected","IsInfected","Infected","IsZombie","Zombie"}
local _0x8CC1 = {"GameMode","MatchMode","Mode"}
local _0x002B = {
Active = false,
LastRefresh = -math.huge,
RefreshInterval = 0.4,
RoleTeams = {},
Inferred = {},
Targets = {},
Converted = {},
ConvertedAt = {},
Pending = {},
LateJoiners = {},
LastLocalGame = nil,
LastMatchId = nil,
HasMatchContext = false,
RoundEnded = false
}
local function _0x039D(holder)
if not holder then return nil end
if holder:GetAttribute("InfectionPatientZero") == true then return true end
local _0xA470 = false
for _, _0xB2C3 in ipairs(_0xC1AD) do
local _0x9CA1 = holder:GetAttribute(_0xB2C3)
if typeof(_0x9CA1) =="boolean"then
if _0x9CA1 then return true end
_0xA470 = true
elseif typeof(_0x9CA1) =="string"then
local _0x9BDC = _0x9CA1:lower()
if _0x9BDC =="infected"or _0x9BDC =="infection"or _0x9BDC =="zombie"or _0x9BDC =="true"then
return true
end
if _0x9BDC =="survivor"or _0x9BDC =="human"or _0x9BDC =="false"then
_0xA470 = true
end
end
end
if _0xA470 then return false end
return nil
end
local function _0x4200(_0x4939)
if _0x4939:GetAttribute("InfectionPatientZero") == true then return true end
local _0x4708 = _0x4939.Character
if not _0x4708 then return false end
if _0x4708:GetAttribute("InfectionPatientZero") == true then return true end
local _0xE690 = _0x4708:FindFirstChildOfClass("Humanoid")
return _0xE690 ~= nil and _0xE690:GetAttribute("InfectionPatientZero") == true
end
local function _0xBAC6(playerInstance)
if not playerInstance then return nil end
local _0x4708 = playerInstance.Character
local _0x09FA = _0x039D(_0x4708)
local _0xC857 = _0x039D(playerInstance)
local _0xE690 = _0x4708 and _0x4708:FindFirstChildOfClass("Humanoid")
local _0x9E6C = _0x039D(_0xE690)
if _0x09FA == true or _0xC857 == true or _0x9E6C == true then return true end
if _0x09FA == false or _0xC857 == false or _0x9E6C == false then return false end
return nil
end
local function _0x0010(_0x6F02)
local _0x0A80 = _0x17BF:FindFirstChild("Main")
_0x0A80 = _0x0A80 and _0x0A80:FindFirstChild("MainGameFrame")
if not _0x0A80 then return end
local _0x7301 = _0x0A80:FindFirstChild("PlayersFrame")
local _0xAC51 = _0x0A80:FindFirstChild("IngameScore")
local _0xDD92 = {}
local _0x4DEE = {}
local _0x151F = {}
for _, _0x4939 in ipairs(_0xF802:GetPlayers()) do
_0xDD92[_0x4939.Name:lower()] = _0x4939
_0xDD92[tostring(_0x4939.UserId)] = _0x4939
local _0x7453 = _0x4939.DisplayName:lower()
if _0x4DEE[_0x7453] then _0x151F[_0x7453] = true end
_0x4DEE[_0x7453] = _0x4939
end
for _0x7453, _0x4939 in pairs(_0x4DEE) do
if not _0x151F[_0x7453] and not _0xDD92[_0x7453] then
_0xDD92[_0x7453] = _0x4939
end
end
local function _0xFF0E(group, _0xBC85)
if not group then return end
for _, _0xCCDF in ipairs(group:GetChildren()) do
if _0xCCDF:IsA("GuiObject") then
local _0x4939 = _0xDD92[_0xCCDF.Name:lower():gsub("^@","")]
if not _0x4939 then
local _0x3AEC = _0xCCDF:GetAttribute("UserId")
if _0x3AEC then _0x4939 = _0xDD92[tostring(_0x3AEC)] end
end
if not _0x4939 then
for _, sub in ipairs(_0xCCDF:GetDescendants()) do
if sub:IsA("TextLabel") and (sub.Name =="PlayerName"or sub.Name =="TextLabel") then
_0x4939 = _0xDD92[sub.Text:lower():gsub("^@","")]
if _0x4939 then break end
end
end
end
if _0x4939 then _0x6F02[_0x4939] = _0xBC85 end
end
end
end
if _0xAC51 then
_0xFF0E(_0xAC51:FindFirstChild("TeamRed"),"Red")
_0xFF0E(_0xAC51:FindFirstChild("TeamBlue"),"Blue")
end
if _0x7301 then
_0xFF0E(_0x7301:FindFirstChild("TeamRedFrame"),"Red")
_0xFF0E(_0x7301:FindFirstChild("TeamBlueFrame"),"Blue")
end
end
local function _0x47A3(ended)
local _0x9684 = _0x002B
table.clear(_0x9684.Converted)
table.clear(_0x9684.ConvertedAt)
table.clear(_0x9684.Pending)
table.clear(_0x9684.LateJoiners)
table.clear(_0x9684.Inferred)
table.clear(_0x9684.Targets)
table.clear(_0x9684.RoleTeams)
_0x9684.Active = false
_0x9684.RoundEnded = ended == true
_0x9684.LastRefresh = -math.huge
if _0xB962 then _0xB962() end
end
local function _0xD5D2(force)
local _0x9684 = _0x002B
local _0xAD01 = os.clock()
local _0xC752 = _0x6DBB:GetAttribute("Game")
local _0x723C = _0x6DBB:GetAttribute("MatchId")
if _0x9684.HasMatchContext and (_0xC752 ~= _0x9684.LastLocalGame or _0x723C ~= _0x9684.LastMatchId) then
_0x47A3(false)
end
_0x9684.HasMatchContext = true
_0x9684.LastLocalGame = _0xC752
_0x9684.LastMatchId = _0x723C
if not force and _0xAD01 - _0x9684.LastRefresh < _0x9684.RefreshInterval then
return _0x9684
end
_0x9684.LastRefresh = _0xAD01
local _0xF0B7 = _0xB12D(false)
local _0x0DBC = false
local _0x055B = _0x6DBB.Character
local _0x6083 = _0x055B and _0x055B:FindFirstChild("HumanoidRootPart")
local _0xC86D = _0xF802:GetPlayers()
for _, _0x4939 in ipairs(_0xC86D) do
if _0x4200(_0x4939) then
local _0x24AF = _0x4939 == _0x6DBB
if not _0x24AF then
_0x24AF = true
local _0xA67B = _0x4939:GetAttribute("Game")
local _0x9038 = _0x4939:GetAttribute("MatchId")
if _0xC752 ~= nil and _0xC752 ~=""and _0xA67B ~= nil and _0xA67B ~=""and _0xC752 ~= _0xA67B then
_0x24AF = false
end
if (_0xC752 == nil or _0xC752 =="")
and _0xA67B ~= nil and _0xA67B ~=""then
_0x24AF = false
end
if _0x723C ~= nil and _0x723C ~=""and _0x9038 ~= nil and _0x9038 ~=""and _0x723C ~= _0x9038 then
_0x24AF = false
end
local _0x0028 = _0x4939.Character
local _0x561D = _0x0028 and _0x0028:FindFirstChild("HumanoidRootPart")
if _0x6083 and _0x561D and (_0x6083.Position - _0x561D.Position).Magnitude > 1200 then
_0x24AF = false
end
end
if _0x24AF then
_0x0DBC = true
break
end
end
end
local _0x4E12
for _, _0xB2C3 in ipairs(_0x8CC1) do
local _0x9CA1 = _0x6DBB:GetAttribute(_0xB2C3)
if typeof(_0x9CA1) =="string"and _0x9CA1 ~=""then
_0x4E12 = _0x9CA1:lower()
break
end
end
if not _0x4E12 then
for _, _0xB2C3 in ipairs(_0x8CC1) do
local _0x9CA1 = workspace:GetAttribute(_0xB2C3)
if typeof(_0x9CA1) =="string"and _0x9CA1 ~=""then
_0x4E12 = _0x9CA1:lower()
break
end
end
end
local _0x9161 = not _0x9684.RoundEnded and
(_0x4E12 =="infection"or
(not _0x4E12 and (_0x0DBC or
(_0x9684.Active and not _0x02AC.InGame))))
if not _0x9161 then
if _0x4E12 and _0x4E12 ~="infection"and next(_0x9684.LateJoiners) ~= nil then
table.clear(_0x9684.LateJoiners)
end
if _0x9684.Active or next(_0x9684.Targets) ~= nil then
if _0x4E12 and _0x4E12 ~="infection"then
_0x47A3(false)
else
_0x9684.Active = false
table.clear(_0x9684.Targets)
table.clear(_0x9684.Inferred)
table.clear(_0x9684.RoleTeams)
if _0xB962 then _0xB962() end
end
end
return _0x9684
end
_0x9684.Active = true
local _0x6F02 = {}
_0x0010(_0x6F02)
_0x9684.RoleTeams = _0x6F02
local _0x7C00
local _0x221B = false
local _0xC785 = {}
for _, _0x4939 in ipairs(_0xC86D) do
local _0xA14D = _0xBAC6(_0x4939)
_0xC785[_0x4939] = _0xA14D
if _0xA14D == true or _0x9684.Converted[_0x4939] == true then
local _0xBC85 = _0x6F02[_0x4939]
if _0xBC85 then
if _0x7C00 and _0x7C00 ~= _0xBC85 then _0x221B = true end
_0x7C00 = _0xBC85
end
end
end
local _0x6F9C = {}
if _0x7C00 and not _0x221B then
for _0x4939, _0xBC85 in pairs(_0x6F02) do
if _0xBC85 == _0x7C00 and _0xC785[_0x4939] ~= false then
_0x6F9C[_0x4939] = true
end
end
end
_0x9684.Inferred = _0x6F9C
local function _0xFBBE()
local _0xB01D = {}
for _, _0x4939 in ipairs(_0xC86D) do
if _0xC785[_0x4939] == true or _0x9684.Converted[_0x4939] == true
or (_0xC785[_0x4939] ~= false and _0x6F9C[_0x4939] == true) then
_0xB01D[_0x4939] = true
end
end
return _0xB01D
end
local _0xB01D = _0xFBBE()
local _0x5CF2 = {}
for infectedPlayer in pairs(_0xB01D) do
local _0x34D3 = infectedPlayer.Character
local _0x415B = _0x34D3 and _0x34D3:FindFirstChild("HumanoidRootPart")
if _0x415B and _0x415B:IsA("BasePart") then
_0x5CF2[#_0x5CF2 + 1] = _0x415B
end
end
for _, _0x4939 in ipairs(_0xC86D) do
if _0x4939 ~= _0x6DBB and _0x9684.LateJoiners[_0x4939] and _0xC785[_0x4939] == nil
and not _0xB01D[_0x4939] and _0x4939.Character then
local _0xE5FC = _0x6F02[_0x4939] or _0xF0B7[_0x4939.Name:lower()]
local _0xA67B = _0x4939:GetAttribute("Game")
local _0x9038 = _0x4939:GetAttribute("MatchId")
local _0xE329 = _0xC752 ~= nil and _0xC752 ~=""and _0xA67B == _0xC752
local _0x868A = _0x723C ~= nil and _0x723C ~=""and _0x9038 == _0x723C
local _0xB4AC = _0xC752 ~= nil and _0xC752 ~=""and _0xA67B ~= nil
and _0xA67B ~=""and _0xA67B ~= _0xC752
local _0x4D66 = _0x723C ~= nil and _0x723C ~=""and _0x9038 ~= nil
and _0x9038 ~=""and _0x9038 ~= _0x723C
if not _0xB4AC and not _0x4D66 then
local _0xEB6F = false
for infectedPlayer in pairs(_0xB01D) do
local _0x618E = infectedPlayer.Team
if _0x618E and _0x4939.Team == _0x618E
and (_0xC785[infectedPlayer] == true or _0x9684.Converted[infectedPlayer] == true
or _0x6F9C[infectedPlayer] == true) then
_0xEB6F = true
break
end
end
local _0x37C2 = false
if not _0xE5FC and not _0xE329 and not _0x868A and not _0xEB6F then
local _0xB7C4 = _0x4939.Character:FindFirstChild("HumanoidRootPart")
if _0xB7C4 and _0xB7C4:IsA("BasePart") then
local _0x2531 = _0xB7C4.Position
for _, _0x415B in ipairs(_0x5CF2) do
if (_0x415B.Position - _0x2531).Magnitude <= 300 then
_0x37C2 = true
break
end
end
end
end
local _0xC337 = _0xE5FC ~= nil or _0xE329 or _0x868A
or _0xEB6F or _0x37C2
if _0xC337 and (not _0x7C00 or _0x221B or not _0xE5FC or _0xE5FC == _0x7C00) then
_0xB01D[_0x4939] = true
end
end
end
end
local _0x1C8A = _0x9684.Pending
local _0x38A3 = true
while _0x38A3 do
_0x38A3 = false
for index = #_0x1C8A, 1, -1 do
local _0xCCDF = _0x1C8A[index]
if _0xAD01 - _0xCCDF.Time > 10 or _0xCCDF.Killer.Parent ~= _0xF802 or _0xCCDF.Victim.Parent ~= _0xF802 then
table.remove(_0x1C8A, index)
elseif _0xB01D[_0xCCDF.Killer] and not _0xB01D[_0xCCDF.Victim]
and (not _0x9684.ConvertedAt[_0xCCDF.Killer]
or _0x9684.ConvertedAt[_0xCCDF.Killer] <= _0xCCDF.Time) then
_0x9684.Converted[_0xCCDF.Victim] = true
_0x9684.ConvertedAt[_0xCCDF.Victim] = _0xCCDF.Time
_0xB01D[_0xCCDF.Victim] = true
table.remove(_0x1C8A, index)
_0x38A3 = true
elseif _0xB01D[_0xCCDF.Killer] then
table.remove(_0x1C8A, index)
end
end
end
local _0xE4A8 = _0x9684.Targets
local _0x83A4 = false
for _0x4939 in pairs(_0xE4A8) do
if not _0xB01D[_0x4939] then _0x83A4 = true; break end
end
if not _0x83A4 then
for _0x4939 in pairs(_0xB01D) do
if not _0xE4A8[_0x4939] then _0x83A4 = true; break end
end
end
_0x9684.Targets = _0xB01D
if _0x83A4 and _0xB962 then
_0xB962()
end
return _0x9684
end
_0x9246 = function()
return _0xD5D2(false).Active
end
local function _0x72DC(_0xD863)
if not _0xD863 then return false end
local _0x9684 = _0xD5D2(false)
return _0x9684.Active and _0x9684.Targets[_0xD863] == true
end
local function _0xB1C8(_0xD863, allowMissingCharacter)
if not _0xD863 or _0xD863 == _0x6DBB or not _0xD863.Parent
or (not allowMissingCharacter and not _0xD863.Character) then
return false
end
local _0x18B9 = _0x6DBB:GetAttribute("Game")
local _0x8281 = _0xD863:GetAttribute("Game")
if _0x18B9 ~= nil and _0x18B9 ~=""and _0x8281 ~= nil and _0x8281 ~=""and _0x18B9 ~= _0x8281 then
return false
end
if (_0x18B9 == nil or _0x18B9 =="") and _0x8281 ~= nil and _0x8281 ~=""then
return false
end
local _0x9A1C = _0x6DBB:GetAttribute("MatchId")
local _0x009C = _0xD863:GetAttribute("MatchId")
if _0x9A1C ~= nil and _0x9A1C ~=""and _0x009C ~= nil and _0x009C ~=""and _0x9A1C ~= _0x009C then
return false
end
local _0x6083 = _0x6DBB.Character and _0x6DBB.Character:FindFirstChild("HumanoidRootPart")
local _0xAA7E = _0xD863.Character and _0xD863.Character:FindFirstChild("HumanoidRootPart")
if _0x6083 and _0xAA7E and (_0x6083.Position - _0xAA7E.Position).Magnitude > 1200 then
return false
end
return true
end
local function _0x0EEC()
_0x002B.LastRefresh = -math.huge
end
local function _0xECDA(killer, victim)
if typeof(killer) ~="Instance"or not killer:IsA("Player")
or typeof(victim) ~="Instance"or not victim:IsA("Player")
or killer == victim or not _0x9246()
or (killer ~= _0x6DBB and not _0xB1C8(killer, true))
or (victim ~= _0x6DBB and not _0xB1C8(victim, true)) then
return
end
local _0x9684 = _0xD5D2(false)
if _0x9684.Targets[victim] then return end
if _0x9684.Targets[killer] then
_0x9684.Converted[victim] = true
_0x9684.ConvertedAt[victim] = os.clock()
_0x9684.LastRefresh = -math.huge
_0xD5D2(true)
else
if #_0x9684.Pending >= 96 then table.remove(_0x9684.Pending, 1) end
_0x9684.Pending[#_0x9684.Pending + 1] = {Killer = killer, Victim = victim, Time = os.clock()}
_0x9684.LastRefresh = -math.huge
end
end
local function _0xC205(_0xD863)
if not _0xD863 or _0xD863 == _0x6DBB or not _0xD863.Parent then
return false
end
if _0x9246() then
return _0xB1C8(_0xD863) and _0x72DC(_0xD863)
end
local _0x07F7 = _0xB12D(false)
if not _0x02AC.InGame or not _0x07F7[string.lower(_0xD863.Name)] then
return false
end
local _0x18B9 = _0x6DBB:GetAttribute("Game")
local _0x8281 = _0xD863:GetAttribute("Game")
if _0x18B9 ~= nil and _0x18B9 ~=""and _0x8281 ~= nil and _0x8281 ~=""then
if _0x18B9 ~= _0x8281 then return false end
elseif (_0x18B9 == nil or _0x18B9 =="") and _0x8281 ~= nil and _0x8281 ~=""then
return false
end
local _0x9A1C = _0x6DBB:GetAttribute("MatchId")
local _0x009C = _0xD863:GetAttribute("MatchId")
if _0x9A1C ~= nil and _0x9A1C ~=""and _0x009C ~= nil and _0x009C ~=""and _0x9A1C ~= _0x009C then
return false
end
return true
end
local function _0x6C46(_0xD863)
if not _0xD863 then return nil end
local _0x0B2B = _0xB12D(false)
local _0x094D = _0x0B2B[string.lower(_0xD863.Name)]
if not _0x094D and _0xD863.DisplayName then
_0x094D = _0x0B2B[string.lower(_0xD863.DisplayName)]
end
if _0x094D then return _0x094D end
local _0xB7DC = _0xD863:GetAttribute("Team") or _0xD863:GetAttribute("team")
if _0xB7DC ~= nil and tostring(_0xB7DC) ~=""then return tostring(_0xB7DC) end
if _0xD863.Team then return _0xD863.Team.Name end
local _0x5964 = _0xD863.TeamColor
if _0x5964 and _0x5964.Name ~="White"and _0x5964.Name ~="Medium stone grey"then
return"Color:".. _0x5964.Name
end
return nil
end
local function _0xB727(firstPlayer, secondPlayer)
if not firstPlayer or not secondPlayer or firstPlayer == secondPlayer then return false end
if _0x9246() then return _0x72DC(secondPlayer) end
local _0x0799 = _0x6C46(firstPlayer)
local _0xFC55 = _0x6C46(secondPlayer)
if _0x0799 ~= nil and _0xFC55 ~= nil then return _0x0799 ~= _0xFC55 end
return true
end
local function _0xC583()
_0xB6DF()
if _0xB962 then _0xB962() end
end
local function _0xFFF4()
_0xB6DF()
_0x0EEC()
if _0xB962 then _0xB962() end
end
local _0x7024 = {}
local _0xDDAA = {}
local function _0x9F5C(p)
_0xD29D(_0xDDAA[p])
_0xDDAA[p] = nil
local _0xB58B = _0x7024[p]
if _0xB58B then
_0xD29D(_0xB58B)
_0x7024[p] = nil
end
end
local function _0xDF11(p, _0x4708)
_0xD29D(_0xDDAA[p])
_0xDDAA[p] = nil
if not _0x4708 then return end
local _0xB58B = {}
_0xDDAA[p] = _0xB58B
local function _0x38A3(_0xB2C3)
if _0xB2C3 =="InfectionPatientZero"or _0xB2C3 =="InfectionInfected"or _0xB2C3 =="IsInfected"or _0xB2C3 =="Infected"or _0xB2C3 =="IsZombie"or _0xB2C3 =="Zombie"then
_0x0EEC()
_0xFFF4()
end
end
_0xB58B[#_0xB58B + 1] = _0x4708.AttributeChanged:Connect(_0x38A3)
local function _0xF262(_0xE690)
if _0xE690 and _0xE690:IsA("Humanoid") then
_0xB58B[#_0xB58B + 1] = _0xE690.AttributeChanged:Connect(_0x38A3)
end
end
_0xF262(_0x4708:FindFirstChildOfClass("Humanoid"))
_0xB58B[#_0xB58B + 1] = _0x4708.ChildAdded:Connect(function(child)
if child:IsA("Humanoid") then
_0xF262(child)
_0x0EEC()
end
end)
end
local function _0x827A(p)
if not p or p == _0x6DBB or not p.Parent then return end
_0x9F5C(p)
_0x7024[p] = {
p:GetPropertyChangedSignal("Team"):Connect(_0xFFF4),
p:GetPropertyChangedSignal("TeamColor"):Connect(_0xFFF4),
p:GetAttributeChangedSignal("Team"):Connect(_0xFFF4),
p:GetAttributeChangedSignal("team"):Connect(_0xFFF4),
p:GetAttributeChangedSignal("Game"):Connect(_0xFFF4),
p:GetAttributeChangedSignal("MatchId"):Connect(_0xFFF4),
p.AttributeChanged:Connect(function(_0xB2C3)
if _0xB2C3 =="InfectionPatientZero"or _0xB2C3 =="InfectionInfected"or _0xB2C3 =="IsInfected"or _0xB2C3 =="Infected"or _0xB2C3 =="IsZombie"or _0xB2C3 =="Zombie"then
_0x0EEC()
_0xFFF4()
end
end),
p.CharacterAdded:Connect(function(_0x4708)
_0xDF11(p, _0x4708)
_0x0EEC()
_0xFFF4()
end),
p.CharacterRemoving:Connect(function(_0x4708)
_0xDF11(p, nil)
_0x0EEC()
if _0x8FBF then _0x8FBF(_0x4708) end
end)
}
_0xDF11(p, p.Character)
_0xFFF4()
end
local _0x4219 = {}
local _0x6529 = false
local _0x67C1 = 0
local function _0xBF32(_0xBC43)
_0x4219[#_0x4219 + 1] = _0xBC43
return _0xBC43
end
local function _0x8139()
if _0x6529 then return end
_0x6529 = true
_0x67C1 += 1
local _0x1A9F = _0x67C1
local function _0xA3C0() _0xC583(); _0x0EEC() end
for _, _0xB2C3 in ipairs({"Team","TeamColor"}) do
_0xBF32(_0x6DBB:GetPropertyChangedSignal(_0xB2C3):Connect(_0xA3C0))
end
for _, _0xB2C3 in ipairs({"Team","team","Game","MatchId","GameMode","MatchMode","Mode"}) do
_0xBF32(_0x6DBB:GetAttributeChangedSignal(_0xB2C3):Connect(_0xA3C0))
end
_0xBF32(_0x6DBB.AttributeChanged:Connect(function(_0xB2C3)
if _0xB2C3 =="InfectionPatientZero"or _0xB2C3 =="InfectionInfected"or _0xB2C3 =="IsInfected"or _0xB2C3 =="Infected"or _0xB2C3 =="IsZombie"or _0xB2C3 =="Zombie"then _0x0EEC() end
end))
_0xBF32(_0x6DBB.CharacterAdded:Connect(_0x0EEC))
_0xBF32(_0x17BF.DescendantAdded:Connect(function(instance)
if instance.Name =="IngameScore"or instance.Name =="TeamRed"or instance.Name =="TeamBlue"then
_0xB6DF(); _0x0EEC()
end
end))
_0xBF32(_0x17BF.DescendantRemoving:Connect(function(instance)
if instance == _0x02AC.Scoreboard or instance.Name =="IngameScore"or instance.Name =="TeamRed"or instance.Name =="TeamBlue"then
_0xB6DF(); _0x0EEC()
end
end))
for _, _0x4939 in ipairs(_0xF802:GetPlayers()) do
if _0x4939 ~= _0x6DBB then _0x827A(_0x4939) end
end
_0xBF32(_0xF802.PlayerAdded:Connect(function(_0x4939)
_0x002B.LateJoiners[_0x4939] = true
_0x827A(_0x4939)
_0x0EEC()
end))
_0xBF32(_0xF802.PlayerRemoving:Connect(function(_0x4939)
_0x9F5C(_0x4939)
for i = #_0x002B.Pending, 1, -1 do
local _0xCCDF = _0x002B.Pending[i]
if _0xCCDF.Killer == _0x4939 or _0xCCDF.Victim == _0x4939 then table.remove(_0x002B.Pending, i) end
end
for _, bucket in ipairs({"Converted","ConvertedAt","LateJoiners","Inferred","Targets","RoleTeams"}) do
_0x002B[bucket][_0x4939] = nil
end
_0xFFF4()
end))
_0xB6DF()
_0x0EEC()
task.spawn(function()
local _0xF6D0 = {}
local _0xB013 = {
["RE/Combat/Killed"] = _0xECDA,
["RE/Match/PlayerRespawned"] = _0x0EEC,
["RE/Match/StartRoundGui"] = function() _0x47A3(false) end,
["RE/Match/MatchResults"] = function()
if _0x002B.Active then _0x47A3(true) end
end
}
while _0x6529 and _0x1A9F == _0x67C1 do
local _0xA186 = _0x350E:FindFirstChild("Packages")
local _0x7BF7 = _0xA186 and _0xA186:FindFirstChild("Networking")
local _0x67FF = true
for _0xB2C3, callback in pairs(_0xB013) do
if not _0xF6D0[_0xB2C3] then
local _0x8A83 = _0x7BF7 and _0x7BF7:FindFirstChild(_0xB2C3)
if _0x8A83 and _0x8A83:IsA("RemoteEvent") then
_0xBF32(_0x8A83.OnClientEvent:Connect(callback))
_0xF6D0[_0xB2C3] = true
else
_0x67FF = false
end
end
end
if _0x67FF then break end
task.wait(2)
end
end)
end
local function _0x59F9()
if not _0x6529 then return end
_0x6529 = false
_0x67C1 += 1
_0xD29D(_0x4219)
for _0x4939 in pairs(_0x7024) do _0x9F5C(_0x4939) end
_0xD29D(_0x02AC.WatchConnections)
_0x02AC.Scoreboard = nil
_0x02AC.Snapshot = {}
_0x02AC.InGame = false
_0x02AC.Dirty = true
_0x47A3(false)
end
_0x0CE0 = _0x8139
_0xEC70 = _0x59F9
_0x21E4 = function(_0xD863)
if not _0xC205(_0xD863) or not _0xD863.Character then return false end
if not _0x11D7(_0xD863) then return false end
return _0xB727(_0x6DBB, _0xD863)
end
local _0x15A6 = {
{Center = Vector3.new(-320.50, 280.82, 16.00), Radius = 500},
{Center = Vector3.new(1564.14, -155.45, 40.04), Radius = 300}
}
_0xE1B4 = function()
local _0x4708 = _0x6DBB.Character
if not _0x4708 then return true end
if _0x4708:FindFirstChildOfClass("ForceField") then return true end
if _0x6DBB.Team then
local _0xB2C3 = _0x6DBB.Team.Name:lower()
if _0xB2C3:find("lobby") or _0xB2C3:find("spectat") or _0xB2C3:find("espectador")
or _0xB2C3:find("menu") or _0xB2C3:find("dead") then return true end
end
local _0x18F2 = _0x4708:FindFirstChild("HumanoidRootPart")
if _0x18F2 then
for _, zone in ipairs(_0x15A6) do
if (_0x18F2.Position - zone.Center).Magnitude <= zone.Radius then return true end
end
end
return false
end
_0x7569 = function()
if _0xE1B4() then return false end
_0xB12D(false)
return _0x02AC.InGame or _0x9246()
end
_0x81EC = function(_0x4939)
if not _0x21E4(_0x4939) then return false end
local _0x4708 = _0x4939.Character
return _0x4708 ~= nil and not _0x4708:FindFirstChildOfClass("ForceField")
and _0x11D7(_0x4939)
end
_0x41FF = function(tool)
if not tool or not tool:IsA("Tool") then return false end
if tool:FindFirstChild("Slash") or tool:FindFirstChild("SlashStart") then return true end
local _0xB2C3 = tool.Name:lower()
return _0xB2C3:find("knife", 1, true) ~= nil or _0xB2C3:find("cuchillo", 1, true) ~= nil
or _0xB2C3:find("dagger", 1, true) ~= nil
end
_0x8CEB = function(tool)
if not tool or not tool:IsA("Tool") then return false end
local _0x73F3 = tool:FindFirstChild("showBeam")
if _0x73F3 ~= nil and _0x73F3:IsA("RemoteEvent") then return true end
local _0xB2C3 = tool.Name:lower()
return _0xB2C3:find("gun", 1, true) ~= nil or _0xB2C3:find("revolver", 1, true) ~= nil
or _0xB2C3:find("pistol", 1, true) ~= nil or _0xB2C3:find("sheriff", 1, true) ~= nil
end
_0x2B12 = function()
local _0x4708 = _0x6DBB.Character
if _0x4708 then
for _, tool in ipairs(_0x4708:GetChildren()) do
if _0x8CEB(tool) then return tool end
end
end
local _0x3367 = _0x6DBB:FindFirstChildOfClass("Backpack")
if _0x3367 then
for _, tool in ipairs(_0x3367:GetChildren()) do
if _0x8CEB(tool) then return tool end
end
end
return nil
end
_0x2611 = function()
local _0x4708 = _0x6DBB.Character
if _0x4708 then
for _, tool in ipairs(_0x4708:GetChildren()) do
if _0x41FF(tool) then return tool end
end
end
local _0x3367 = _0x6DBB:FindFirstChildOfClass("Backpack")
if _0x3367 then
for _, tool in ipairs(_0x3367:GetChildren()) do
if _0x41FF(tool) then return tool end
end
end
return nil
end
end
local function _0x9CA5(tool)
if not tool or not tool:IsA("Tool") then return end
pcall(function()
local _0xE12F = {"EquipTime","EquipDelay","DeployTime","PulloutTime","ReloadTime","Cooldown","FireRate","ShotCooldown","Debounce"}
for _, _0xB7DC in ipairs(_0xE12F) do
if tool:GetAttribute(_0xB7DC) ~= nil then
tool:SetAttribute(_0xB7DC, 0.01)
end
end
if tool:GetAttribute("CanShoot") == false then
tool:SetAttribute("CanShoot", true)
end
if tool:GetAttribute("Ready") == false then
tool:SetAttribute("Ready", true)
end
if tool:GetAttribute("Reloading") == true then
tool:SetAttribute("Reloading", false)
end
for _, desc in ipairs(tool:GetDescendants()) do
if desc:IsA("NumberValue") or desc:IsA("IntValue") then
local _0xD3DD = desc.Name:lower()
if _0xD3DD:find("cooldown") or _0xD3DD:find("reload") or _0xD3DD:find("equip") or _0xD3DD:find("firerate") or _0xD3DD:find("delay") then
desc.Value = 0.01
end
elseif desc:IsA("BoolValue") then
local _0xD3DD = desc.Name:lower()
if _0xD3DD:find("reload") or _0xD3DD:find("cooldown") then
desc.Value = false
elseif _0xD3DD:find("canshoot") or _0xD3DD:find("ready") then
desc.Value = true
end
end
end
end)
end
local function _0xF180(_0x85C6, _0x7A03, _0x4D47)
if not _0x85C6 or not _0x7A03 or not _0x4D47 then return end
_0x9CA5(_0x4D47)
if _0x4D47.Parent ~= _0x85C6 then
pcall(function()
_0x7A03:EquipTool(_0x4D47)
_0x4D47.Parent = _0x85C6
end)
end
pcall(function()
_0x4D47:Activate()
for _, desc in ipairs(_0x4D47:GetDescendants()) do
if desc:IsA("RemoteEvent") then
local _0xD3DD = desc.Name:lower()
if _0xD3DD:find("fire") or _0xD3DD:find("shoot") or _0xD3DD:find("attack") then
local _0x37FF = _0x3439().RoxHubTargetPart
if _0x37FF and _0x37FF.Parent then
desc:FireServer(_0x37FF.Position, _0x37FF)
end
end
end
end
task.delay(0.015, function()
if _0x4D47 and _0x4D47.Parent == _0x85C6 then
_0x4D47:Deactivate()
end
end)
end)
end
_0x3439().RoxHubAutoEventFarm = false
task.spawn(function()
local _0x982D, _0x1AF6
while task.wait(0.05) do
if not _0x3439().RoxHubAutoEventFarm then continue end
pcall(function()
if not _0x1AF6 then
_0x982D = _0x350E:FindFirstChild("Packages")
_0x982D = _0x982D and _0x982D:FindFirstChild("Networking")
_0x1AF6 = _0x982D and _0x982D:FindFirstChild("RE/Events/CollectEventSpawnable")
end
if _0x1AF6 then _0x1AF6:FireServer() end
end)
local _0x85C6 = _0x6DBB.Character
local _0xAACE = _0x85C6 and _0x85C6:FindFirstChild("HumanoidRootPart")
if _0xAACE then
local _0xED3C = workspace:FindFirstChild("SpawnablesClient")
if _0xED3C then
for _, obj in ipairs(_0xED3C:GetChildren()) do
if not _0x3439().RoxHubAutoEventFarm then break end
local _0x0C63 = obj:FindFirstChild("Touch")
if _0x0C63 then
pcall(function()
firetouchinterest(_0xAACE, _0x0C63, 0)
firetouchinterest(_0xAACE, _0x0C63, 1)
end)
end
end
end
end
end
end)
local function _0x0FB6(_0x4D47, _0x85C6)
if not _0x4D47 then return false end
local _0x165B = {"Reloading","IsReloading","reloading","OnCooldown","CooldownActive"}
for _, _0xB7DC in ipairs(_0x165B) do
if _0x4D47:GetAttribute(_0xB7DC) == true or (_0x85C6 and _0x85C6:GetAttribute(_0xB7DC) == true) then
return true
end
end
if _0x4D47:GetAttribute("CanShoot") == false or _0x4D47:GetAttribute("Ready") == false then
return true
end
local _0x3B05 = {"Ammo","Clip","Mag","CurrentAmmo","Bullets"}
for _, _0xB7DC in ipairs(_0x3B05) do
local _0x473D = _0x4D47:GetAttribute(_0xB7DC)
if type(_0x473D) =="number"and _0x473D <= 0 then
return true
end
end
for _, desc in ipairs(_0x4D47:GetDescendants()) do
if desc:IsA("BoolValue") then
local _0xD3DD = desc.Name:lower()
if (_0xD3DD:find("reload") or _0xD3DD:find("cooldown")) and desc.Value == true then
return true
end
if (_0xD3DD:find("canshoot") or _0xD3DD:find("ready")) and desc.Value == false then
return true
end
elseif desc:IsA("IntValue") or desc:IsA("NumberValue") then
local _0xD3DD = desc.Name:lower()
if (_0xD3DD =="ammo"or _0xD3DD =="clip"or _0xD3DD =="mag"or _0xD3DD =="currentammo"or _0xD3DD =="bullets") and desc.Value <= 0 then
return true
end
end
end
return false
end
local _0xE4E1 = nil
local function _0x3085()
local _0xFD4C = Vector3.new(0, 720, 0)
if not _0xE4E1 or not _0xE4E1.Parent then
_0xE4E1 = Instance.new("Part")
_0xE4E1.Name ="MelodySafeSpot"_0xE4E1.Size = Vector3.new(24, 2, 24)
_0xE4E1.Position = _0xFD4C - Vector3.new(0, 4, 0)
_0xE4E1.Anchored = true
_0xE4E1.CanCollide = true
_0xE4E1.Transparency = 0.65
_0xE4E1.Color = Color3.fromRGB(149, 108, 244)
_0xE4E1.Material = Enum.Material.Neon
_0xE4E1.Parent = workspace
end
return _0xFD4C
end
local function _0x1656()
if _0xE4E1 then
_0xE4E1:Destroy()
_0xE4E1 = nil
end
end
local _0xBAF9 = false
local _0x4392 = 65
local _0xCF97 = 6
local _0xF3F4 = nil
local function _0x10A9()
_0xBAF9 = false
if _0xF3F4 then
_0xF3F4:Disconnect()
_0xF3F4 = nil
end
_0x3439().RoxHubTargetPart = nil
_0x1656()
end
local function _0x6DC9()
if _0xBAF9 then return end
_0xBAF9 = true
_0x0CE0()
local _0x6F68 = nil
local _0xBA7A = 1
local _0x65DC = 0
local _0x073E = 0
local _0x01A1 = 0
local _0x2996 = {
Vector3.new(0, 0.5, 1),
Vector3.new(-0.75, 0.5, 0.8),
Vector3.new(0.75, 0.5, 0.8),
Vector3.new(-0.95, 1.2, 0.4),
Vector3.new(0.95, 1.2, 0.4)
}
local function _0xF941(_0xB9C0)
local _0x527F, _0x0804 = nil, math.huge
for _, _0x4939 in ipairs(_0xF802:GetPlayers()) do
if _0x4939 ~= _0x6DBB and _0x81EC(_0x4939) and _0x4939.Character then
local _0x18F2 = _0x4939.Character:FindFirstChild("HumanoidRootPart")
local _0x7A03 = _0x4939.Character:FindFirstChildOfClass("Humanoid")
if _0x18F2 and _0x7A03 and _0x7A03.Health > 0 then
local _0x5123 = (_0x18F2.Position - _0xB9C0).Magnitude
if _0x5123 < _0x0804 then
_0x0804 = _0x5123
_0x527F = _0x4939
end
end
end
end
return _0x527F
end
_0xF3F4 = _0xCDB7.Heartbeat:Connect(function()
if not _0xBAF9 then return end
if not _0x7569() then
_0x6F68 = nil
_0x01A1 = 0
_0x073E = 0
_0x3439().RoxHubTargetPart = nil
return
end
local _0x85C6 = _0x6DBB.Character
local _0x6083 = _0x85C6 and _0x85C6:FindFirstChild("HumanoidRootPart")
local _0xEFA7 = _0x85C6 and _0x85C6:FindFirstChildOfClass("Humanoid")
if not _0x6083 or not _0xEFA7 or _0xEFA7.Health <= 0 then return end
local _0xAD01 = os.clock()
if _0x6F68 ~= nil then
local _0xB753 = _0x6F68.Parent and _0x81EC(_0x6F68)
local _0x856C = _0xB753 and _0x6F68.Character
local _0x5F38 = _0x856C and _0x856C:FindFirstChildOfClass("Humanoid")
if not _0xB753 or not _0x5F38 or _0x5F38.Health <= 0 then
_0x6F68 = nil
_0x01A1 = _0xAD01 + 2
_0x073E = 0
_0x3439().RoxHubTargetPart = nil
end
end
if _0xAD01 < _0x01A1 then
_0x3439().RoxHubTargetPart = nil
local _0xFD4C = _0x3085()
pcall(function()
_0x6083.CFrame = CFrame.new(_0xFD4C)
_0x6083.AssemblyLinearVelocity = Vector3.zero
_0x6083.AssemblyAngularVelocity = Vector3.zero
end)
return
end
local _0x4D47 = _0x2B12()
if _0x4D47 then
_0x9CA5(_0x4D47)
if _0x4D47.Parent ~= _0x85C6 then
pcall(function()
_0xEFA7:EquipTool(_0x4D47)
_0x4D47.Parent = _0x85C6
end)
end
end
if _0x0FB6(_0x4D47, _0x85C6) then
_0x3439().RoxHubTargetPart = nil
local _0xFD4C = _0x3085()
pcall(function()
_0x6083.CFrame = CFrame.new(_0xFD4C)
_0x6083.AssemblyLinearVelocity = Vector3.zero
_0x6083.AssemblyAngularVelocity = Vector3.zero
end)
return
end
if not _0x6F68 then
_0x6F68 = _0xF941(_0x6083.Position)
_0x073E = 0
if not _0x6F68 then
_0x3439().RoxHubTargetPart = nil
return
end
end
local _0x50B5 = _0x6F68.Character
local _0x2A7C = _0x50B5 and _0x50B5:FindFirstChild("HumanoidRootPart")
local _0x2134 = _0x50B5 and _0x50B5:FindFirstChild("Head")
local _0xAAF2 = _0x50B5 and _0x50B5:FindFirstChildOfClass("Humanoid")
if not _0x2A7C or not _0xAAF2 or _0xAAF2.Health <= 0 then
_0x6F68 = nil
_0x01A1 = _0xAD01 + 2
_0x073E = 0
_0x3439().RoxHubTargetPart = nil
return
end
local _0xFD12 = math.clamp(0.45 - (_0x4392 / 100) * 0.39, 0.05, 0.45)
if _0xAD01 - _0x65DC >= _0xFD12 then
_0xBA7A = (_0xBA7A % #_0x2996) + 1
_0x65DC = _0xAD01
end
local _0x2D88 = _0x2996[_0xBA7A]
local _0xDA3D = (_0x2A7C.CFrame * CFrame.new(
_0x2D88.X * _0xCF97,
_0x2D88.Y,
_0x2D88.Z * _0xCF97
)).Position
local _0xE25D = _0x2134 or _0x2A7C
_0x3439().RoxHubTargetPart = _0xE25D
pcall(function()
_0x6083.CFrame = CFrame.lookAt(_0xDA3D, _0xE25D.Position)
_0x6083.AssemblyLinearVelocity = Vector3.zero
_0x6083.AssemblyAngularVelocity = Vector3.zero
end)
if _0x4D47 then
local _0xE0CA = math.clamp(0.16 - (_0x4392 / 100) * 0.11, 0.04, 0.16)
if _0x073E == 0 or (_0xAD01 - _0x073E) >= _0xE0CA then
_0x073E = _0xAD01
_0xF180(_0x85C6, _0xEFA7, _0x4D47)
end
end
end)
end
local _0x7A39 = false
local _0x7804 = 65
local _0x58B4 = nil
local function _0x9B09()
_0x7A39 = false
if _0x58B4 then
_0x58B4:Disconnect()
_0x58B4 = nil
end
if not _0xBAF9 then
_0x1656()
end
end
local function _0x3A29()
if _0x7A39 then return end
_0x7A39 = true
_0x0CE0()
local _0xD863 = nil
local _0xF5F1 = 1
local _0x20F0 = 0
local _0x725A = 0
local _0x01A1 = 0
_0x58B4 = _0xCDB7.Heartbeat:Connect(function()
if not _0x7A39 then return end
if not _0x7569() then
_0xD863 = nil
_0x01A1 = 0
return
end
local _0x85C6 = _0x6DBB.Character
local _0x6083 = _0x85C6 and _0x85C6:FindFirstChild("HumanoidRootPart")
local _0xEFA7 = _0x85C6 and _0x85C6:FindFirstChildOfClass("Humanoid")
if not _0x6083 or not _0xEFA7 or _0xEFA7.Health <= 0 then return end
local _0xAD01 = os.clock()
if _0xD863 ~= nil then
local _0xB753 = _0xD863.Parent and _0x81EC(_0xD863)
local _0x856C = _0xB753 and _0xD863.Character
local _0x5F38 = _0x856C and _0x856C:FindFirstChildOfClass("Humanoid")
if not _0xB753 or not _0x5F38 or _0x5F38.Health <= 0 then
_0xD863 = nil
_0x01A1 = _0xAD01 + 2
end
end
if _0xAD01 < _0x01A1 then
local _0xFD4C = _0x3085()
pcall(function()
_0x6083.CFrame = CFrame.new(_0xFD4C)
_0x6083.AssemblyLinearVelocity = Vector3.zero
_0x6083.AssemblyAngularVelocity = Vector3.zero
end)
return
end
if not _0xD863 then
local _0x8B07, _0x0804 = nil, math.huge
for _, _0x4939 in ipairs(_0xF802:GetPlayers()) do
if _0x4939 ~= _0x6DBB and _0x81EC(_0x4939) and _0x4939.Character then
local _0x2EE3 = _0x4939.Character:FindFirstChild("HumanoidRootPart")
local _0xF09D = _0x4939.Character:FindFirstChildOfClass("Humanoid")
if _0x2EE3 and _0xF09D and _0xF09D.Health > 0 then
local _0xC2AD = (_0x2EE3.Position - _0x6083.Position).Magnitude
if _0xC2AD < _0x0804 then
_0x0804 = _0xC2AD
_0x8B07 = _0x4939
end
end
end
end
_0xD863 = _0x8B07
if not _0xD863 then return end
end
local _0x50B5 = _0xD863.Character
local _0x2A7C = _0x50B5 and _0x50B5:FindFirstChild("HumanoidRootPart")
local _0xAAF2 = _0x50B5 and _0x50B5:FindFirstChildOfClass("Humanoid")
if not _0x2A7C or not _0xAAF2 or _0xAAF2.Health <= 0 then
_0xD863 = nil
_0x01A1 = _0xAD01 + 2
return
end
local _0xA09F = math.clamp(0.35 - (_0x7804 / 100) * 0.29, 0.05, 0.35)
if _0xAD01 - _0x20F0 >= _0xA09F then
_0xF5F1 = -_0xF5F1
_0x20F0 = _0xAD01
end
local _0xC694 = (_0x2A7C.CFrame * CFrame.new(_0xF5F1 * 1.1, 0.2, 2.3)).Position
pcall(function()
_0x6083.CFrame = CFrame.lookAt(_0xC694, _0x2A7C.Position)
_0x6083.AssemblyLinearVelocity = Vector3.zero
_0x6083.AssemblyAngularVelocity = Vector3.zero
end)
local _0x6DFB = _0x2611()
if _0x6DFB then
if _0x6DFB.Parent ~= _0x85C6 then
pcall(function()
_0xEFA7:EquipTool(_0x6DFB)
_0x6DFB.Parent = _0x85C6
end)
end
local _0x3091 = math.clamp(0.24 - (_0x7804 / 100) * 0.16, 0.07, 0.24)
if _0x6DFB.Parent == _0x85C6 and (_0xAD01 - _0x725A) >= _0x3091 then
_0x725A = _0xAD01
pcall(function()
_0x6DFB:Activate()
local _0x28A2 = _0x6DFB:FindFirstChild("Slash")
if _0x28A2 and _0x28A2:IsA("RemoteEvent") then
_0x28A2:FireServer()
end
end)
end
end
end)
end
local function _0x6EE7()
local _0xE6A7
pcall(function() _0xE6A7 = _0xCC14 end)
if not _0xE6A7 then _0xE6A7 = _0x561E end
local _0x49B2 = _0xE6A7:FindFirstChild("MelodyDuelsUI")
if _0x49B2 then _0x49B2:Destroy() end
local _0x56B3 = Instance.new("ScreenGui")
_0x56B3.Name ="MelodyDuelsUI"_0x56B3.ResetOnSpawn = false
_0x56B3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x56B3.Parent = _0xE6A7
local _0xE4A0 = {
Background = Color3.fromRGB(16, 17, 22),
_0xE5A5 = Color3.fromRGB(20, 21, 28),
_0x5D1C = Color3.fromRGB(22, 23, 30),
_0x89EE = Color3.fromRGB(26, 28, 36),
Input = Color3.fromRGB(19, 20, 26),
TextBold = Color3.fromRGB(255, 255, 255),
TextNormal = Color3.fromRGB(185, 190, 205),
OffState = Color3.fromRGB(48, 51, 64),
CloseRed = Color3.fromRGB(225, 68, 78),
Success = Color3.fromRGB(56, 193, 144),
Warning = Color3.fromRGB(245, 158, 11),
Accent = Color3.fromRGB(149, 108, 244)
}
local _0x63BE = Enum.Font.GothamBold
local _0xCE01 = Enum.Font.Gotham
local _0x5427 = {
{ Name ="Morado Real", Color = Color3.fromRGB(149, 108, 244) },
{ Name ="Violeta Neón", Color = Color3.fromRGB(178, 75, 243) },
{ Name ="Rosa Coral", Color = Color3.fromRGB(244, 93, 127) },
{ Name ="Azul Cielo", Color = Color3.fromRGB(66, 153, 225) },
{ Name ="Cian Neón", Color = Color3.fromRGB(0, 225, 255) },
{ Name ="Verde Menta", Color = Color3.fromRGB(56, 193, 144) },
{ Name ="Esmeralda", Color = Color3.fromRGB(34, 197, 94) },
{ Name ="Rojo Carmesí", Color = Color3.fromRGB(225, 68, 78) },
{ Name ="Dorado", Color = Color3.fromRGB(236, 182, 58) },
{ Name ="Naranja Vivo", Color = Color3.fromRGB(249, 115, 22) },
{ Name ="Magenta", Color = Color3.fromRGB(236, 72, 153) },
{ Name ="Blanco Puro", Color = Color3.fromRGB(245, 245, 245) }
}
local _0xCF3A = {}
local _0xADE4 = {}
local _0xA168 ="Inicio"local function _0x1736(_0x0A80, dragHandle)
local _0x9FBC, _0xCA32, _0x314C, _0x620E
dragHandle = dragHandle or _0x0A80
dragHandle.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x9FBC = true
_0x314C = input.Position
_0x620E = _0x0A80.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
_0x9FBC = false
end
end)
end
end)
dragHandle.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
_0xCA32 = input
end
end)
_0x477F.InputChanged:Connect(function(input)
if input == _0xCA32 and _0x9FBC then
local _0x0B21 = input.Position - _0x314C
_0x0A80.Position = UDim2.new(
_0x620E.X.Scale, _0x620E.X.Offset + _0x0B21.X,
_0x620E.Y.Scale, _0x620E.Y.Offset + _0x0B21.Y
)
end
end)
end
local _0xD720 = Instance.new("Frame")
_0xD720.Name ="FPSCounter"_0xD720.Size = UDim2.new(0, 96, 0, 28)
_0xD720.Position = UDim2.new(1, -110, 0, 12)
_0xD720.BackgroundColor3 = _0xE4A0.Header
_0xD720.BackgroundTransparency = 0.1
_0xD720.BorderSizePixel = 0
_0xD720.Visible = true
_0xD720.Parent = _0x56B3
Instance.new("UICorner", _0xD720).CornerRadius = UDim.new(0, 10)
local _0x36EE = Instance.new("TextLabel")
_0x36EE.Size = UDim2.new(1, 0, 1, 0)
_0x36EE.BackgroundTransparency = 1
_0x36EE.Font = _0x63BE
_0x36EE.Text ="FPS: 60"_0x36EE.TextColor3 = _0xE4A0.Accent
_0x36EE.TextSize = 12
_0x36EE.Parent = _0xD720
_0x1736(_0xD720)
local _0xB39B = 0
local _0x5BAA = os.clock()
_0xCDB7.RenderStepped:Connect(function()
_0xB39B += 1
local _0xAD01 = os.clock()
if _0xAD01 - _0x5BAA >= 0.5 then
local _0x26B1 = math.floor(_0xB39B / (_0xAD01 - _0x5BAA) + 0.5)
_0x36EE.Text ="FPS: ".. tostring(_0x26B1)
_0xB39B = 0
_0x5BAA = _0xAD01
end
end)
local _0x9304 = Instance.new("ImageButton")
_0x9304.Name ="ToggleMenuButton"_0x9304.Size = UDim2.new(0, 46, 0, 46)
_0x9304.Position = UDim2.new(0, 18, 0.5, -23)
_0x9304.BackgroundColor3 = _0xE4A0.Card
_0x9304.BackgroundTransparency = 0.1
_0x9304.BorderSizePixel = 0
_0x9304.Image = _0xDD3F
_0x9304.ScaleType = Enum.ScaleType.Crop
_0x9304.Visible = false
_0x9304.Parent = _0x56B3
Instance.new("UICorner", _0x9304).CornerRadius = UDim.new(0, 13)
_0x1736(_0x9304)
local _0x1750 = UDim2.new(0, 460, 0, 330)
local _0x68B7 = UDim2.new(0, 560, 0, 410)
local _0xC2DC = false
local _0xCDE6 = Instance.new("Frame")
_0xCDE6.Name ="MainFrame"_0xCDE6.Size = _0x1750
_0xCDE6.Position = UDim2.new(0.5, -230, 0.5, -165)
_0xCDE6.BackgroundColor3 = _0xE4A0.Background
_0xCDE6.BackgroundTransparency = 0.1
_0xCDE6.BorderSizePixel = 0
_0xCDE6.Visible = true
_0xCDE6.ClipsDescendants = true
_0xCDE6.Parent = _0x56B3
Instance.new("UICorner", _0xCDE6).CornerRadius = UDim.new(0, 14)
local _0x5D1C = Instance.new("Frame")
_0x5D1C.Name ="Header"_0x5D1C.Size = UDim2.new(1, 0, 0, 46)
_0x5D1C.BackgroundColor3 = _0xE4A0.Header
_0x5D1C.BackgroundTransparency = 0.1
_0x5D1C.BorderSizePixel = 0
_0x5D1C.Parent = _0xCDE6
Instance.new("UICorner", _0x5D1C).CornerRadius = UDim.new(0, 14)
local _0xEDE2 = Instance.new("ImageLabel")
_0xEDE2.Size = UDim2.new(0, 30, 0, 30)
_0xEDE2.Position = UDim2.new(0, 12, 0.5, -15)
_0xEDE2.BackgroundColor3 = _0xE4A0.Card
_0xEDE2.BorderSizePixel = 0
_0xEDE2.Image = _0xDD3F
_0xEDE2.ScaleType = Enum.ScaleType.Crop
_0xEDE2.Parent = _0x5D1C
Instance.new("UICorner", _0xEDE2).CornerRadius = UDim.new(0, 9)
task.spawn(function()
local _0xDAEE = _0xC451(_0x5907, _0x1F38, _0xDD3F)
_0x9304.Image = _0xDAEE
_0xEDE2.Image = _0xDAEE
end)
local _0xFDF2 = Instance.new("TextLabel")
_0xFDF2.Size = UDim2.new(1, -150, 0, 20)
_0xFDF2.Position = UDim2.new(0, 48, 0, 6)
_0xFDF2.BackgroundTransparency = 1
_0xFDF2.Font = _0x63BE
_0xFDF2.Text ="Melody Hub"_0xFDF2.TextColor3 = _0xE4A0.TextBold
_0xFDF2.TextSize = 15
_0xFDF2.TextXAlignment = Enum.TextXAlignment.Left
_0xFDF2.Parent = _0x5D1C
local _0x30F0 = Instance.new("TextLabel")
_0x30F0.Size = UDim2.new(1, -150, 0, 14)
_0x30F0.Position = UDim2.new(0, 48, 0, 25)
_0x30F0.BackgroundTransparency = 1
_0x30F0.Font = _0xCE01
_0x30F0.Text ="By Arlette-Xz"_0x30F0.TextColor3 = _0xE4A0.Accent
_0x30F0.TextSize = 11
_0x30F0.TextXAlignment = Enum.TextXAlignment.Left
_0x30F0.Parent = _0x5D1C
local function _0x3B94(iconType, offsetRight, hoverColor)
local _0x7F8B = Instance.new("TextButton")
_0x7F8B.Size = UDim2.new(0, 26, 0, 26)
_0x7F8B.Position = UDim2.new(1, offsetRight, 0.5, -13)
_0x7F8B.BackgroundColor3 = _0xE4A0.Card
_0x7F8B.BackgroundTransparency = 0.08
_0x7F8B.BorderSizePixel = 0
_0x7F8B.Text =""_0x7F8B.AutoButtonColor = false
_0x7F8B.Parent = _0x5D1C
Instance.new("UICorner", _0x7F8B).CornerRadius = UDim.new(0, 8)
local _0xD470 = Instance.new("Frame")
_0xD470.Size = UDim2.new(0, 14, 0, 14)
_0xD470.Position = UDim2.new(0.5, -7, 0.5, -7)
_0xD470.BackgroundTransparency = 1
_0xD470.Parent = _0x7F8B
if iconType =="minimize"then
local _0x56D2 = Instance.new("Frame")
_0x56D2.Size = UDim2.new(0, 10, 0, 2)
_0x56D2.Position = UDim2.new(0.5, -5, 0.5, 2)
_0x56D2.BackgroundColor3 = _0xE4A0.TextBold
_0x56D2.BorderSizePixel = 0
_0x56D2.Parent = _0xD470
Instance.new("UICorner", _0x56D2).CornerRadius = UDim.new(1, 0)
elseif iconType =="expand"then
local _0x925D = Instance.new("Frame")
_0x925D.Size = UDim2.new(0, 9, 0, 9)
_0x925D.Position = UDim2.new(0.5, -4.5, 0.5, -4.5)
_0x925D.BackgroundTransparency = 1
_0x925D.Parent = _0xD470
Instance.new("UICorner", _0x925D).CornerRadius = UDim.new(0, 2)
local _0x01DE = Instance.new("UIStroke")
_0x01DE.Color = _0xE4A0.TextBold
_0x01DE.Thickness = 1.6
_0x01DE.Parent = _0x925D
elseif iconType =="close"then
local _0x4381 = Instance.new("Frame")
_0x4381.Size = UDim2.new(0, 12, 0, 2)
_0x4381.Position = UDim2.new(0.5, -6, 0.5, -1)
_0x4381.Rotation = 45
_0x4381.BackgroundColor3 = _0xE4A0.TextBold
_0x4381.BorderSizePixel = 0
_0x4381.Parent = _0xD470
Instance.new("UICorner", _0x4381).CornerRadius = UDim.new(1, 0)
local _0x35AC = Instance.new("Frame")
_0x35AC.Size = UDim2.new(0, 12, 0, 2)
_0x35AC.Position = UDim2.new(0.5, -6, 0.5, -1)
_0x35AC.Rotation = -45
_0x35AC.BackgroundColor3 = _0xE4A0.TextBold
_0x35AC.BorderSizePixel = 0
_0x35AC.Parent = _0xD470
Instance.new("UICorner", _0x35AC).CornerRadius = UDim.new(1, 0)
end
_0x7F8B.MouseEnter:Connect(function()
_0x45B6:Create(_0x7F8B, TweenInfo.new(0.15), { BackgroundColor3 = hoverColor }):Play()
end)
_0x7F8B.MouseLeave:Connect(function()
_0x45B6:Create(_0x7F8B, TweenInfo.new(0.15), { BackgroundColor3 = _0xE4A0.Card }):Play()
end)
return _0x7F8B
end
local _0x90FD = _0x3B94("minimize", -96, _0xE4A0.OffState)
local _0x8C29 = _0x3B94("expand", -64, _0xE4A0.OffState)
local _0xC9D7 = _0x3B94("close", -32, _0xE4A0.CloseRed)
_0x1736(_0xCDE6, _0x5D1C)
local _0xE5A5 = Instance.new("Frame")
_0xE5A5.Size = UDim2.new(0, 126, 1, -54)
_0xE5A5.Position = UDim2.new(0, 4, 0, 50)
_0xE5A5.BackgroundColor3 = _0xE4A0.Sidebar
_0xE5A5.BackgroundTransparency = 0.1
_0xE5A5.BorderSizePixel = 0
_0xE5A5.Parent = _0xCDE6
Instance.new("UICorner", _0xE5A5).CornerRadius = UDim.new(0, 12)
local _0x6362 = Instance.new("UIListLayout")
_0x6362.Padding = UDim.new(0, 5)
_0x6362.SortOrder = Enum.SortOrder.LayoutOrder
_0x6362.HorizontalAlignment = Enum.HorizontalAlignment.Center
_0x6362.Parent = _0xE5A5
local _0xAA01 = Instance.new("UIPadding")
_0xAA01.PaddingTop = UDim.new(0, 8)
_0xAA01.PaddingBottom = UDim.new(0, 8)
_0xAA01.Parent = _0xE5A5
local _0x89F9 = Instance.new("Frame")
_0x89F9.Size = UDim2.new(1, -134, 1, -46)
_0x89F9.Position = UDim2.new(0, 134, 0, 46)
_0x89F9.BackgroundTransparency = 1
_0x89F9.Parent = _0xCDE6
local _0xF45A = {}
local function _0x9C03(tabName, parent)
local _0x925D = Instance.new("Frame")
_0x925D.Size = UDim2.new(0, 14, 0, 14)
_0x925D.Position = UDim2.new(0, 9, 0.5, -7)
_0x925D.BackgroundTransparency = 1
_0x925D.Parent = parent
local function _0x27FC(x, y, w, _0xF09D, rot, _0x2EE3)
local _0x6773 = Instance.new("Frame")
_0x6773.Size = UDim2.new(0, w, 0, _0xF09D)
_0x6773.Position = UDim2.new(0, x, 0, y)
_0x6773.Rotation = rot or 0
_0x6773.BackgroundColor3 = _0xE4A0.TextBold
_0x6773.BorderSizePixel = 0
_0x6773.Parent = _0x925D
if _0x2EE3 then Instance.new("UICorner", _0x6773).CornerRadius = UDim.new(0, _0x2EE3) end
return _0x6773
end
if tabName =="Inicio"then
_0x27FC(2.5, 6, 9, 6, 0, 2)
_0x27FC(1, 3.5, 7, 2, -35, 1)
_0x27FC(6, 3.5, 7, 2, 35, 1)
elseif tabName =="Aimbot"then
_0x27FC(6, 1, 2, 12, 0, 1)
_0x27FC(1, 6, 12, 2, 0, 1)
_0x27FC(4.5, 4.5, 5, 5, 0, 3)
elseif tabName =="Visuals"then
_0x27FC(1, 4.5, 12, 5, 0, 3)
_0x27FC(5.5, 5.5, 3, 3, 0, 2)
elseif tabName =="Movimiento"then
_0x27FC(2, 6, 9, 2, 0, 1)
_0x27FC(7, 4, 5, 2, 45, 1)
_0x27FC(7, 8, 5, 2, -45, 1)
elseif tabName =="Animaciones"then
_0x27FC(5, 1, 4, 4, 0, 2)
_0x27FC(3.5, 5.5, 7, 4.5, 0, 2)
_0x27FC(3.5, 10, 2.5, 3.5, 0, 1)
_0x27FC(8, 10, 2.5, 3.5, 0, 1)
elseif tabName =="Farm & Kills"then
_0x27FC(2, 10, 10, 2, -45, 1)
_0x27FC(2, 3, 10, 2, 45, 1)
end
end
local function _0x2AA6(tabName)
_0xA168 = tabName
for _0xB2C3, page in pairs(_0xF45A) do
page.Visible = (_0xB2C3 == tabName)
end
for _0xB2C3, _0x101C in pairs(_0xADE4) do
local _0x9161 = (_0xB2C3 == tabName)
_0x101C.Button.BackgroundColor3 = _0x9161 and _0xE4A0.Accent or _0xE4A0.Card
_0x101C.Label.TextColor3 = _0x9161 and _0xE4A0.TextBold or _0xE4A0.TextNormal
_0x101C.Label.Font = _0x9161 and _0x63BE or _0xCE01
end
end
local function _0x2E8B(tabName, order)
local _0x3067 = Instance.new("ScrollingFrame")
_0x3067.Name = tabName
_0x3067.Size = UDim2.new(1, -12, 1, -12)
_0x3067.Position = UDim2.new(0, 6, 0, 6)
_0x3067.BackgroundTransparency = 1
_0x3067.BorderSizePixel = 0
_0x3067.ScrollBarThickness = 3
_0x3067.ScrollBarImageColor3 = _0xE4A0.Accent
_0x3067.CanvasSize = UDim2.new(0, 0, 0, 0)
_0x3067.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x3067.Visible = false
_0x3067.Parent = _0x89F9
local _0x4BA9 = Instance.new("UIListLayout")
_0x4BA9.Padding = UDim.new(0, 6)
_0x4BA9.SortOrder = Enum.SortOrder.LayoutOrder
_0x4BA9.Parent = _0x3067
local _0x8535 = Instance.new("UIPadding")
_0x8535.PaddingTop = UDim.new(0, 2)
_0x8535.PaddingBottom = UDim.new(0, 10)
_0x8535.PaddingRight = UDim.new(0, 5)
_0x8535.Parent = _0x3067
_0xF45A[tabName] = _0x3067
local _0xF9A2 = Instance.new("TextButton")
_0xF9A2.Size = UDim2.new(1, -12, 0, 32)
_0xF9A2.BackgroundColor3 = _0xE4A0.Card
_0xF9A2.BackgroundTransparency = 0.1
_0xF9A2.BorderSizePixel = 0
_0xF9A2.Text =""_0xF9A2.AutoButtonColor = false
_0xF9A2.LayoutOrder = order
_0xF9A2.Parent = _0xE5A5
Instance.new("UICorner", _0xF9A2).CornerRadius = UDim.new(0, 9)
_0x9C03(tabName, _0xF9A2)
local _0xD5B4 = Instance.new("TextLabel")
_0xD5B4.Size = UDim2.new(1, -30, 1, 0)
_0xD5B4.Position = UDim2.new(0, 28, 0, 0)
_0xD5B4.BackgroundTransparency = 1
_0xD5B4.Font = _0xCE01
_0xD5B4.Text = tabName
_0xD5B4.TextColor3 = _0xE4A0.TextNormal
_0xD5B4.TextSize = 12
_0xD5B4.TextXAlignment = Enum.TextXAlignment.Left
_0xD5B4.Parent = _0xF9A2
_0xADE4[tabName] = { Button = _0xF9A2, _0x608E = _0xD5B4 }
_0xF9A2.MouseButton1Click:Connect(function()
_0x2AA6(tabName)
end)
return _0x3067
end
local function _0x53D2(parent)
local _0xD3DD = (parent:GetAttribute("_order") or 0) + 1
parent:SetAttribute("_order", _0xD3DD)
return _0xD3DD
end
local function _0x329B(parent, title)
local _0xC274 = Instance.new("TextLabel")
_0xC274.Size = UDim2.new(1, 0, 0, 20)
_0xC274.BackgroundTransparency = 1
_0xC274.Font = _0x63BE
_0xC274.Text = title
_0xC274.TextColor3 = _0xE4A0.TextBold
_0xC274.TextSize = 12
_0xC274.TextXAlignment = Enum.TextXAlignment.Left
_0xC274.LayoutOrder = _0x53D2(parent)
_0xC274.Parent = parent
return _0xC274
end
local function _0x89A8(parent, key, title, subtitle, defaultState, callback)
local _0x9684 = defaultState and true or false
local _0x89EE = Instance.new("Frame")
_0x89EE.Size = UDim2.new(1, 0, 0, 46)
_0x89EE.BackgroundColor3 = _0xE4A0.Card
_0x89EE.BackgroundTransparency = 0.1
_0x89EE.BorderSizePixel = 0
_0x89EE.LayoutOrder = _0x53D2(parent)
_0x89EE.Parent = parent
Instance.new("UICorner", _0x89EE).CornerRadius = UDim.new(0, 10)
local _0xA13E = Instance.new("TextLabel")
_0xA13E.Size = UDim2.new(1, -64, 0, 18)
_0xA13E.Position = UDim2.new(0, 10, 0, 6)
_0xA13E.BackgroundTransparency = 1
_0xA13E.Font = _0x63BE
_0xA13E.Text = title
_0xA13E.TextColor3 = _0xE4A0.TextBold
_0xA13E.TextSize = 12
_0xA13E.TextXAlignment = Enum.TextXAlignment.Left
_0xA13E.TextTruncate = Enum.TextTruncate.AtEnd
_0xA13E.Parent = _0x89EE
local _0x8680 = Instance.new("TextLabel")
_0x8680.Size = UDim2.new(1, -64, 0, 14)
_0x8680.Position = UDim2.new(0, 10, 0, 25)
_0x8680.BackgroundTransparency = 1
_0x8680.Font = _0xCE01
_0x8680.Text = subtitle
_0x8680.TextColor3 = _0xE4A0.TextNormal
_0x8680.TextSize = 10
_0x8680.TextXAlignment = Enum.TextXAlignment.Left
_0x8680.TextTruncate = Enum.TextTruncate.AtEnd
_0x8680.Parent = _0x89EE
local _0xBC1C = Instance.new("TextButton")
_0xBC1C.Size = UDim2.new(0, 40, 0, 22)
_0xBC1C.Position = UDim2.new(1, -50, 0.5, -11)
_0xBC1C.BackgroundColor3 = _0x9684 and _0xE4A0.Accent or _0xE4A0.OffState
_0xBC1C.BorderSizePixel = 0
_0xBC1C.Text =""_0xBC1C.AutoButtonColor = false
_0xBC1C.Parent = _0x89EE
Instance.new("UICorner", _0xBC1C).CornerRadius = UDim.new(1, 0)
local _0x0803 = Instance.new("Frame")
_0x0803.Size = UDim2.new(0, 16, 0, 16)
_0x0803.Position = _0x9684 and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
_0x0803.BackgroundColor3 = _0xE4A0.TextBold
_0x0803.BorderSizePixel = 0
_0x0803.Parent = _0xBC1C
Instance.new("UICorner", _0x0803).CornerRadius = UDim.new(1, 0)
local function _0x98EE(newState, playAudio)
_0x9684 = newState and true or false
_0x45B6:Create(_0x0803, TweenInfo.new(0.16, Enum.EasingStyle.Quad), {
Position = _0x9684 and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
}):Play()
_0xBC1C.BackgroundColor3 = _0x9684 and _0xE4A0.Accent or _0xE4A0.OffState
if playAudio then _0xE037(_0x9684) end
if callback then callback(_0x9684) end
end
_0xCF3A[key] = _0x98EE
_0xBC1C.MouseButton1Click:Connect(function()
_0x98EE(not _0x9684, true)
end)
if _0x9684 and callback then
task.defer(function() callback(true) end)
end
end
local function _0x00AD(parent, key, title, minV, maxV, defaultV, callback)
local _0xECCD = math.floor(math.clamp(defaultV, minV, maxV) + 0.5)
local _0x89EE = Instance.new("Frame")
_0x89EE.Size = UDim2.new(1, 0, 0, 48)
_0x89EE.BackgroundColor3 = _0xE4A0.Card
_0x89EE.BackgroundTransparency = 0.1
_0x89EE.BorderSizePixel = 0
_0x89EE.LayoutOrder = _0x53D2(parent)
_0x89EE.Parent = parent
Instance.new("UICorner", _0x89EE).CornerRadius = UDim.new(0, 10)
local _0xA13E = Instance.new("TextLabel")
_0xA13E.Size = UDim2.new(1, -68, 0, 18)
_0xA13E.Position = UDim2.new(0, 10, 0, 5)
_0xA13E.BackgroundTransparency = 1
_0xA13E.Font = _0x63BE
_0xA13E.Text = title
_0xA13E.TextColor3 = _0xE4A0.TextBold
_0xA13E.TextSize = 12
_0xA13E.TextXAlignment = Enum.TextXAlignment.Left
_0xA13E.Parent = _0x89EE
local _0x78F6 = Instance.new("TextLabel")
_0x78F6.Size = UDim2.new(0, 50, 0, 18)
_0x78F6.Position = UDim2.new(1, -60, 0, 5)
_0x78F6.BackgroundTransparency = 1
_0x78F6.Font = _0x63BE
_0x78F6.Text = tostring(_0xECCD)
_0x78F6.TextColor3 = _0xE4A0.Accent
_0x78F6.TextSize = 12
_0x78F6.TextXAlignment = Enum.TextXAlignment.Right
_0x78F6.Parent = _0x89EE
local _0xB4D3 = Instance.new("Frame")
_0xB4D3.Size = UDim2.new(1, -20, 0, 5)
_0xB4D3.Position = UDim2.new(0, 10, 0, 31)
_0xB4D3.BackgroundColor3 = _0xE4A0.OffState
_0xB4D3.BorderSizePixel = 0
_0xB4D3.Parent = _0x89EE
Instance.new("UICorner", _0xB4D3).CornerRadius = UDim.new(1, 0)
local _0x1C2F = Instance.new("Frame")
_0x1C2F.Size = UDim2.new(math.clamp((_0xECCD - minV) / (maxV - minV), 0, 1), 0, 1, 0)
_0x1C2F.BackgroundColor3 = _0xE4A0.Accent
_0x1C2F.BorderSizePixel = 0
_0x1C2F.Parent = _0xB4D3
Instance.new("UICorner", _0x1C2F).CornerRadius = UDim.new(1, 0)
local _0xEFA2 = Instance.new("TextButton")
_0xEFA2.Size = UDim2.new(1, 0, 0, 22)
_0xEFA2.Position = UDim2.new(0, 0, 0, 24)
_0xEFA2.BackgroundTransparency = 1
_0xEFA2.Text =""_0xEFA2.Parent = _0x89EE
local function _0x7634(newVal)
local _0x75AC = math.floor(math.clamp(newVal, minV, maxV) + 0.5)
local _0x20E4 = (_0x75AC - minV) / (maxV - minV)
_0x1C2F.Size = UDim2.new(_0x20E4, 0, 1, 0)
_0x78F6.Text = tostring(_0x75AC)
if callback then callback(_0x75AC) end
end
_0xCF3A[key] = _0x7634
local _0x9FBC = false
local function _0x0E93(input)
local _0x20E4 = math.clamp((input.Position.X - _0xB4D3.AbsolutePosition.X) / math.max(_0xB4D3.AbsoluteSize.X, 1), 0, 1)
local _0x473D = math.floor(minV + (maxV - minV) * _0x20E4 + 0.5)
_0x7634(_0x473D)
end
_0xEFA2.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x9FBC = true
_0x0E93(input)
end
end)
_0x477F.InputChanged:Connect(function(input)
if _0x9FBC and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
_0x0E93(input)
end
end)
_0x477F.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x9FBC = false
end
end)
if callback then callback(_0xECCD) end
end
local function _0x6E10(parent, key, title, options, defaultIdx, callback)
local _0x6421 = defaultIdx or 1
local _0x89EE = Instance.new("Frame")
_0x89EE.Size = UDim2.new(1, 0, 0, 42)
_0x89EE.BackgroundColor3 = _0xE4A0.Card
_0x89EE.BackgroundTransparency = 0.1
_0x89EE.BorderSizePixel = 0
_0x89EE.LayoutOrder = _0x53D2(parent)
_0x89EE.Parent = parent
Instance.new("UICorner", _0x89EE).CornerRadius = UDim.new(0, 10)
local _0xA13E = Instance.new("TextLabel")
_0xA13E.Size = UDim2.new(1, -135, 1, 0)
_0xA13E.Position = UDim2.new(0, 10, 0, 0)
_0xA13E.BackgroundTransparency = 1
_0xA13E.Font = _0x63BE
_0xA13E.Text = title
_0xA13E.TextColor3 = _0xE4A0.TextBold
_0xA13E.TextSize = 12
_0xA13E.TextXAlignment = Enum.TextXAlignment.Left
_0xA13E.Parent = _0x89EE
local _0x17CA = Instance.new("TextButton")
_0x17CA.Size = UDim2.new(0, 118, 0, 26)
_0x17CA.Position = UDim2.new(1, -128, 0.5, -13)
_0x17CA.BackgroundColor3 = _0xE4A0.Input
_0x17CA.BorderSizePixel = 0
_0x17CA.Font = _0x63BE
_0x17CA.Text = options[_0x6421]
_0x17CA.TextColor3 = _0xE4A0.Accent
_0x17CA.TextSize = 11
_0x17CA.AutoButtonColor = false
_0x17CA.Parent = _0x89EE
Instance.new("UICorner", _0x17CA).CornerRadius = UDim.new(0, 8)
local function _0x3E66(newIdx, playAudio)
_0x6421 = options[newIdx] and newIdx or 1
_0x17CA.Text = options[_0x6421]
if playAudio then _0xE037(true) end
if callback then callback(options[_0x6421]) end
end
_0xCF3A[key] = _0x3E66
_0x17CA.MouseButton1Click:Connect(function()
_0x3E66((_0x6421 % #options) + 1, true)
end)
if callback then callback(options[_0x6421]) end
end
local function _0x7181(parent, key, title, defaultIdx, onSelect)
local _0xD58C = defaultIdx or 1
local _0x89EE = Instance.new("Frame")
_0x89EE.Size = UDim2.new(1, 0, 0, 102)
_0x89EE.BackgroundColor3 = _0xE4A0.Card
_0x89EE.BackgroundTransparency = 0.1
_0x89EE.BorderSizePixel = 0
_0x89EE.LayoutOrder = _0x53D2(parent)
_0x89EE.Parent = parent
Instance.new("UICorner", _0x89EE).CornerRadius = UDim.new(0, 10)
local _0x608E = Instance.new("TextLabel")
_0x608E.Size = UDim2.new(1, -20, 0, 18)
_0x608E.Position = UDim2.new(0, 10, 0, 6)
_0x608E.BackgroundTransparency = 1
_0x608E.Font = _0x63BE
_0x608E.Text = title ..": ".. _0x5427[_0xD58C].Name
_0x608E.TextColor3 = _0xE4A0.TextBold
_0x608E.TextSize = 11
_0x608E.TextXAlignment = Enum.TextXAlignment.Left
_0x608E.Parent = _0x89EE
local _0x9565 = Instance.new("Frame")
_0x9565.Size = UDim2.new(1, -20, 0, 68)
_0x9565.Position = UDim2.new(0, 10, 0, 28)
_0x9565.BackgroundTransparency = 1
_0x9565.Parent = _0x89EE
local _0x03FB = Instance.new("UIGridLayout")
_0x03FB.CellSize = UDim2.new(0, 28, 0, 28)
_0x03FB.CellPadding = UDim2.new(0, 6, 0, 6)
_0x03FB.SortOrder = Enum.SortOrder.LayoutOrder
_0x03FB.Parent = _0x9565
local _0x3087 = {}
local function _0x2AB8(newIdx, playAudio)
_0xD58C = _0x5427[newIdx] and newIdx or 1
for i, _0x7F8B in ipairs(_0x3087) do
_0x7F8B.Text = (i == _0xD58C) and"✓"or""end
_0x608E.Text = title ..": ".. _0x5427[_0xD58C].Name
if playAudio then _0xE037(true) end
if onSelect then onSelect(_0x5427[_0xD58C].Color, _0xD58C) end
end
_0xCF3A[key] = _0x2AB8
for i, item in ipairs(_0x5427) do
local _0x3CFE = Instance.new("TextButton")
_0x3CFE.BackgroundColor3 = item.Color
_0x3CFE.BorderSizePixel = 0
_0x3CFE.Font = _0x63BE
_0x3CFE.Text = (i == _0xD58C) and"✓"or""_0x3CFE.TextColor3 = _0xE4A0.TextBold
_0x3CFE.TextSize = 12
_0x3CFE.LayoutOrder = i
_0x3CFE.Parent = _0x9565
Instance.new("UICorner", _0x3CFE).CornerRadius = UDim.new(0, 8)
_0x3087[i] = _0x3CFE
_0x3CFE.MouseButton1Click:Connect(function()
_0x2AB8(i, true)
end)
end
if onSelect then
onSelect(_0x5427[_0xD58C].Color, _0xD58C)
end
end
local _0xEDBB = _0x2E8B("Inicio", 1)
local _0x0FEB = _0x2E8B("Aimbot", 2)
local _0x0F5B = _0x2E8B("Visuals", 3)
local _0x33F5 = _0x2E8B("Movimiento", 4)
local _0x70CB = _0x2E8B("Animaciones", 5)
local _0xCD21 = _0x2E8B("Farm & Kills", 6)
local _0xFC0E = false
local _0x8420 = false
local _0xFD50 ="Cabeza"local _0xB7A7 = false
local _0xB243 = false
local _0xCDA9 ="Cabeza"local _0xBEFE = false
local _0x5E4D = false
local _0x25E1 = 120
local _0xD32A = false
local _0xAFBB = false
local _0x8B3A = false
local _0xF3BA = false
local _0xCEB5 = false
local _0x5136 = false
_0x3439().RoxHubTargetPart = nil
local function _0xCDE5()
if _0xFC0E or _0x8420 or _0xB7A7
or _0xB243 or _0xD32A
or _0xBAF9 or _0x7A39
or _0x8B3A or _0xF3BA or _0xCEB5 or _0x5136 then
_0x0CE0()
else
_0xEC70()
end
end
_0x329B(_0xEDBB,"Perfil y Créditos")
local _0x54A5 = Instance.new("Frame")
_0x54A5.Size = UDim2.new(1, 0, 0, 74)
_0x54A5.BackgroundColor3 = _0xE4A0.Card
_0x54A5.BackgroundTransparency = 0.1
_0x54A5.BorderSizePixel = 0
_0x54A5.LayoutOrder = _0x53D2(_0xEDBB)
_0x54A5.Parent = _0xEDBB
Instance.new("UICorner", _0x54A5).CornerRadius = UDim.new(0, 10)
local _0x297D = Instance.new("ImageLabel")
_0x297D.Size = UDim2.new(0, 52, 0, 52)
_0x297D.Position = UDim2.new(0, 10, 0.5, -26)
_0x297D.BackgroundColor3 = _0xE4A0.Input
_0x297D.Image ="rbxthumb://type=AvatarHeadShot&id=".. _0x6264.UserId .."&w=150&h=150"_0x297D.Parent = _0x54A5
Instance.new("UICorner", _0x297D).CornerRadius = UDim.new(0, 10)
local _0xF369 = Instance.new("TextLabel")
_0xF369.Size = UDim2.new(1, -74, 0, 18)
_0xF369.Position = UDim2.new(0, 70, 0, 9)
_0xF369.BackgroundTransparency = 1
_0xF369.Font = _0x63BE
_0xF369.Text = _0x6264.DisplayName .." (@".. _0x6264.Name ..")"_0xF369.TextColor3 = _0xE4A0.TextBold
_0xF369.TextSize = 13
_0xF369.TextXAlignment = Enum.TextXAlignment.Left
_0xF369.TextTruncate = Enum.TextTruncate.AtEnd
_0xF369.Parent = _0x54A5
local _0xEB7A = Instance.new("TextLabel")
_0xEB7A.Size = UDim2.new(1, -74, 0, 16)
_0xEB7A.Position = UDim2.new(0, 70, 0, 29)
_0xEB7A.BackgroundTransparency = 1
_0xEB7A.Font = _0xCE01
_0xEB7A.Text ="Jugadores: ".. #_0xF802:GetPlayers() .." · Ping: ..."_0xEB7A.TextColor3 = _0xE4A0.TextNormal
_0xEB7A.TextSize = 11
_0xEB7A.TextXAlignment = Enum.TextXAlignment.Left
_0xEB7A.Parent = _0x54A5
local _0xABB4 = Instance.new("TextLabel")
_0xABB4.Size = UDim2.new(1, -74, 0, 16)
_0xABB4.Position = UDim2.new(0, 70, 0, 47)
_0xABB4.BackgroundTransparency = 1
_0xABB4.Font = _0x63BE
_0xABB4.Text ="Créditos: Arlette-Xz"_0xABB4.TextColor3 = _0xE4A0.Accent
_0xABB4.TextSize = 11
_0xABB4.TextXAlignment = Enum.TextXAlignment.Left
_0xABB4.Parent = _0x54A5
task.spawn(function()
while _0xEB7A.Parent do
local _0x617A = 0
pcall(function() _0x617A = math.floor(_0x6264:GetNetworkPing() * 1000) end)
_0xEB7A.Text ="Jugadores: ".. #_0xF802:GetPlayers() .." · Ping: ".. (_0x617A > 0 and (_0x617A .." ms") or"—")
task.wait(1)
end
end)
_0x329B(_0xEDBB,"Utilidades Rápidas")
local _0xF533 = true
_0x89A8(_0xEDBB,"AntiAFK","Anti-AFK (Activado)","Evita expulsión por inactividad automáticamente", true, function(_0x473D)
_0xF533 = _0x473D
end)
_0x6264.Idled:Connect(function()
if _0xF533 then
pcall(function()
_0x0C08:CaptureController()
_0x0C08:ClickButton2(Vector2.new())
end)
end
end)
_0x89A8(_0xEDBB,"FastReloadFire","Sacar y Recargar Ultra Rápido","Elimina tiempos de equipado, recarga y cooldown de armas", false, function(_0x473D)
_0xBEFE = _0x473D
end)
_0x89A8(_0xEDBB,"SoundEffects","Sonidos de Opciones","Reproduce sonido al activar o desactivar opciones", true, function(_0x473D)
_0x0622 = _0x473D
_0xE037(_0x473D, true)
end)
_0x00AD(_0xEDBB,"CameraFOV","Campo de Visión (FOV Cámara)", 70, 120, 70, function(v)
local _0x64C5 = workspace.CurrentCamera
if _0x64C5 then
_0x64C5.FieldOfView = v
end
end)
_0x329B(_0xEDBB,"Servidor")
local _0x338A = Instance.new("Frame")
_0x338A.Size = UDim2.new(1, 0, 0, 36)
_0x338A.BackgroundTransparency = 1
_0x338A.LayoutOrder = _0x53D2(_0xEDBB)
_0x338A.Parent = _0xEDBB
local _0xD956 = Instance.new("UIGridLayout")
_0xD956.CellSize = UDim2.new(0.5, -3, 0, 34)
_0xD956.CellPadding = UDim2.new(0, 6, 0, 6)
_0xD956.SortOrder = Enum.SortOrder.LayoutOrder
_0xD956.Parent = _0x338A
local function _0xE457(label, bgColor, order, onClick)
local _0x7F8B = Instance.new("TextButton")
_0x7F8B.BackgroundColor3 = bgColor
_0x7F8B.BackgroundTransparency = 0.1
_0x7F8B.BorderSizePixel = 0
_0x7F8B.Font = _0x63BE
_0x7F8B.Text = label
_0x7F8B.TextColor3 = _0xE4A0.TextBold
_0x7F8B.TextSize = 11
_0x7F8B.AutoButtonColor = false
_0x7F8B.LayoutOrder = order
_0x7F8B.Parent = _0x338A
Instance.new("UICorner", _0x7F8B).CornerRadius = UDim.new(0, 9)
_0x7F8B.MouseButton1Click:Connect(function()
_0xE037(true)
onClick(_0x7F8B)
end)
return _0x7F8B
end
_0xE457("Reingresar (Rejoin)", _0xE4A0.Card, 1, function(_0x7F8B)
_0x7F8B.Text ="Reingresando..."pcall(function()
_0xC1AC:TeleportToPlaceInstance(game.PlaceId, game.JobId, _0x6264)
end)
end)
_0xE457("Cambiar Servidor", _0xE4A0.Accent, 2, function(_0x7F8B)
_0x7F8B.Text ="Buscando..."task.spawn(function()
pcall(function()
local _0xAB86 ="https://games.roblox.com/v1/games/".. tostring(game.PlaceId) .."/servers/Public?sortOrder=Asc&limit=100"local _0xD98C = game:HttpGet(_0xAB86)
local _0x101C = _0x5774:JSONDecode(_0xD98C)
if _0x101C and _0x101C.data then
for _, srv in ipairs(_0x101C.data) do
if srv.id ~= game.JobId and srv.playing < srv.maxPlayers then
_0xC1AC:TeleportToPlaceInstance(game.PlaceId, srv.id, _0x6264)
return
end
end
end
end)
if _0x7F8B.Parent then _0x7F8B.Text ="Cambiar Servidor"end
end)
end)
_0x329B(_0x0FEB,"Auto Shoot")
_0x89A8(_0x0FEB,"AutoShootNormal","Auto Shoot Normal","Saca, apunta y dispara al instante al ver un rival", false, function(v)
_0xFC0E = v
_0xCDE5()
end)
_0x89A8(_0x0FEB,"AutoShootAgresivo","Auto Shoot Agresivo","Saca el arma sin espera y dispara a cualquier parte visible", false, function(v)
_0x8420 = v
_0xCDE5()
end)
local _0x20C9 = {["CABEZA"] ="Cabeza", ["TORSO"] ="Torso", ["CUERPO"] ="Cuerpo"}
_0x6E10(_0x0FEB,"TargetPart","Parte Objetivo", {"CABEZA","TORSO","CUERPO"}, 1, function(v)
_0xFD50 = _0x20C9[v] or"Cabeza"_0xCDA9 = _0xFD50
end)
_0x329B(_0x0FEB,"Armas Rápidas")
_0x89A8(_0x0FEB,"FastWeaponSwitch","Cambio de Arma Rápido","Alterna armas al instante (Tecla Q)", false, function(v)
_0xAFBB = v
end)
task.spawn(function()
while task.wait(0.08) do
if not _0xAFBB and not _0xBEFE and not _0xFC0E and not _0x8420 then continue end
local _0x85C6 = _0x6264.Character
if _0x85C6 then
for _, tool in ipairs(_0x85C6:GetChildren()) do
if tool:IsA("Tool") then
_0x9CA5(tool)
end
end
end
local _0x2175 = _0x6264:FindFirstChildOfClass("Backpack")
if _0x2175 then
for _, tool in ipairs(_0x2175:GetChildren()) do
if tool:IsA("Tool") then
_0x9CA5(tool)
end
end
end
end
end)
_0x477F.InputBegan:Connect(function(input, gp)
if gp or not _0xAFBB then return end
if input.KeyCode == Enum.KeyCode.Q then
local _0x85C6 = _0x6264.Character
local _0x7A03 = _0x85C6 and _0x85C6:FindFirstChildOfClass("Humanoid")
local _0x2175 = _0x6264:FindFirstChildOfClass("Backpack")
if _0x85C6 and _0x7A03 and _0x2175 then
local _0x6260 = _0x85C6:FindFirstChildOfClass("Tool")
for _, tool in ipairs(_0x2175:GetChildren()) do
if tool:IsA("Tool") and tool ~= _0x6260 then
_0x9CA5(tool)
pcall(function() _0x7A03:EquipTool(tool) end)
break
end
end
end
end
end)
local _0x379F = false
local function _0x62D1()
if _0x379F or not _0xD32A then return end
_0x379F = true
task.spawn(function()
local _0x1BBD = RaycastParams.new()
_0x1BBD.FilterType = Enum.RaycastFilterType.Exclude
while _0xD32A do
task.wait(0.06)
if not _0xD32A or not _0x7569() then continue end
local _0x85C6 = _0x6264.Character
local _0x7A03 = _0x85C6 and _0x85C6:FindFirstChildOfClass("Humanoid")
if not _0x85C6 or not _0x7A03 or _0x7A03.Health <= 0 then continue end
local _0xAACE = _0x85C6:FindFirstChild("HumanoidRootPart")
local _0x83C5 = _0x85C6:FindFirstChild("Head")
if not _0xAACE then continue end
local _0x02A6 = _0x83C5 and _0x83C5.Position or _0xAACE.Position
local _0x526B = false
for _, p in ipairs(_0xF802:GetPlayers()) do
if p ~= _0x6264 and _0x81EC(p) then
local _0x9B4F = p.Character
if _0x9B4F then
local _0xCDDC = _0x9B4F:FindFirstChild("Head") or _0x9B4F:FindFirstChild("UpperTorso")
or _0x9B4F:FindFirstChild("Torso") or _0x9B4F:FindFirstChild("HumanoidRootPart")
if _0xCDDC and _0xCDDC:IsA("BasePart") then
_0x1BBD.FilterDescendantsInstances = {_0x85C6, _0x9B4F}
local _0xA81E = workspace:Raycast(_0x02A6, _0xCDDC.Position - _0x02A6, _0x1BBD)
if not _0xA81E and _0x7569() then
_0x526B = true
break
end
end
end
end
end
if not _0x526B then continue end
local _0xB143 = _0x2B12()
if not _0xB143 then continue end
_0x9CA5(_0xB143)
if _0xB143.Parent ~= _0x85C6 then pcall(function() _0x7A03:EquipTool(_0xB143) end) end
task.wait(0.24)
if not _0xD32A then break end
_0x85C6 = _0x6264.Character
_0x7A03 = _0x85C6 and _0x85C6:FindFirstChildOfClass("Humanoid")
if _0x85C6 and _0x7A03 then pcall(function() _0x7A03:UnequipTools() end) end
task.wait(1.2)
end
_0x379F = false
end)
end
_0x89A8(_0x0FEB,"EquipGunAuto","Equipar Arma Automática","Saca el arma solo cuando hay un rival visible", false, function(v)
_0xD32A = v
_0xCDE5()
if v then _0x62D1() end
end)
_0x329B(_0x0FEB,"Silent Aim y FOV")
_0x89A8(_0x0FEB,"SilentAim","Silent Aim","Redirige tus disparos al enemigo visible más cercano", false, function(v)
_0xB7A7 = v
_0xCDE5()
end)
_0x89A8(_0x0FEB,"SilentAimFOV","Silent Aim (Con FOV)","Apunta dentro del radio del círculo FOV", false, function(v)
_0xB243 = v
_0xCDE5()
end)
_0x89A8(_0x0FEB,"ShowFOV","Mostrar FOV","Dibuja el círculo FOV en el centro de pantalla", false, function(v)
_0x5E4D = v
end)
_0x00AD(_0x0FEB,"FOVRadius","Tamaño del FOV", 10, 200, 120, function(v)
_0x25E1 = v
end)
local _0xB691 = _0x5427[1].Color
local _0x21C4 ="Abajo"local _0x9BFF = Instance.new("Folder")
_0x9BFF.Name ="MelodyDuelsESP"_0x9BFF.Parent = _0x56B3
local _0x7AB5 = {
Brightness = _0x317E.Brightness,
ClockTime = _0x317E.ClockTime,
FogEnd = _0x317E.FogEnd,
Ambient = _0x317E.Ambient,
GlobalShadows = _0x317E.GlobalShadows
}
local _0xEF22 = {}
_0x329B(_0x0F5B,"Rendimiento y Pantalla")
_0x89A8(_0x0F5B,"ShowFPSCounter","Contador de FPS","Muestra FPS arriba a la derecha (arrastrable)", true, function(v)
_0xD720.Visible = v
end)
_0x89A8(_0x0F5B,"Fullbright","Fullbright (Sin Oscuridad)","Ilumina todo el mapa y elimina la niebla", false, function(v)
if v then
_0x317E.Brightness = 2
_0x317E.ClockTime = 14
_0x317E.FogEnd = 100000
_0x317E.Ambient = Color3.fromRGB(180, 180, 180)
else
_0x317E.Brightness = _0x7AB5.Brightness
_0x317E.ClockTime = _0x7AB5.ClockTime
_0x317E.FogEnd = _0x7AB5.FogEnd
_0x317E.Ambient = _0x7AB5.Ambient
end
end)
_0x89A8(_0x0F5B,"LowGraphics","Quitar Texturas y Partículas","Desactiva texturas, partículas y sombras (restaura al apagar)", false, function(v)
if v then
pcall(function()
_0x317E.GlobalShadows = false
_0x317E.FogEnd = 9e9
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
for _, obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
if _0xEF22[obj] == nil then
_0xEF22[obj] = { Type ="Emitter", Enabled = obj.Enabled }
end
obj.Enabled = false
elseif obj:IsA("Decal") or obj:IsA("Texture") then
if _0xEF22[obj] == nil then
_0xEF22[obj] = { Type ="Decal", Transparency = obj.Transparency }
end
obj.Transparency = 1
elseif obj:IsA("BasePart") then
if _0xEF22[obj] == nil then
_0xEF22[obj] = {
Type ="Part",
Material = obj.Material,
CastShadow = obj.CastShadow
}
end
obj.Material = Enum.Material.SmoothPlastic
obj.CastShadow = false
end
end
else
pcall(function()
_0x317E.GlobalShadows = _0x7AB5.GlobalShadows
_0x317E.FogEnd = _0x7AB5.FogEnd
settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
end)
for obj, info in pairs(_0xEF22) do
if obj and obj.Parent then
pcall(function()
if info.Type =="Emitter"then
obj.Enabled = info.Enabled
elseif info.Type =="Decal"then
obj.Transparency = info.Transparency
elseif info.Type =="Part"then
obj.Material = info.Material
obj.CastShadow = info.CastShadow
end
end)
end
end
table.clear(_0xEF22)
end
end)
_0x329B(_0x0F5B,"ESP de Enemigos")
_0x89A8(_0x0F5B,"ESPHighlight","ESP Highlight","Ilumina el cuerpo del enemigo tras paredes", false, function(v)
_0x8B3A = v
_0xCDE5()
end)
_0x89A8(_0x0F5B,"ESPBox2D","ESP Cuadrado 2D","Dibuja un recuadro 2D sobre cada rival", false, function(v)
_0xF3BA = v
_0xCDE5()
end)
_0x89A8(_0x0F5B,"ESPLines","ESP Líneas","Traza líneas desde tu pantalla hacia los enemigos", false, function(v)
_0xCEB5 = v
_0xCDE5()
end)
_0x89A8(_0x0F5B,"ESPNames","ESP Nombres y Distancia","Muestra nombre y metros de distancia", false, function(v)
_0x5136 = v
_0xCDE5()
end)
_0x6E10(_0x0F5B,"ESPLineOrigin","Origen de Líneas", {"Abajo","Centro","Arriba"}, 1, function(v)
_0x21C4 = v
end)
_0x7181(_0x0F5B,"ESPColorIdx","Color del ESP", 1, function(selectedColor)
_0xB691 = selectedColor
end)
local _0x78FA = {}
local function _0x8EA9()
for p, _0xF196 in pairs(_0x78FA) do
if _0xF196 then _0xF196:Destroy() end
_0x78FA[p] = nil
end
end
task.spawn(function()
while task.wait(0.2) do
if _0x8B3A and _0x7569() then
for _, p in ipairs(_0xF802:GetPlayers()) do
if p ~= _0x6264 and _0x21E4(p) then
local _0x85C6 = p.Character
if _0x85C6 and _0x85C6:FindFirstChild("Head") then
local _0xF196 = _0x78FA[p]
if not _0xF196 or _0xF196.Adornee ~= _0x85C6 or _0xF196.Parent ~= _0x9BFF then
if _0xF196 then _0xF196:Destroy() end
_0xF196 = Instance.new("Highlight")
_0xF196.Name ="MelodyESP_".. p.Name
_0xF196.FillTransparency = 0.55
_0xF196.OutlineTransparency = 0.2
_0xF196.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0xF196.Adornee = _0x85C6
_0xF196.Parent = _0x9BFF
_0x78FA[p] = _0xF196
end
_0xF196.Enabled = true
_0xF196.FillColor = _0xB691
_0xF196.OutlineColor = _0xB691
elseif _0x78FA[p] then
_0x78FA[p]:Destroy()
_0x78FA[p] = nil
end
elseif _0x78FA[p] then
_0x78FA[p]:Destroy()
_0x78FA[p] = nil
end
end
else
_0x8EA9()
end
end
end)
local _0x82EC = {}
local function _0xFA6E(p)
local _0xC2AD = _0x82EC[p]
if _0xC2AD then
pcall(function() _0xC2AD.Box:Remove() end)
pcall(function() _0xC2AD.Line:Remove() end)
pcall(function() _0xC2AD.Label:Remove() end)
_0x82EC[p] = nil
end
end
_0xF802.PlayerRemoving:Connect(function(p)
if _0x78FA[p] then
_0x78FA[p]:Destroy()
_0x78FA[p] = nil
end
_0xFA6E(p)
end)
_0xCDB7.RenderStepped:Connect(function()
if not Drawing then return end
local _0x0057 = _0xF3BA or _0xCEB5 or _0x5136
local _0x0766 = _0x0057 and _0x7569()
local _0x64C5 = workspace.CurrentCamera
if not _0x64C5 then return end
local _0x3F22 = _0x64C5.ViewportSize
for _, p in ipairs(_0xF802:GetPlayers()) do
if p ~= _0x6264 then
local _0x5DA7 = _0x0766 and _0x21E4(p) and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Head")
if _0x5DA7 then
local _0xC2AD = _0x82EC[p]
if not _0xC2AD then
local _0x925D = Drawing.new("Square")
_0x925D.Thickness = 1.5
_0x925D.Filled = false
_0x925D.Visible = false
local _0x4199 = Drawing.new("Line")
_0x4199.Thickness = 1.5
_0x4199.Visible = false
local _0xC274 = Drawing.new("Text")
_0xC274.Size = 13
_0xC274.Center = true
_0xC274.Outline = true
_0xC274.Visible = false
_0xC2AD = { Box = _0x925D, Line = _0x4199, _0x608E = _0xC274 }
_0x82EC[p] = _0xC2AD
end
local _0xAACE = p.Character.HumanoidRootPart
local _0x83C5 = p.Character.Head
local _0xA325, _0xD38D = _0x64C5:WorldToViewportPoint(_0xAACE.Position)
if _0xD38D then
local _0x6D4B = _0x64C5:WorldToViewportPoint(_0x83C5.Position + Vector3.new(0, 0.6, 0))
local _0x4097 = _0x64C5:WorldToViewportPoint(_0xAACE.Position - Vector3.new(0, 3.0, 0))
local _0x34A9 = math.abs(_0x4097.Y - _0x6D4B.Y)
local _0x8C3E = _0x34A9 * 0.58
if _0xF3BA then
_0xC2AD.Box.Size = Vector2.new(_0x8C3E, _0x34A9)
_0xC2AD.Box.Position = Vector2.new(_0xA325.X - _0x8C3E / 2, _0x6D4B.Y)
_0xC2AD.Box.Color = _0xB691
_0xC2AD.Box.Visible = true
else
_0xC2AD.Box.Visible = false
end
if _0xCEB5 then
local _0xBD2B = _0x3F22.Y
if _0x21C4 =="Centro"then _0xBD2B = _0x3F22.Y / 2
elseif _0x21C4 =="Arriba"then _0xBD2B = 0 end
_0xC2AD.Line.From = Vector2.new(_0x3F22.X / 2, _0xBD2B)
_0xC2AD.Line.To = Vector2.new(_0xA325.X, _0x4097.Y)
_0xC2AD.Line.Color = _0xB691
_0xC2AD.Line.Visible = true
else
_0xC2AD.Line.Visible = false
end
if _0x5136 then
local _0x5123 = math.floor((_0xAACE.Position - _0x64C5.CFrame.Position).Magnitude)
_0xC2AD.Label.Text = p.DisplayName .." [".. _0x5123 .."m]"_0xC2AD.Label.Position = Vector2.new(_0xA325.X, _0x6D4B.Y - 16)
_0xC2AD.Label.Color = _0xB691
_0xC2AD.Label.Visible = true
else
_0xC2AD.Label.Visible = false
end
else
_0xC2AD.Box.Visible = false
_0xC2AD.Line.Visible = false
_0xC2AD.Label.Visible = false
end
else
_0xFA6E(p)
end
end
end
end)
_0x329B(_0x33F5,"Velocidad (1 - 100)")
local _0x6526 = false
local _0xDD68 = 25
local _0xECB3 = nil
_0x89A8(_0x33F5,"CFrameSpeed","Activar Velocidad","Aumenta la rapidez al caminar o correr", false, function(s)
_0x6526 = s
if s then
if _0xECB3 then _0xECB3:Disconnect() end
_0xECB3 = _0xCDB7.RenderStepped:Connect(function(dt)
if not _0x6526 then return end
local _0x85C6 = _0x6264.Character
local _0xAACE = _0x85C6 and _0x85C6:FindFirstChild("HumanoidRootPart")
local _0x7A03 = _0x85C6 and _0x85C6:FindFirstChildOfClass("Humanoid")
if _0xAACE and _0x7A03 and _0x7A03.Health > 0 and _0x7A03.MoveDirection.Magnitude > 0 then
_0xAACE.CFrame = _0xAACE.CFrame + (_0x7A03.MoveDirection * (_0xDD68 * 0.55) * dt)
end
end)
else
if _0xECB3 then
_0xECB3:Disconnect()
_0xECB3 = nil
end
end
end)
_0x00AD(_0x33F5,"SpeedValue","Velocidad", 1, 100, 25, function(v)
_0xDD68 = v
end)
_0x329B(_0x33F5,"Utilidades de Movimiento")
local _0x55BD = false
_0x89A8(_0x33F5,"InfiniteJump","Salto Infinito","Permite saltar múltiples veces en el aire", false, function(s)
_0x55BD = s
end)
_0x477F.JumpRequest:Connect(function()
if not _0x55BD then return end
local _0x85C6 = _0x6264.Character
local _0x7A03 = _0x85C6 and _0x85C6:FindFirstChildOfClass("Humanoid")
if _0x7A03 and _0x7A03.Health > 0 then
_0x7A03:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
local _0x758B = false
local _0x4F71 = nil
_0x89A8(_0x33F5,"Noclip","Atravesar Paredes (Noclip)","Desactiva colisiones de tu personaje", false, function(s)
_0x758B = s
if s then
if _0x4F71 then _0x4F71:Disconnect() end
_0x4F71 = _0xCDB7.Stepped:Connect(function()
if not _0x758B then return end
local _0x85C6 = _0x6264.Character
if _0x85C6 then
for _, _0x27FC in ipairs(_0x85C6:GetDescendants()) do
if _0x27FC:IsA("BasePart") and _0x27FC.CanCollide then
_0x27FC.CanCollide = false
end
end
end
end)
else
if _0x4F71 then
_0x4F71:Disconnect()
_0x4F71 = nil
end
end
end)
local _0xBB05 = false
local _0x8337 = false
local _0xBA86 = {}
local function _0x703A()
if _0x8337 then return end
_0x8337 = true
task.spawn(function()
while _0xBB05 do
task.wait(0.05)
local _0x85C6 = _0x6264.Character
if _0x85C6 and _0x85C6:FindFirstChild("HumanoidRootPart") and _0x85C6:FindFirstChild("Humanoid") then
local _0x7A03 = _0x85C6.Humanoid
if _0x7A03.MoveDirection.Magnitude > 0 or _0x85C6.HumanoidRootPart.AssemblyLinearVelocity.Y ~= 0 then
local _0x1BA9 = Instance.new("Part")
_0x1BA9.Size = Vector3.new(6, 0.6, 6)
_0x1BA9.Anchored = true
_0x1BA9.CanCollide = true
_0x1BA9.Color = _0xE4A0.Accent
_0x1BA9.Material = Enum.Material.Neon
_0x1BA9.CFrame = _0x85C6.HumanoidRootPart.CFrame * CFrame.new(0, -3.3, 0)
_0x1BA9.Parent = workspace
table.insert(_0xBA86, _0x1BA9)
if #_0xBA86 > 3 then
local _0xF12E = table.remove(_0xBA86, 1)
if _0xF12E then _0xF12E:Destroy() end
end
end
end
end
end)
end
local function _0xB8DE()
_0xBB05 = false
_0x8337 = false
for _, plat in ipairs(_0xBA86) do
if plat then plat:Destroy() end
end
_0xBA86 = {}
end
_0x89A8(_0x33F5,"AirPlatform","Plataforma Aérea","Crea plataformas sólidas bajo tus pies", false, function(v)
_0xBB05 = v
if v then _0x703A() else _0xB8DE() end
end)
local _0x3E5A = {}
local function _0xEF56(_0x718B)
local _0x85C6 = _0x6264.Character
if not _0x85C6 then return end
local _0x7A03 = _0x85C6:FindFirstChildOfClass("Humanoid")
local _0x84D0 = _0x85C6:FindFirstChild("Animate")
if not _0x84D0 or not _0x7A03 then return end
local _0x7B93 = _0x7A03:FindFirstChildOfClass("Animator")
if _0x7B93 then
for _, track in ipairs(_0x7B93:GetPlayingAnimationTracks()) do
track:Stop(0)
end
end
local function _0xD4C3(parentName, childName, newId)
local _0xC316 = _0x84D0:FindFirstChild(parentName)
if _0xC316 then
local _0xD3FD = _0xC316:FindFirstChild(childName)
if _0xD3FD and _0xD3FD:IsA("Animation") then
_0xD3FD.AnimationId = newId or"rbxassetid://0"end
end
end
_0xD4C3("idle","Animation1", _0x718B.idle1)
_0xD4C3("idle","Animation2", _0x718B.idle2)
_0xD4C3("walk","WalkAnim", _0x718B.walk)
_0xD4C3("run","RunAnim", _0x718B.run)
_0xD4C3("jump","JumpAnim", _0x718B.jump)
_0xD4C3("fall","FallAnim", _0x718B.fall)
_0x84D0.Enabled = false
task.wait(0.03)
_0x84D0.Enabled = true
if _0x7A03.Health > 0 then
_0x7A03:ChangeState(Enum.HumanoidStateType.Landed)
end
end
local _0x134D = {
{"Astronaut", 891621366, 891633237, 891667138, 891636393, 891627522, 891617961},
{"Bubbly", 910004836, 910009958, 910034870, 910025107, 910016857, 910001910},
{"Cartoony", 742637544, 742638445, 742640026, 742638842, 742637942, 742637151},
{"Elder", 845397899, 845400520, 845403856, 845386501, 845398858, 845396048},
{"Knight", 657595757, 657568135, 657552124, 657564596, 658409194, 657600338},
{"Levitation", 616006778, 616008087, 616013216, 616010382, 616008936, 616005863},
{"Mage", 707742142, 707855907, 707897309, 707861613, 707853694, 707829716},
{"Ninja", 656117400, 656118341, 656121766, 656118852, 656117878, 656115606},
{"Pirate", 750781874, 750782770, 750785693, 750783738, 750782230, 750780242},
{"Robot", 616088211, 616089559, 616095330, 616091570, 616090535, 616087089},
{"Stylish", 616136790, 616138447, 616146177, 616140816, 616139451, 616134815},
{"SuperHero", 616111295, 616113536, 616122287, 616117076, 616115533, 616108001},
{"Toy", 782841498, 782845736, 782843345, 782842708, 782847020, 782846423},
{"Vampire", 1083445855, 1083450166, 1083473930, 1083462077, 1083455352, 1083443587},
{"Werewolf", 1083195517, 1083214717, 1083178339, 1083216690, 1083218792, 1083189019},
{"Zombie", 616158929, 616160636, 616168032, 616163682, 616161997, 616157476},
{"Patrol", 1149612882, 1150842221, 1151231493, 1150967949, 1148811837, 1148863382},
{"Confident", 1069977950, 1069987858, 1070017263, 1070001516, 1069984524, 1069973677},
{"Popstar", 1212900985, 1150842221, 1212980338, 1212980348, 1212954642, 1212900995},
{"Cowboy", 1014390418, 1014398616, 1014421541, 1014401683, 1014394726, 1014384571},
{"Ghost", 616006778, 616008087, 616013216, 616010382, 616008936, 616005863},
{"Sneaky", 1132473842, 1132477671, 1132510133, 1132494274, 1132489853, 1132469004},
{"Princess", 941003647, 941013098, 941028902, 941015281, 941008832, 941000007},
{"None", 0, 0, 0, 0, 0, 0},
{"Anthro (Default)", 2510196951, 2510197257, 2510202577, 2510198475, 2510197830, 2510195892},
}
local function _0x7884(id) return"http://www.roblox.com/asset/?id=".. id end
_0x329B(_0x70CB,"Paquetes de Animación")
local _0x09A6 = Instance.new("Frame")
_0x09A6.Size = UDim2.new(1, 0, 0, 0)
_0x09A6.AutomaticSize = Enum.AutomaticSize.Y
_0x09A6.BackgroundTransparency = 1
_0x09A6.Visible = false
_0x09A6.LayoutOrder = _0x53D2(_0x70CB)
local _0xBCF7 = Instance.new("UIGridLayout")
_0xBCF7.CellSize = UDim2.new(0.5, -3, 0, 30)
_0xBCF7.CellPadding = UDim2.new(0, 6, 0, 5)
_0xBCF7.SortOrder = Enum.SortOrder.LayoutOrder
_0xBCF7.Parent = _0x09A6
_0x89A8(_0x70CB,"EnableAnims","Activar Animaciones","Despliega la lista de paquetes personalizados", false, function(on)
_0x3E5A = {}
_0x09A6.Visible = on
if not on then
local _0x85C6 = _0x6264.Character
local _0x899B = _0x85C6 and _0x85C6:FindFirstChild("Animate")
if _0x899B then
_0x899B.Enabled = false
task.wait(0.05)
_0x899B.Enabled = true
end
end
end)
_0x09A6.Parent = _0x70CB
for i, a in ipairs(_0x134D) do
local _0x718B = {
idle1 = _0x7884(a[2]), idle2 = _0x7884(a[3]), walk = _0x7884(a[4]),
run = _0x7884(a[5]), jump = _0x7884(a[6]), fall = _0x7884(a[7]),
}
local _0x7F8B = Instance.new("TextButton")
_0x7F8B.BackgroundColor3 = _0xE4A0.Card
_0x7F8B.BackgroundTransparency = 0.1
_0x7F8B.BorderSizePixel = 0
_0x7F8B.Font = _0xCE01
_0x7F8B.Text = a[1]
_0x7F8B.TextColor3 = _0xE4A0.TextNormal
_0x7F8B.TextSize = 11
_0x7F8B.AutoButtonColor = false
_0x7F8B.LayoutOrder = i
_0x7F8B.Parent = _0x09A6
Instance.new("UICorner", _0x7F8B).CornerRadius = UDim.new(0, 8)
_0x7F8B.MouseButton1Click:Connect(function()
for _, child in ipairs(_0x09A6:GetChildren()) do
if child:IsA("TextButton") then
child.BackgroundColor3 = _0xE4A0.Card
child.TextColor3 = _0xE4A0.TextNormal
child.Font = _0xCE01
end
end
_0x7F8B.BackgroundColor3 = _0xE4A0.Accent
_0x7F8B.TextColor3 = _0xE4A0.TextBold
_0x7F8B.Font = _0x63BE
_0x3E5A = _0x718B
_0xEF56(_0x718B)
_0xE037(true)
end)
end
_0x329B(_0xCD21,"Auto Farm")
_0x89A8(_0xCD21,"AutoEventFarm","Auto Farm Evento","Recolecta automáticamente objetos de evento", false, function(v)
_0x3439().RoxHubAutoEventFarm = v
end)
_0x329B(_0xCD21,"Auto Kill Pistola (2s Seguro tras Kill)")
_0x89A8(_0xCD21,"AutoKillGun","Auto Kill Pistola","Disparo instantáneo y 2s en zona segura tras matar", false, function(on)
if on then
if _0xCF3A["AutoKillKnife"] then _0xCF3A["AutoKillKnife"](false, false) end
_0x6DC9()
else
_0x10A9()
_0xCDE5()
end
end)
_0x00AD(_0xCD21,"AutoKillGunSpeed","Velocidad Auto Kill (1-100)", 1, 100, 65, function(v)
_0x4392 = v
_0x7804 = v
end)
_0x00AD(_0xCD21,"AutoKillGunDist","Distancia Atrás del Rival", 3, 12, 6, function(v)
_0xCF97 = v
end)
_0x329B(_0xCD21,"Auto Kill Cuchillo (2s Seguro tras Kill)")
_0x89A8(_0xCD21,"AutoKillKnife","Auto Kill Cuchillo","Espera 2s en zona segura tras matar antes del siguiente", false, function(on)
if on then
if _0xCF3A["AutoKillGun"] then _0xCF3A["AutoKillGun"](false, false) end
_0x3A29()
else
_0x9B09()
_0xCDE5()
end
end)
_0x6264.CharacterAdded:Connect(function(_0x85C6)
local _0x899B = _0x85C6:WaitForChild("Animate", 5)
if _0x899B and _0x3E5A and _0x3E5A.idle1 then
task.wait(0.2)
_0xEF56(_0x3E5A)
end
end)
local _0xB0E1
if hookmetamethod and getnamecallmethod and checkcaller then
_0xB0E1 = hookmetamethod(game,"__namecall", function(self, ...)
local _0xC79D = getnamecallmethod()
if not checkcaller() and _0x3439().RoxHubTargetPart then
if _0xC79D =="Raycast"and self == workspace then
local _0x37FF = _0x3439().RoxHubTargetPart
if _0x37FF and _0x37FF.Parent then
local _0xB11A, _0xCB73, _0x78A7 = ...
if typeof(_0xCB73) =="Vector3"and _0xCB73.Magnitude > 5 then
local _0xEE21 = workspace.CurrentCamera.CFrame.Position
if (_0xB11A - _0xEE21).Magnitude >= 0.5 then
local _0x1897 = (_0x37FF.Position - _0xB11A).Unit * 5000
return _0xB0E1(self, _0xB11A, _0x1897, _0x78A7)
end
end
else
_0x3439().RoxHubTargetPart = nil
end
end
end
return _0xB0E1(self, ...)
end)
end
local _0x282D = RaycastParams.new()
_0x282D.FilterType = Enum.RaycastFilterType.Exclude
local _0x4F6F = 0
local _0x2FE5 = false
_0xCDB7.Heartbeat:Connect(function()
if not _0xFC0E and not _0x8420 then
_0x2FE5 = false
return
end
if _0xE1B4() or not _0x7569() then
_0x2FE5 = false
if not _0xBAF9 and not _0xB7A7 and not _0xB243 then
_0x3439().RoxHubTargetPart = nil
end
return
end
local _0x85C6 = _0x6264.Character
local _0x6083 = _0x85C6 and _0x85C6:FindFirstChild("HumanoidRootPart")
local _0xEFA7 = _0x85C6 and _0x85C6:FindFirstChildOfClass("Humanoid")
if not _0x6083 or not _0xEFA7 or _0xEFA7.Health <= 0 then
_0x2FE5 = false
if not _0xBAF9 then _0x3439().RoxHubTargetPart = nil end
return
end
local _0xB143 = _0x2B12()
if not _0xB143 then
_0x2FE5 = false
if not _0xBAF9 then _0x3439().RoxHubTargetPart = nil end
return
end
_0x9CA5(_0xB143)
local _0x7750, _0x0804 = nil, math.huge
local _0xB9C0 = _0x6083.Position
local _0xB8A3 = _0x85C6:FindFirstChild("Head") and _0x85C6.Head.Position or _0xB9C0
for _, p in ipairs(_0xF802:GetPlayers()) do
if p ~= _0x6264 and _0x81EC(p) then
local _0xE38F = p.Character
if _0xE38F then
local _0xAAF2 = _0xE38F:FindFirstChildOfClass("Humanoid")
if _0xAAF2 and _0xAAF2.Health > 0 then
_0x282D.FilterDescendantsInstances = { _0x85C6, _0xE38F }
local function _0xC623(_0x27FC)
if not _0x27FC or not _0x27FC:IsA("BasePart") then return end
local _0xC2AD = (_0x27FC.Position - _0xB9C0).Magnitude
if _0xC2AD < _0x0804 then
local _0xDEC7 = (_0x27FC.Position - _0xB8A3)
if not workspace:Raycast(_0xB8A3, _0xDEC7, _0x282D) then
_0x0804 = _0xC2AD
_0x7750 = _0x27FC
end
end
end
if _0x8420 then
_0xC623(_0xE38F:FindFirstChild("Head"))
for _, _0x27FC in ipairs(_0xE38F:GetChildren()) do
if _0x27FC:IsA("BasePart") and _0x27FC.Name ~="HumanoidRootPart"then _0xC623(_0x27FC) end
end
else
if _0xFD50 =="Cabeza"then
_0xC623(_0xE38F:FindFirstChild("Head"))
elseif _0xFD50 =="Torso"then
_0xC623(_0xE38F:FindFirstChild("UpperTorso"))
_0xC623(_0xE38F:FindFirstChild("Torso"))
_0xC623(_0xE38F:FindFirstChild("HumanoidRootPart"))
else
_0xC623(_0xE38F:FindFirstChild("Head"))
for _, _0x27FC in ipairs(_0xE38F:GetChildren()) do
if _0x27FC:IsA("BasePart") and _0x27FC.Name ~="HumanoidRootPart"then _0xC623(_0x27FC) end
end
end
end
end
end
end
end
if _0x7750 then
_0x3439().RoxHubTargetPart = _0x7750
local _0xAD01 = os.clock()
if not _0x2FE5 or (_0xAD01 - _0x4F6F) >= 0.04 then
_0x2FE5 = true
_0x4F6F = _0xAD01
_0xF180(_0x85C6, _0xEFA7, _0xB143)
end
else
_0x2FE5 = false
if not _0xBAF9 and not _0xB7A7 and not _0xB243 then
_0x3439().RoxHubTargetPart = nil
end
end
end)
local _0x0BB8 = RaycastParams.new()
_0x0BB8.FilterType = Enum.RaycastFilterType.Exclude
_0xCDB7.Heartbeat:Connect(function()
if not _0xB7A7 and not _0xB243 then return end
if _0xFC0E or _0x8420 or _0xBAF9 then return end
if _0xE1B4() then
_0x3439().RoxHubTargetPart = nil
return
end
local _0x85C6 = _0x6264.Character
if not _0x85C6 or not _0x85C6:FindFirstChild("HumanoidRootPart") then return end
local _0x7750, _0x6A31, _0xE7C4 = nil, math.huge, math.huge
local _0xB9C0 = _0x85C6.HumanoidRootPart.Position
local _0xB8A3 = _0x85C6:FindFirstChild("Head") and _0x85C6.Head.Position or _0xB9C0
for _, p in ipairs(_0xF802:GetPlayers()) do
if p ~= _0x6264 and _0x21E4(p) then
local _0xE38F = p.Character
if _0xE38F then
local _0xAAF2 = _0xE38F:FindFirstChildOfClass("Humanoid")
if _0xAAF2 and _0xAAF2.Health > 0 then
local _0x228A = {}
if _0xCDA9 =="Cabeza"then
local _0xF09D = _0xE38F:FindFirstChild("Head")
if _0xF09D then table.insert(_0x228A, _0xF09D) end
elseif _0xCDA9 =="Torso"then
for _, _0xD3DD in ipairs({"UpperTorso","Torso","HumanoidRootPart"}) do
local _0x7EEE = _0xE38F:FindFirstChild(_0xD3DD)
if _0x7EEE then table.insert(_0x228A, _0x7EEE) end
end
else
for _, _0x27FC in ipairs(_0xE38F:GetChildren()) do
if _0x27FC:IsA("BasePart") and _0x27FC.Name ~="HumanoidRootPart"then table.insert(_0x228A, _0x27FC) end
end
end
_0x0BB8.FilterDescendantsInstances = { _0x85C6, _0xE38F }
for _, _0x27FC in ipairs(_0x228A) do
local _0x6C00 = (_0x27FC.Position - _0xB9C0).Magnitude
local _0x038B, _0xD38D = workspace.CurrentCamera:WorldToViewportPoint(_0x27FC.Position)
local _0xFCA1 = (Vector2.new(_0x038B.X, _0x038B.Y) - Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)).Magnitude
local _0x5659 = false
if _0xB243 and _0xD38D and _0xFCA1 <= _0x25E1 and _0xFCA1 < _0x6A31 then
_0x5659 = true
elseif _0xB7A7 and _0x6C00 < _0xE7C4 then
_0x5659 = true
end
if _0x5659 then
if not workspace:Raycast(_0xB8A3, _0x27FC.Position - _0xB8A3, _0x0BB8) then
if _0xB243 then _0x6A31 = _0xFCA1 else _0xE7C4 = _0x6C00 end
_0x7750 = _0x27FC
end
end
end
end
end
end
end
_0x3439().RoxHubTargetPart = _0x7750
end)
local _0x92F4 = nil
pcall(function()
if Drawing then
_0x92F4 = Drawing.new("Circle")
_0x92F4.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
_0x92F4.Radius = _0x25E1
_0x92F4.Filled = false
_0x92F4.Color = _0xE4A0.Accent
_0x92F4.Visible = false
_0x92F4.Thickness = 1.5
end
end)
_0xCDB7.RenderStepped:Connect(function()
if _0x5E4D and _0x92F4 then
_0x92F4.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
_0x92F4.Radius = _0x25E1
_0x92F4.Visible = true
_0x92F4.Color = (_0xB243 and _0x3439().RoxHubTargetPart) and _0xE4A0.Success or _0xE4A0.Accent
elseif _0x92F4 then
_0x92F4.Visible = false
end
end)
_0x2AA6("Inicio")
_0x90FD.MouseButton1Click:Connect(function()
_0xCDE6.Visible = false
_0x9304.Visible = true
_0xE037(false)
end)
_0x9304.MouseButton1Click:Connect(function()
_0x9304.Visible = false
_0xCDE6.Visible = true
_0xE037(true)
end)
_0x8C29.MouseButton1Click:Connect(function()
_0xC2DC = not _0xC2DC
local _0x7FB9 = _0xC2DC and _0x68B7 or _0x1750
_0x45B6:Create(_0xCDE6, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
Size = _0x7FB9
}):Play()
_0xE037(_0xC2DC)
end)
_0xC9D7.MouseButton1Click:Connect(function()
_0xE037(false, true)
_0x10A9()
_0x9B09()
_0x8EA9()
for p in pairs(_0x82EC) do _0xFA6E(p) end
if _0x92F4 then pcall(function() _0x92F4:Remove() end) end
_0x56B3:Destroy()
end)
end
_0x6EE7()
