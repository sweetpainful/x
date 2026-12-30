-- Roblox client for the config panel. Served by the panel at /client.lua with the
-- URL and key filled in. Plain Lua 5.1 syntax so it parses in any executor.
--
-- Executor functions used (each one is checked; a missing one gates only its feature):
--   game:HttpGet, request/http_request, Drawing, mouse1click, mouse1press + mouse1release (Trigger Bot Release),
--   mousemoverel,
--   iskeypressed (mouse side buttons 4 / 5: Roblox does not report them through UserInputService).

local PANEL_URL = ""
local PANEL_KEY = ""
-- Standalone build (tools/build-standalone.js) replaces the next placeholder with the config as JSON. While it is
-- still the placeholder, the script runs in panel mode and polls the server instead.
local EMBEDDED_CONFIG = [==[{
  "main": {
    "checks": {
      "visible": false,
      "knocked": false,
      "selfKnocked": false,
      "crew": false,
      "urbanReload": {
        "clan": false,
        "spawnShield": false,
        "safeZone": false,
        "tutorial": false
      }
    },
    "featureChecks": {
      "visible": false,
      "knocked": false,
      "selfKnocked": false,
      "crew": false,
      "urbanReload": {
        "clan": false,
        "spawnShield": false,
        "safeZone": false,
        "tutorial": false
      }
    },
    "selection": {
      "targetKey": "C",
      "mode": "Automatic",
      "fov": {
        "enabled": false,
        "size": {
          "x": 40,
          "y": 40,
          "z": 40
        }
      }
    },
    "display": {
      "enabled": false,
      "title": "/meaningless",
      "primaryColor": "#d9d9d9",
      "position": {
        "x": 50,
        "y": 78
      }
    }
  },
  "combat": {
    "aimbot": {
      "enabled": false,
      "method": "Camera",
      "teamCheck": false,
      "easingStyle": "Linear",
      "easingDirection": "InOut",
      "smoothness": {
        "enabled": false,
        "x": 1,
        "y": 1
      },
      "checks": {
        "firstPerson": true,
        "thirdPerson": true,
        "shiftLocked": true
      },
      "prediction": {
        "enabled": false,
        "settings": {
          "x": 1,
          "y": 1
        }
      },
      "hitLocation": {
        "part": "Closest Part",
        "closestPoint": {
          "scale": 0.3
        }
      },
      "activation": {
        "enabled": false,
        "settings": {
          "type": "Hold",
          "key": "MouseButton2"
        }
      },
      "fov": {
        "enabled": false,
        "color": "#ffffff",
        "fillColor": "#000000",
        "fillOpacity": 0.5,
        "glow": false,
        "filled": false,
        "size": {
          "x": 150,
          "y": 150,
          "z": 150
        },
        "style": "Smooth"
      }
    },
    "triggerBot": {
      "enabled": false,
      "visibleCheck": false,
      "teamCheck": false,
      "hitboxMul": 1,
      "delayMs": 1,
      "releaseMs": 10,
      "clickCooldown": 0.12,
      "mode": "Direct",
      "prediction": {
        "enabled": false,
        "settings": {
          "x": 0,
          "y": 0
        }
      },
      "activation": {
        "enabled": false,
        "settings": {
          "type": "Hold",
          "key": "E"
        }
      },
      "fov": {
        "enabled": false,
        "color": "#ffffff",
        "fillColor": "#000000",
        "fillOpacity": 0.5,
        "glow": false,
        "filled": false,
        "size": {
          "x": 40,
          "y": 40,
          "z": 40
        },
        "style": "Smooth"
      }
    },
    "hitboxExpander": {
      "enabled": false,
      "targetOnly": true,
      "type": "Multiply",
      "size": {
        "x": 5,
        "y": 5,
        "z": 5
      },
      "activation": {
        "enabled": false,
        "settings": {
          "type": "Always",
          "key": "H"
        }
      }
    }
  },
  "character": {
    "movement": {
      "noClip": {
        "enabled": false,
        "activation": {
          "type": "Toggle",
          "key": "Z"
        }
      },
      "infJump": {
        "enabled": false
      },
      "clickTp": {
        "enabled": false,
        "activation": {
          "type": "Hold",
          "key": "LeftControl"
        }
      },
      "speed": {
        "enabled": false,
        "activation": {
          "type": "Toggle",
          "key": "V"
        },
        "method": "Velocity",
        "amount": 1
      },
      "flight": {
        "enabled": false,
        "activation": {
          "type": "Toggle",
          "key": "F"
        },
        "method": "Velocity",
        "amount": 1
      },
      "jump": {
        "enabled": false,
        "power": 50
      },
      "float": {
        "enabled": false,
        "height": 10
      }
    },
    "walkSpeed": {
      "enabled": false,
      "settings": {
        "normal": 2,
        "shooting": 2,
        "reloading": 2
      },
      "ramp": {
        "enabled": false,
        "value": 1
      },
      "activation": {
        "type": "Toggle",
        "key": "V"
      }
    },
    "jumpPower": {
      "enabled": false,
      "settings": {
        "normal": 1,
        "shooting": 1,
        "reloading": 1
      },
      "activation": {
        "type": "Always",
        "key": "Y"
      }
    },
    "wallJump": {
      "enabled": false,
      "settings": {
        "normal": 1.1,
        "shooting": 1.1,
        "reloading": 1.1
      },
      "activation": {
        "type": "Always",
        "key": "Y"
      }
    },
    "macro": {
      "enabled": false,
      "interval": 0.015,
      "activation": {
        "type": "Hold",
        "key": "Z"
      }
    },
    "avatarChanger": {
      "enabled": false,
      "player": "ROBLOX",
      "settings": {
        "skinny": false,
        "headless": false,
        "korblox": false
      }
    }
  },
  "weapon": {
    "spreadModifier": {
      "enabled": false,
      "settings": {
        "[Double-Barrel SG]": 78,
        "[TacticalShotgun]": 78,
        "[Shotgun]": 40
      }
    },
    "delayModifier": {
      "enabled": false,
      "settings": {
        "[Double-Barrel SG]": 0,
        "[TacticalShotgun]": 0,
        "[Revolver]": 0,
        "[Deagle]": 0,
        "[AUG]": 0
      }
    },
    "damageOverrider": {
      "enabled": false,
      "settings": {
        "[Double-Barrel SG]": "Min",
        "[Revolver]": "Min",
        "[TacticalShotgun]": "Min"
      }
    },
    "skinModifier": {
      "enabled": false,
      "settings": {
        "[Knife]": "Love Kukri",
        "[Deagle]": "Balloon",
        "[Rifle]": "Grumpy"
      },
      "unlockAll": false
    },
    "misc": {
      "rageMode": false,
      "wallBang": false,
      "future": {
        "enabled": false,
        "settings": {
          "value": 100,
          "max": 6
        }
      },
      "gameSpecific": {
        "dasHood": {
          "wallBang": false,
          "infiniteRange": false
        },
        "desHood": {
          "wallBang": false,
          "infiniteRange": false
        },
        "zeeHood": {
          "wallBang": false
        }
      }
    }
  },
  "visual": {
    "esp": {
      "enabled": false,
      "activation": {
        "enabled": false,
        "settings": {
          "type": "Toggle",
          "key": "B"
        }
      },
      "teamCheck": false,
      "visibleCheck": {
        "enabled": false,
        "visibleColor": "#a8c8ff",
        "hiddenColor": "#ff0000"
      },
      "teamBasedColor": false,
      "textGradient": false,
      "textBackground": false,
      "outline": false,
      "glow": false,
      "selfEsp": false,
      "sizingType": "Bounding",
      "renderDistance": 3000,
      "urbanReload": {
        "enabled": false,
        "players": {
          "enabled": false,
          "maxDistance": 1000,
          "box": false,
          "weapon": false,
          "state": false,
          "distance": false
        },
        "npcs": {
          "enabled": false,
          "maxDistance": 600,
          "box": false,
          "health": false
        }
      }
    },
    "box": {
      "enabled": false,
      "color": "#ffffff",
      "fillColor": "#000000",
      "fillOpacity": 0.5,
      "fill": false,
      "type": "2D"
    },
    "name": {
      "enabled": false,
      "color": "#ffffff",
      "type": "Name"
    },
    "indicators": {
      "distance": {
        "enabled": false,
        "color": "#ffffff"
      },
      "equippedItem": {
        "enabled": false,
        "color": "#ffffff"
      },
      "skeleton": {
        "enabled": false,
        "color": "#ffffff"
      },
      "headDot": {
        "enabled": false,
        "color": "#ffffff"
      },
      "headDotGlow": false,
      "profilePicture": false
    },
    "health": {
      "healthBar": {
        "enabled": false,
        "color": "#00ff00"
      },
      "healthBased": false,
      "healthText": false,
      "textPos": "Above Name"
    },
    "chams": {
      "mode": "Default",
      "enabled": false,
      "fillColor": "#000000",
      "fillOpacity": 0.5,
      "outlineColor": "#ffffff",
      "filled": true,
      "renderingType": "Static"
    },
    "tracer": {
      "enabled": false,
      "color": "#ffffff",
      "origin": "Top"
    },
    "fovCircle": {
      "thickness": 1
    },
    "targetHighlight": {
      "enabled": false,
      "color": "#ff4d6d",
      "opacity": 1,
      "thickness": 2,
      "box": true,
      "name": true
    }
  },
  "utilities": {
    "utilities": {
      "antiStomp": false
    },
    "inventorySorter": {
      "enabled": false,
      "settings": "[Double-Barrel SG]\n[Revolver]\n[TacticalShotgun]\n[Knife]\n[Donut]"
    },
    "reportSystem": {
      "enabled": false,
      "onReport": {
        "notify": false,
        "kick": false,
        "reportBack": false
      }
    },
    "panicGround": {
      "enabled": false,
      "key": "X"
    },
    "streamproof": {
      "enabled": false
    }
  },
  "rage": {
    "thirdPerson": {
      "enabled": false,
      "distance": 12,
      "fieldOfView": 90
    },
    "firstPersonFov": {
      "enabled": true,
      "fieldOfView": 110
    },
    "worldCamera": {
      "enabled": false,
      "brightness": 2,
      "clockTime": 14,
      "globalShadows": true
    },
    "shotSound": {
      "enabled": false,
      "selected": "Tok1",
      "volume": 0.7
    }
  }
}]==]
local STANDALONE = EMBEDDED_CONFIG:sub(1, 1) == "{"
local POLL_SECONDS = 1
local REPORT_SECONDS = 15
local NPC_SCAN_SECONDS = 3
local NPC_SCAN_LIMIT = 150

local genv = (getgenv and getgenv()) or _G
if genv.__PANEL_UNLOAD then
	pcall(genv.__PANEL_UNLOAD, "reload")
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- ---------------------------------------------------------------- capabilities

local function isFn(f)
	return type(f) == "function"
end

local requestFn = (syn and syn.request) or (http and http.request) or http_request or request

local caps = {
	httpGet = false,
	request = isFn(requestFn),
	drawing = (Drawing ~= nil) and isFn(Drawing.new),
	click = isFn(mouse1click),
	press = isFn(mouse1press) and isFn(mouse1release),
	moveRel = isFn(mousemoverel),
	keyPressed = isFn(iskeypressed),
	sideButtons = false, -- set below: true only when iskeypressed answers a boolean for the side-button codes
}
caps.httpGet = (pcall(function()
	return game.HttpGet
end))

-- Windows virtual-key codes of the two mouse side buttons (VK_XBUTTON1 / VK_XBUTTON2). Roblox has no UserInputType for them,
-- so they are read with the executor's iskeypressed. Whether this executor's iskeypressed takes raw virtual-key codes is NOT known
-- here: the probe below only proves the call does not error and answers a boolean. Confirm in-game by binding a side button.
local SIDE_BUTTON_VK = { MouseButton4 = 0x05, MouseButton5 = 0x06 }

if caps.keyPressed then
	local ok1, a = pcall(iskeypressed, SIDE_BUTTON_VK.MouseButton4)
	local ok2, b = pcall(iskeypressed, SIDE_BUTTON_VK.MouseButton5)
	caps.sideButtons = ok1 and ok2 and type(a) == "boolean" and type(b) == "boolean"
end

local function vkDown(vk)
	if not caps.sideButtons then
		return false
	end
	local ok, down = pcall(iskeypressed, vk)
	return ok and down == true
end

local state = {
	live = true,
	cfg = nil,
	version = 0,
	target = nil,
	manualLock = nil,
	current = nil, -- { ent, at }: last target any feature picked
}

local connections = {}
local warned = {}

local function warnOnce(tag, msg)
	if not warned[tag] then
		warned[tag] = true
		warn("[panel] " .. msg)
	end
end

local function guard(name, fn, ...)
	local ok, err = pcall(fn, ...)
	if not ok then
		warnOnce(name, name .. " failed: " .. tostring(err))
	end
end

-- ---------------------------------------------------------------- streamproof
-- Hiding the menu and the Drawing overlay from screen capture is executor-specific, and the call for YOUR executor is NOT KNOWN
-- here, so none is assumed. STREAMPROOF.apply stays nil until you fill it with function(on, menuGui) ... end for your executor.
-- While it is nil, turning Streamproof on hides nothing: it only prints the executor globals whose name contains "stream",
-- "capture" or "recording" (they are listed, never called) so you can find the right one.
local STREAMPROOF = { apply = nil, listed = false, active = false }

function STREAMPROOF.list()
	if STREAMPROOF.listed then
		return
	end
	STREAMPROOF.listed = true
	local found = {}
	local function scan(tbl, prefix)
		for k, v in pairs(tbl) do
			if type(k) == "string" and isFn(v) then
				local name = string.lower(k)
				if string.find(name, "stream", 1, true) or string.find(name, "capture", 1, true) or string.find(name, "recording", 1, true) then
					found[#found + 1] = prefix .. k
				end
			end
		end
	end
	pcall(scan, genv, "")
	if type(syn) == "table" then
		pcall(scan, syn, "syn.")
	end
	table.sort(found)
	if #found == 0 then
		warn("[panel] Streamproof: no executor global with stream/capture/recording in its name was found")
	else
		warn("[panel] Streamproof: candidates in this executor (not called): " .. table.concat(found, ", "))
	end
end

function STREAMPROOF.set(on, gui)
	if on == STREAMPROOF.active then
		return
	end
	if STREAMPROOF.apply == nil then
		if on then
			warnOnce("streamproof", "Streamproof is on but STREAMPROOF.apply is not set for this executor, so nothing is hidden from capture")
			STREAMPROOF.list()
		end
		return
	end
	local ok, err = pcall(STREAMPROOF.apply, on, gui)
	if ok then
		STREAMPROOF.active = on
	else
		warnOnce("streamproofApply", "Streamproof: STREAMPROOF.apply failed: " .. tostring(err))
	end
end

-- ---------------------------------------------------------------- keys / activation

local function parseKey(name)
	if type(name) ~= "string" then
		return nil
	end
	local mb = name:match("^MouseButton([123])$")
	if mb then
		return { mouse = Enum.UserInputType["MouseButton" .. mb] }
	end
	if SIDE_BUTTON_VK[name] then
		return { vk = SIDE_BUTTON_VK[name] }
	end
	local ok, code = pcall(function()
		return Enum.KeyCode[name]
	end)
	if ok and code then
		-- Gamepad buttons (ButtonL2, ButtonA, DPadUp...) are read with IsGamepadButtonDown, not IsKeyDown.
		if name:match("^Button") or name:match("^DPad") then
			return { pad = code }
		end
		return { key = code }
	end
	return nil
end

local function typing()
	return UserInputService:GetFocusedTextBox() ~= nil or state.uiListening == true
end

local function isDown(spec)
	if not spec or typing() then
		return false
	end
	if spec.vk then
		return vkDown(spec.vk)
	end
	if spec.pad then
		local ok, down = pcall(UserInputService.IsGamepadButtonDown, UserInputService, Enum.UserInputType.Gamepad1, spec.pad)
		return ok and down == true
	end
	if spec.key then
		return UserInputService:IsKeyDown(spec.key)
	end
	return UserInputService:IsMouseButtonPressed(spec.mouse)
end

local function matches(spec, input)
	if not spec then
		return false
	end
	if spec.vk then
		return false -- side buttons never arrive as input events; pollSideButtons() reports their presses
	end
	if spec.key or spec.pad then
		return input.KeyCode == (spec.key or spec.pad)
	end
	return input.UserInputType == spec.mouse
end

local toggles = {}
local clicks = {}
-- "Click" is active for this long after each press of its key (a short pulse, not a latch).
local CLICK_PULSE_SECONDS = 0.15

-- act = { type = "Always" | "Toggle" | "Hold" | "Click", key = "V" }
local function isActive(id, act)
	if type(act) ~= "table" then
		return false
	end
	if act.type == "Always" then
		return true
	end
	local spec = parseKey(act.key)
	if act.type == "Hold" then
		return isDown(spec)
	end
	if act.type == "Click" then
		local c = clicks[id]
		if not c then
			c = { at = -math.huge }
			clicks[id] = c
		end
		c.spec = spec
		return os.clock() - c.at <= CLICK_PULSE_SECONDS
	end
	if act.type == "Toggle" then
		local t = toggles[id]
		if not t then
			t = { on = false }
			toggles[id] = t
		end
		t.spec = spec
		return t.on
	end
	return false
end

-- ---------------------------------------------------------------- entities / targeting


local function validEntity(ent)
	return ent ~= nil
		and ent.hum.Parent ~= nil
		and ent.hum.Health > 0
		and ent.root.Parent ~= nil
end

local function playerEntities()
	local list = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local ch = plr.Character
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			local root = ch and ch:FindFirstChild("HumanoidRootPart")
			if hum and root and root:IsA("BasePart") and hum.Health > 0 then
				list[#list + 1] = { player = plr, model = ch, hum = hum, root = root }
			end
		end
	end
	return list
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

local function visibleFromCamera(part)
	local filter = { Camera }
	if LocalPlayer.Character then
		filter[#filter + 1] = LocalPlayer.Character
	end
	rayParams.FilterDescendantsInstances = filter
	local origin = Camera.CFrame.Position
	local hit = Workspace:Raycast(origin, part.Position - origin, rayParams)
	return hit == nil or hit.Instance:IsDescendantOf(part.Parent)
end

local function fovRadius(fov)
	if fov and fov.enabled then
		return fov.size.x
	end
	return math.huge
end

-- Teammates by Player.Team. With no teams in the game LocalPlayer.Team is nil and nobody counts as a teammate.
local function sameTeam(ent)
	local mine = LocalPlayer.Team
	return mine ~= nil and ent.player.Team == mine
end

-- origin: the screen point distances are measured from (the cursor by default). teamCheck skips teammates.
local function pickTarget(fov, requireVisible, origin, teamCheck)
	local m = origin or UserInputService:GetMouseLocation()
	local radius = fovRadius(fov)
	local best, bestD
	for _, ent in ipairs(playerEntities()) do
		local v, on = Camera:WorldToViewportPoint(ent.root.Position)
		if on and not (teamCheck and sameTeam(ent)) then
			local d = (Vector2.new(v.X, v.Y) - m).Magnitude
			if d <= radius and (bestD == nil or d < bestD) then
				if (not requireVisible) or visibleFromCamera(ent.root) then
					best, bestD = ent, d
				end
			end
		end
	end
	return best
end

local function requireVisible()
	local c = state.cfg.main
	return c.checks.visible or c.featureChecks.visible
end

local TARGET_STICKY_SECONDS = 0.2

local function markTarget(ent)
	if ent then
		state.current = { ent = ent, at = os.clock() }
	end
	return ent
end

-- Manual mode uses the locked target for everything; Automatic picks per call.
local function targetFor(fov, origin, teamCheck)
	local sel = state.cfg.main.selection
	if sel.mode == "Manual" then
		if state.manualLock and not validEntity(state.manualLock) then
			state.manualLock = nil
		end
		if teamCheck and state.manualLock and sameTeam(state.manualLock) then
			return nil
		end
		return markTarget(state.manualLock)
	end
	return markTarget(pickTarget(fov or sel.fov, requireVisible(), origin, teamCheck))
end

-- Who the target highlight is drawn on: the Manual lock, or the last target a feature
-- picked within TARGET_STICKY_SECONDS. Nothing is highlighted while no feature is aiming.
local function highlightedTarget()
	local ent
	if state.cfg.main.selection.mode == "Manual" then
		ent = state.manualLock
	elseif state.current and os.clock() - state.current.at <= TARGET_STICKY_SECONDS then
		ent = state.current.ent
	end
	if validEntity(ent) then
		return ent
	end
	return nil
end

-- Aim-at choices -> part names to try in order (R15 first, then R6). Closest Part looks at every part in CLOSEST_PARTS.
local CLOSEST_PART = "Closest Part"
local AIM_GROUPS = {
	["Head"] = { "Head" },
	["Body"] = { "UpperTorso", "Torso", "LowerTorso" },
	["Left Leg"] = { "LeftUpperLeg", "Left Leg" },
	["Right Leg"] = { "RightUpperLeg", "Right Leg" },
	["Left Arm"] = { "LeftUpperArm", "Left Arm" },
	["Right Arm"] = { "RightUpperArm", "Right Arm" },
}
local CLOSEST_PARTS = {
	"Head", "UpperTorso", "LowerTorso", "Torso",
	"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand",
	"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
	"Left Arm", "Right Arm", "Left Leg", "Right Leg",
}

local function firstPart(model, names)
	for _, name in ipairs(names) do
		local p = model:FindFirstChild(name)
		if p and p:IsA("BasePart") then
			return p
		end
	end
	return nil
end

-- origin: the screen point distances are measured from (the cursor by default).
local function aimPart(ent, hitLocation, origin)
	local want = hitLocation.part
	if want ~= CLOSEST_PART then
		local group = AIM_GROUPS[want]
		local p = group and firstPart(ent.model, group) or firstPart(ent.model, { want })
		return p or ent.root
	end
	local m = origin or UserInputService:GetMouseLocation()
	local best, bestD
	for _, name in ipairs(CLOSEST_PARTS) do
		local p = ent.model:FindFirstChild(name)
		if p and p:IsA("BasePart") then
			local v, on = Camera:WorldToViewportPoint(p.Position)
			if on then
				local d = (Vector2.new(v.X, v.Y) - m).Magnitude
				if bestD == nil or d < bestD then
					best, bestD = p, d
				end
			end
		end
	end
	return best or ent.root
end

-- Division values (prediction and smoothness) are never below 1; the server clamps them, this guards the script too.
local MIN_DIVISOR = 1

local function divisor(v)
	if type(v) ~= "number" or v ~= v then
		return MIN_DIVISOR
	end
	return math.max(v, MIN_DIVISOR)
end

-- prediction.settings.x / .y are divisors: the target velocity divided by x (horizontal) and y (vertical) is added to the aim point.
-- So 1 adds one second of velocity and a bigger number predicts less. This reading of "Division" is an interpretation: verify in-game.
local function aimPosition(part, ent, prediction)
	local pos = part.Position
	if prediction.enabled then
		local vel = ent.root.AssemblyLinearVelocity
		local dx = divisor(prediction.settings.x)
		local dy = divisor(prediction.settings.y)
		pos = pos + Vector3.new(vel.X / dx, vel.Y / dy, vel.Z / dx)
	end
	return pos
end

local function cameraMode()
	if (Camera.Focus.Position - Camera.CFrame.Position).Magnitude < 1 then
		return "firstPerson"
	end
	local ok, rot = pcall(function()
		return UserSettings():GetService("UserGameSettings").RotationType
	end)
	if ok and rot == Enum.RotationType.CameraRelative then
		return "shiftLocked"
	end
	return "thirdPerson"
end

-- ---------------------------------------------------------------- features

-- Aimbot (camera or relative mouse movement).
local function stepAimbot()
	local a = state.cfg.combat.aimbot
	if not a.enabled then
		return
	end
	if a.activation.enabled and not isActive("aimbot", a.activation.settings) then
		return
	end
	if not a.checks[cameraMode()] then
		return
	end
	local ent = targetFor(a.fov, nil, a.teamCheck == true)
	if not ent then
		return
	end
	local pos = aimPosition(aimPart(ent, a.hitLocation), ent, a.prediction)
	local style = Enum.EasingStyle[a.easingStyle]
	local direction = Enum.EasingDirection[a.easingDirection]
	-- Smoothness off: the aim lands on the target at once. On: each axis moves 1 / value of the remaining way per step, then goes through the easing curve.
	local sx, sy = 1, 1
	if a.smoothness.enabled then
		sx, sy = 1 / divisor(a.smoothness.x), 1 / divisor(a.smoothness.y)
	end
	local ax = TweenService:GetValue(sx, style, direction)
	local ay = TweenService:GetValue(sy, style, direction)
	if a.method == "Mouse" then
		if not caps.moveRel then
			warnOnce("aimMouse", "Aimbot method Mouse needs mousemoverel, which this executor does not expose")
			return
		end
		local v, on = Camera:WorldToViewportPoint(pos)
		if on then
			local m = UserInputService:GetMouseLocation()
			mousemoverel((v.X - m.X) * ax, (v.Y - m.Y) * ay)
		end
	else
		-- Yaw (X) and pitch (Y) are smoothed separately. Y is up; yaw is the rotation about Y, pitch the angle above the horizon.
		local cf = Camera.CFrame
		local want = pos - cf.Position
		if want.Magnitude < 1e-3 then
			return
		end
		want = want.Unit
		local look = cf.LookVector
		local curYaw, curPitch = math.atan2(-look.X, -look.Z), math.asin(math.clamp(look.Y, -1, 1))
		local tgtYaw, tgtPitch = math.atan2(-want.X, -want.Z), math.asin(math.clamp(want.Y, -1, 1))
		local dyaw = (tgtYaw - curYaw + math.pi) % (2 * math.pi) - math.pi
		local yaw = curYaw + dyaw * ax
		local pitch = curPitch + (tgtPitch - curPitch) * ay
		Camera.CFrame = CFrame.new(cf.Position) * CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
	end
end

-- Trigger bot: clicks while the cursor is over an enemy.
--   Hitbox Mul 1: Mouse.Target decides (the real hitbox). Above 1: the cursor ray is tested against every direct BasePart child of each
--   enemy character as a box scaled by the multiplier, and a solid part in front of that box blocks it.
--   Visible Check / Team Check filter which enemies count. Delay: the same enemy must stay under the cursor this long before the click.
--   Release: how long the button stays down (mouse1press / mouse1release); Release 0, or an executor without them, sends mouse1click.

-- BEGIN trigger-math (pure: no Roblox API. test/trigger_spec.lua loads exactly this block, so keep it self-contained.)
local HITBOX_MUL_MAX = 10

local function finite(v)
	return type(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge
end

-- Ray against an axis-aligned box centered on the origin, everything in the box's own space. (ox, oy, oz) is the ray origin, (dx, dy, dz)
-- its direction (any length) and (hx, hy, hz) the half extents. Returns the distance along the ray, in units of the direction's length,
-- to the first contact (0 when the origin is inside the box), or nil for a miss, a box behind the origin, a zero direction or non-finite input.
local function rayBox(ox, oy, oz, dx, dy, dz, hx, hy, hz)
	local o, d, h = { ox, oy, oz }, { dx, dy, dz }, { hx, hy, hz }
	local tmin, tmax = 0, math.huge
	local moving = false
	for i = 1, 3 do
		if not (finite(o[i]) and finite(d[i]) and finite(h[i])) or h[i] < 0 then
			return nil
		end
		if math.abs(d[i]) < 1e-9 then
			if o[i] < -h[i] or o[i] > h[i] then
				return nil
			end
		else
			moving = true
			local t1, t2 = (-h[i] - o[i]) / d[i], (h[i] - o[i]) / d[i]
			if t1 > t2 then
				t1, t2 = t2, t1
			end
			if t1 > tmin then
				tmin = t1
			end
			if t2 < tmax then
				tmax = t2
			end
			if tmin > tmax then
				return nil
			end
		end
	end
	if not moving then
		return nil
	end
	return tmin
end

-- Hitbox Mul: a finite number from 1 to HITBOX_MUL_MAX (below 1 would shrink the hitbox, which is not what the option means).
local function clampMul(v)
	if not finite(v) then
		return 1
	end
	return math.min(math.max(v, 1), HITBOX_MUL_MAX)
end

-- Delay / Release: milliseconds to seconds; a non-finite or negative value is 0.
local function msToSeconds(ms)
	if not finite(ms) or ms <= 0 then
		return 0
	end
	return ms / 1000
end

-- True once `ms` milliseconds have passed since `since` (an os.clock() value). A nil `since` is never elapsed.
local function elapsedMs(since, now, ms)
	return since ~= nil and (now - since) >= msToSeconds(ms)
end
-- END trigger-math

local lastClick = 0
local trig = { model = nil, since = nil, pressed = false, releaseAt = 0 }

local function releaseTrigger()
	if trig.pressed then
		trig.pressed = false
		if caps.press then
			pcall(mouse1release)
		end
	end
end

local function triggerEnemies(t)
	local list = {}
	for _, ent in ipairs(playerEntities()) do
		if not (t.teamCheck and sameTeam(ent)) then
			list[#list + 1] = ent
		end
	end
	return list
end

-- Hitbox Mul 1: the enemy character Mouse.Target is part of, and the part under the cursor.
local function enemyUnderCursor(enemies)
	local hit = Mouse.Target
	if not hit then
		return nil
	end
	local model = hit:FindFirstAncestorOfClass("Model")
	if not model then
		return nil
	end
	for _, ent in ipairs(enemies) do
		if ent.model == model then
			return ent, hit
		end
	end
	return nil
end

-- Hitbox Mul above 1: the nearest enemy part whose scaled box the cursor ray enters, unless a solid part is in front of it.
local function enemyInScaledHitbox(enemies, mul)
	local m = UserInputService:GetMouseLocation()
	local ray = Camera:ViewportPointToRay(m.X, m.Y)
	local origin, dir = ray.Origin, ray.Direction
	local bestEnt, bestPart, bestT
	for _, ent in ipairs(enemies) do
		for _, part in ipairs(ent.model:GetChildren()) do
			if part:IsA("BasePart") then
				local cf = part.CFrame
				local lo = cf:PointToObjectSpace(origin)
				local ld = cf:VectorToObjectSpace(dir)
				local half = part.Size * (mul / 2)
				local at = rayBox(lo.X, lo.Y, lo.Z, ld.X, ld.Y, ld.Z, half.X, half.Y, half.Z)
				if at and (bestT == nil or at < bestT) then
					bestEnt, bestPart, bestT = ent, part, at
				end
			end
		end
	end
	if not bestEnt then
		return nil
	end
	if bestT > 1e-3 then
		local filter = { Camera }
		if LocalPlayer.Character then
			filter[#filter + 1] = LocalPlayer.Character
		end
		rayParams.FilterDescendantsInstances = filter
		local blocker = Workspace:Raycast(origin, dir * bestT, rayParams)
		if blocker and not blocker.Instance:IsDescendantOf(bestEnt.model) then
			return nil
		end
	end
	return bestEnt, bestPart
end

local function stepTriggerBot()
	local now = os.clock()
	if trig.pressed and now >= trig.releaseAt then
		releaseTrigger()
	end
	local t = state.cfg.combat.triggerBot
	if not t.enabled or not caps.click or (t.activation.enabled and not isActive("trigger", t.activation.settings)) then
		-- Switched off or the key let go: a button still held is released now, not when its Release time runs out.
		releaseTrigger()
		trig.model, trig.since = nil, nil
		return
	end
	local enemies = triggerEnemies(t)
	local mul = clampMul(t.hitboxMul)
	local ent, part
	if mul > 1 then
		ent, part = enemyInScaledHitbox(enemies, mul)
	else
		ent, part = enemyUnderCursor(enemies)
	end
	if ent and t.visibleCheck and not visibleFromCamera(part) then
		ent = nil
	end
	if not ent then
		trig.model, trig.since = nil, nil
		return
	end
	if trig.model ~= ent.model then
		trig.model, trig.since = ent.model, now
	end
	if trig.pressed or now - lastClick < t.clickCooldown or not elapsedMs(trig.since, now, t.delayMs) then
		return
	end
	local hold = msToSeconds(t.releaseMs)
	if caps.press and hold > 0 then
		mouse1press()
		trig.pressed = true
		trig.releaseAt = now + hold
	else
		mouse1click()
	end
	lastClick = now
end

-- Hitbox expander: resizes HumanoidRootPart of enemies, restores on disable / unload.
local originals = setmetatable({}, { __mode = "k" })

local function restorePart(part)
	local o = originals[part]
	if o and part.Parent then
		part.Size = o.size
		part.CanCollide = o.canCollide
		part.Transparency = o.transparency
	end
	originals[part] = nil
end

local function restoreAllHitboxes()
	for part in pairs(originals) do
		restorePart(part)
	end
end

local function clampDim(n)
	return math.clamp(n, 0.05, 2048)
end

local function stepHitbox()
	local h = state.cfg.combat.hitboxExpander
	local on = h.enabled and (not h.activation.enabled or isActive("hitbox", h.activation.settings))
	if not on then
		if next(originals) ~= nil then
			restoreAllHitboxes()
		end
		return
	end
	local wanted = {}
	if h.targetOnly then
		local ent = targetFor(nil)
		if ent then
			wanted[ent.root] = true
		end
	else
		for _, ent in ipairs(playerEntities()) do
			wanted[ent.root] = true
		end
	end
	for part in pairs(originals) do
		if not wanted[part] then
			restorePart(part)
		end
	end
	for part in pairs(wanted) do
		local o = originals[part]
		if not o then
			o = { size = part.Size, canCollide = part.CanCollide, transparency = part.Transparency }
			originals[part] = o
		end
		local sz
		if h.type == "Multiply" then
			sz = Vector3.new(clampDim(o.size.X * h.size.x), clampDim(o.size.Y * h.size.y), clampDim(o.size.Z * h.size.z))
		else
			sz = Vector3.new(clampDim(h.size.x), clampDim(h.size.y), clampDim(h.size.z))
		end
		part.Size = sz
		part.CanCollide = false
		part.Transparency = math.max(o.transparency, 0.8)
	end
end

-- Character: speed (CFrame step, multiplier of WalkSpeed) and jump multiplier.
local jump = { hum = nil, power = nil, height = nil }

local function restoreJump()
	if jump.hum and jump.hum.Parent then
		if jump.power then
			jump.hum.JumpPower = jump.power
		end
		if jump.height then
			jump.hum.JumpHeight = jump.height
		end
	end
	jump.hum, jump.power, jump.height = nil, nil, nil
end

local function stepCharacter(dt)
	local c = state.cfg.character
	local ch = LocalPlayer.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	local root = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hum or not root then
		restoreJump()
		return
	end

	local w = c.walkSpeed
	if w.enabled and isActive("walk", w.activation) and hum.MoveDirection.Magnitude > 0 then
		root.CFrame = root.CFrame + hum.MoveDirection * hum.WalkSpeed * (w.settings.normal - 1) * dt
	end

	local j = c.jumpPower
	local wantJump = j.enabled and isActive("jump", j.activation) and j.settings.normal ~= 1
	if wantJump then
		if jump.hum ~= hum then
			restoreJump()
			jump.hum, jump.power, jump.height = hum, hum.JumpPower, hum.JumpHeight
		end
		if hum.UseJumpPower then
			hum.JumpPower = jump.power * j.settings.normal
		else
			hum.JumpHeight = jump.height * j.settings.normal
		end
	else
		restoreJump()
	end
end

-- Movement (config character.movement): No-Clip, Inf Jump, Click TP, Speed, Flight, Jump, Float.
-- Readings to confirm in-game (README): Speed Amount / Fly Amount multiply Humanoid.WalkSpeed (1 = normal speed); Float Height is studs from
-- the floor to HumanoidRootPart; Flight steers with W A S D (camera-relative), Space up and LeftShift down; Click TP aims with the cursor.
-- BEGIN movement
local MOVE_UP = Vector3.new(0, 1, 0)
local ZERO = Vector3.new(0, 0, 0)
local CLICK_TP_RANGE = 5000 -- studs: length of the cursor ray
local FLOAT_RAY = 500 -- studs below the root where the floor is searched; no floor in range = no float
local FLOAT_GAIN = 10 -- vertical speed (studs/s) per stud of height error. Not calibrated.
local FLOAT_MAX_VY = 60 -- studs/s cap of that correction. Not calibrated.

local mov = {
	clip = {}, -- BasePart -> true: the parts No-Clip turned CanCollide off on (put back to true)
	clipChar = nil, -- the character those parts belong to
	jump = nil, -- { hum, useJumpPower, jumpPower }: what Jump replaced on the humanoid
	fly = nil, -- { hum, platformStand }: present while Flight owns the humanoid
}

local function ownCharacter()
	local ch = LocalPlayer.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	local root = ch and ch:FindFirstChild("HumanoidRootPart")
	if hum and root and hum.Health > 0 then
		return ch, hum, root
	end
	return ch, nil, nil
end

local function restoreNoClip()
	for part in pairs(mov.clip) do
		if part.Parent then
			part.CanCollide = true
		end
	end
	mov.clip = {}
	mov.clipChar = nil
end

local function restoreMovementJump()
	local j = mov.jump
	if j and j.hum.Parent then
		j.hum.UseJumpPower = j.useJumpPower
		j.hum.JumpPower = j.jumpPower
	end
	mov.jump = nil
end

local function stopFlight()
	local f = mov.fly
	if f and f.hum.Parent then
		f.hum.PlatformStand = f.platformStand
	end
	mov.fly = nil
end

local function restoreMovement()
	restoreNoClip()
	restoreMovementJump()
	stopFlight()
end

-- Runs on RunService.Stepped (before physics): the humanoid resets CanCollide every step, so it has to be written every step.
local function stepNoClip()
	local m = state.cfg.character.movement
	local ch = LocalPlayer.Character
	local on = ch and m.noClip.enabled and isActive("mv.noclip", m.noClip.activation)
	if not on then
		if next(mov.clip) then
			restoreNoClip()
		end
		return
	end
	if mov.clipChar ~= ch then
		restoreNoClip()
		mov.clipChar = ch
	end
	for _, part in ipairs(ch:GetDescendants()) do
		if part:IsA("BasePart") and part.CanCollide then
			mov.clip[part] = true
			part.CanCollide = false
		end
	end
end

local function onJumpRequest()
	if not state.live or not state.cfg or not state.cfg.character.movement.infJump.enabled then
		return
	end
	local _, hum = ownCharacter()
	if hum then
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end

local function clickTp()
	if not state.live or not state.cfg or not Camera then
		return
	end
	local m = state.cfg.character.movement
	if not (m.clickTp.enabled and isActive("mv.clicktp", m.clickTp.activation)) then
		return
	end
	local ch, hum, root = ownCharacter()
	if not hum then
		return
	end
	local at = UserInputService:GetMouseLocation()
	local ray = Camera:ViewportPointToRay(at.X, at.Y)
	rayParams.FilterDescendantsInstances = { ch }
	local hit = Workspace:Raycast(ray.Origin, ray.Direction * CLICK_TP_RANGE, rayParams)
	if not hit then
		return
	end
	local lift = math.max(3, hum.HipHeight + root.Size.Y / 2) + 0.5
	local rotation = root.CFrame - root.CFrame.Position
	root.CFrame = CFrame.new(hit.Position + Vector3.new(0, lift, 0)) * rotation
	root.AssemblyLinearVelocity = ZERO
end

local function applyJump(hum, power)
	if mov.jump and mov.jump.hum ~= hum then
		restoreMovementJump()
	end
	if not mov.jump then
		mov.jump = { hum = hum, useJumpPower = hum.UseJumpPower, jumpPower = hum.JumpPower }
	end
	hum.UseJumpPower = true
	hum.JumpPower = power
end

local function flyDirection()
	local dir = ZERO
	if typing() then
		return dir
	end
	local cam = Camera.CFrame
	if UserInputService:IsKeyDown(Enum.KeyCode.W) then
		dir = dir + cam.LookVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then
		dir = dir - cam.LookVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then
		dir = dir + cam.RightVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then
		dir = dir - cam.RightVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
		dir = dir + MOVE_UP
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
		dir = dir - MOVE_UP
	end
	return dir
end

local function stepFlight(hum, root, amount)
	if mov.fly and mov.fly.hum ~= hum then
		stopFlight()
	end
	if not mov.fly then
		mov.fly = { hum = hum, platformStand = hum.PlatformStand }
	end
	hum.PlatformStand = true
	local dir = flyDirection()
	if dir.Magnitude > 0.0001 then
		root.AssemblyLinearVelocity = dir.Unit * (hum.WalkSpeed * amount)
	else
		root.AssemblyLinearVelocity = ZERO
	end
	root.AssemblyAngularVelocity = ZERO
	-- Keep the body upright and facing where the camera looks (PlatformStand lets it tumble otherwise).
	local look = Camera.CFrame.LookVector
	local flat = Vector3.new(look.X, 0, look.Z)
	if flat.Magnitude > 0.001 then
		local pos = root.Position
		root.CFrame = CFrame.new(pos, pos + flat)
	end
end

-- Vertical velocity that brings the root to `height` studs above the floor under it; nil when there is no floor in range.
local function floatVelocityY(ch, root, height)
	rayParams.FilterDescendantsInstances = { ch }
	local hit = Workspace:Raycast(root.Position, Vector3.new(0, -FLOAT_RAY, 0), rayParams)
	if not hit then
		return nil
	end
	local delta = hit.Position.Y + height - root.Position.Y
	return math.clamp(delta * FLOAT_GAIN, -FLOAT_MAX_VY, FLOAT_MAX_VY)
end

-- Runs on Heartbeat. Flight wins over Speed and Float while it is active; Speed writes the horizontal velocity, Float the vertical one.
local function stepMovement()
	local m = state.cfg.character.movement
	local ch, hum, root = ownCharacter()
	if not hum then
		stopFlight()
		restoreMovementJump()
		return
	end

	if m.jump.enabled then
		applyJump(hum, m.jump.power)
	else
		restoreMovementJump()
	end

	if m.flight.enabled and m.flight.method == "Velocity" and isActive("mv.flight", m.flight.activation) then
		stepFlight(hum, root, m.flight.amount)
		return
	end
	stopFlight()

	local velocity = root.AssemblyLinearVelocity
	local out = velocity
	if m.speed.enabled and m.speed.method == "Velocity" and not hum.Sit and hum.MoveDirection.Magnitude > 0
		and isActive("mv.speed", m.speed.activation) then
		local want = hum.MoveDirection * (hum.WalkSpeed * m.speed.amount)
		out = Vector3.new(want.X, out.Y, want.Z)
	end
	if m.float.enabled and not hum.Sit then
		local vy = floatVelocityY(ch, root, m.float.height)
		if vy then
			out = Vector3.new(out.X, vy, out.Z)
		end
	end
	if out ~= velocity then
		root.AssemblyLinearVelocity = out
	end
end
-- END movement

-- ESP + display text (Drawing API)
local espObjects = {}
local fovCircles = {}
local npcList = {}
local lastNpcScan = 0
local hud = nil
local targetDraw = nil -- { box, text } for visual.targetHighlight
local visObjects = {} -- model -> { d = { slot = Drawing|false }, live = { slot = true }, now = { slot = true } } (visual box / name / indicators / health / tracer)
local visVisible = {} -- model -> { at, value }: cached camera-ray visibility for Visible Check
local chamObjects = {} -- model -> Highlight | false (false: creation failed, not retried)
local chamApplied = {} -- Highlight -> config version whose chams settings were last written to it
local imageCache = {} -- userId -> { state = "loading" | "ready" | "failed", at, data } for Profile Picture
local imageInFlight = 0

local function removeVisual(model)
	local o = visObjects[model]
	if o then
		for _, d in pairs(o.d) do
			if d then
				pcall(function()
					d:Remove()
				end)
			end
		end
		visObjects[model] = nil
	end
	visVisible[model] = nil
end

local function removeCham(model)
	local h = chamObjects[model]
	if h then
		chamApplied[h] = nil
		pcall(function()
			h:Destroy()
		end)
	end
	chamObjects[model] = nil
end

local function removeAllVisuals()
	for model in pairs(visObjects) do
		removeVisual(model)
	end
	for model in pairs(chamObjects) do
		removeCham(model)
	end
end

local function colorFromHex(hex)
	local ok, c = pcall(Color3.fromHex, hex)
	if ok then
		return c
	end
	return Color3.new(1, 1, 1)
end

local function removeEsp(model)
	local o = espObjects[model]
	if o then
		for _, d in pairs(o) do
			pcall(function()
				d:Remove()
			end)
		end
		espObjects[model] = nil
	end
end

local function removeTargetDraw()
	if targetDraw then
		for _, d in pairs(targetDraw) do
			pcall(function()
				d:Remove()
			end)
		end
		targetDraw = nil
	end
end

local function removeAllEsp()
	removeTargetDraw()
	removeAllVisuals()
	for model in pairs(espObjects) do
		removeEsp(model)
	end
	for id, c in pairs(fovCircles) do
		if c then
			pcall(function()
				c:Remove()
			end)
		end
		fovCircles[id] = nil
	end
	if hud then
		pcall(function()
			hud:Remove()
		end)
		hud = nil
	end
end

local function drawingsFor(model, color)
	local o = espObjects[model]
	if not o then
		local box = Drawing.new("Square")
		box.Thickness = 1
		box.Filled = false
		local text = Drawing.new("Text")
		text.Size = 13
		text.Center = true
		text.Outline = true
		o = { box = box, text = text }
		espObjects[model] = o
	end
	o.box.Color = color
	o.text.Color = color
	return o
end

local function projectBox(root)
	local top = Camera:WorldToViewportPoint(root.Position + Vector3.new(0, 3, 0))
	local bottom = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3.2, 0))
	if top.Z <= 0 or bottom.Z <= 0 then
		return nil
	end
	local height = math.abs(bottom.Y - top.Y)
	local width = height * 0.55
	return Vector2.new(top.X - width / 2, top.Y), Vector2.new(width, height)
end

local function scanNpcs()
	local found = {}
	local playerChars = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr.Character then
			playerChars[plr.Character] = true
		end
	end
	for _, inst in ipairs(Workspace:GetDescendants()) do
		if #found >= NPC_SCAN_LIMIT then
			break
		end
		if inst:IsA("Humanoid") then
			local model = inst.Parent
			local root = model and model:FindFirstChild("HumanoidRootPart")
			if model and model:IsA("Model") and root and not playerChars[model] then
				found[#found + 1] = { model = model, hum = inst, root = root }
			end
		end
	end
	npcList = found
end

local function drawEntity(ent, color, maxDistance, showBox, parts)
	local dist = (Camera.CFrame.Position - ent.root.Position).Magnitude
	if dist > maxDistance then
		return false
	end
	local pos, size = projectBox(ent.root)
	if not pos then
		return false
	end
	local o = drawingsFor(ent.model, color)
	o.box.Visible = showBox
	o.box.Position = pos
	o.box.Size = size
	o.text.Text = table.concat(parts(dist), " | ")
	o.text.Position = Vector2.new(pos.X + size.X / 2, pos.Y + size.Y + 2)
	o.text.Visible = #parts(dist) > 0
	return true
end

local function circleFor(id, zIndex)
	local c = fovCircles[id]
	if c == nil then
		local ok, obj = pcall(Drawing.new, "Circle")
		if not ok or not obj then
			warnOnce("circle", "Drawing.new('Circle') failed: " .. tostring(obj))
			fovCircles[id] = false
			return nil
		end
		pcall(function()
			obj.ZIndex = zIndex
		end)
		fovCircles[id] = obj
		c = obj
	end
	return c or nil
end

-- Each feature with fov.enabled draws up to three circles centered on the cursor, radius = fov.size.x pixels:
-- glow (a wider translucent ring under the line), fill (when Filled) and the line itself.
-- Style "Smooth" is a 64-sided circle; it is the only style known from the reference screenshots.
local FOV_SIDES = 64
local FOV_GLOW_EXTRA_THICKNESS = 4
local FOV_GLOW_TRANSPARENCY = 0.25
local FOV_LAYERS = { "glow", "fill", "line" } -- back to front

local function stepFovCircles(cfg)
	local thickness = cfg.visual.fovCircle.thickness
	local combat = cfg.combat
	local entries = {
		{ id = "aim", on = combat.aimbot.enabled, fov = combat.aimbot.fov },
		{ id = "trigger", on = combat.triggerBot.enabled, fov = combat.triggerBot.fov },
	}
	local m = UserInputService:GetMouseLocation()
	for _, e in ipairs(entries) do
		local fov = e.fov
		local want = e.on and fov.enabled
		local show = {
			glow = want and fov.glow,
			fill = want and fov.filled,
			line = want,
		}
		for z, layer in ipairs(FOV_LAYERS) do
			local key = e.id .. "." .. layer
			local c = (show[layer] or fovCircles[key]) and circleFor(key, z) or nil
			if c then
				if show[layer] then
					c.Radius = math.clamp(fov.size.x, 1, 4000)
					c.Position = m
					c.NumSides = FOV_SIDES
					if layer == "line" then
						c.Filled = false
						c.Thickness = thickness
						c.Color = colorFromHex(fov.color)
						c.Transparency = 1
					elseif layer == "fill" then
						c.Filled = true
						c.Color = colorFromHex(fov.fillColor)
						c.Transparency = fov.fillOpacity
					else
						c.Filled = false
						c.Thickness = thickness + FOV_GLOW_EXTRA_THICKNESS
						c.Color = colorFromHex(fov.color)
						c.Transparency = FOV_GLOW_TRANSPARENCY
					end
					c.Visible = true
				else
					c.Visible = false
				end
			end
		end
	end
end

-- Box and name on the current target in the configured color. Drawing.Transparency is
-- read as 1 = opaque, 0 = invisible (the Drawing library's convention), not Roblox's.
local function stepTargetHighlight(cfg)
	local th = cfg.visual.targetHighlight
	local ent = th.enabled and highlightedTarget() or nil
	local pos, size
	if ent then
		pos, size = projectBox(ent.root)
	end
	if not pos then
		if targetDraw then
			targetDraw.box.Visible = false
			targetDraw.text.Visible = false
		end
		return
	end
	if not targetDraw then
		local box = Drawing.new("Square")
		box.Filled = false
		local text = Drawing.new("Text")
		text.Size = 14
		text.Center = true
		text.Outline = true
		targetDraw = { box = box, text = text }
	end
	local color = colorFromHex(th.color)
	local alpha = math.clamp(th.opacity, 0, 1)
	local box, text = targetDraw.box, targetDraw.text
	box.Color = color
	box.Transparency = alpha
	box.Thickness = math.clamp(th.thickness, 1, 10)
	box.Position = pos
	box.Size = size
	box.Visible = th.box
	text.Color = color
	text.Transparency = alpha
	text.Text = ent.player and ent.player.Name or ent.model.Name
	text.Position = Vector2.new(pos.X + size.X / 2, pos.Y - 16)
	text.Visible = th.name
end

-- ---------------------------------------------------------------- entity visuals
-- visual.box / name / indicators / health / tracer (Drawing library) and visual.chams (Highlight instances).
-- Each one draws as soon as its own switch is on: visual.esp.enabled is NOT required (it still drives urbanReload).
-- If visual.esp.activation is on, its key gates all of them. Players only (plus yourself with Self ESP).

-- BEGIN visual-math
local BOX_ASPECT = 0.55 -- 2D box width / height

local function isFinite(x)
	return type(x) == "number" and x == x and x > -math.huge and x < math.huge
end

-- Health left as 0..1. A max health that is not finite or not positive (some games use math.huge) reads as full.
local function healthFraction(health, maxHealth)
	if not isFinite(health) or not isFinite(maxHealth) or maxHealth <= 0 then
		return 1
	end
	return math.min(math.max(health / maxHealth, 0), 1)
end

-- Half of the vertical extent, in world studs, of a box of size (sx, sy, sz). r10, r11, r12 are the Y components of the box's
-- local X, Y, Z axes (the middle row of its rotation matrix).
local function halfHeight(r10, r11, r12, sx, sy, sz)
	return (math.abs(r10) * sx + math.abs(r11) * sy + math.abs(r12) * sz) / 2
end

-- Screen rectangle (x, y, w, h) from the projected top and bottom points: the height is their vertical distance,
-- the width BOX_ASPECT of it, centered on their mean X.
local function rectFromTopBottom(topX, topY, bottomX, bottomY)
	local h = math.abs(bottomY - topY)
	local w = h * BOX_ASPECT
	return (topX + bottomX) / 2 - w / 2, math.min(topY, bottomY), w, h
end

-- Health Based color: red at 0, the configured color (r, g, b in 0..1) at full health.
local function healthRgb(fraction, r, g, b)
	local f = math.min(math.max(fraction, 0), 1)
	return 1 + (r - 1) * f, g * f, b * f
end

-- Head dot radius in pixels: the head's radius in studs times the pixels one stud covers (box height in pixels / body height in
-- studs), kept between 2 and 30. nil when an input is not usable.
local function headRadius(headSizeY, bodyStuds, boxHeightPx)
	if not (isFinite(headSizeY) and isFinite(bodyStuds) and isFinite(boxHeightPx)) or bodyStuds <= 0 or headSizeY <= 0 then
		return nil
	end
	return math.min(math.max(headSizeY / 2 * boxHeightPx / bodyStuds, 2), 30)
end
-- END visual-math

local LINE_HEIGHT = 14 -- pixels per stacked text line (text size 13)
local TEXT_SIZE = 13
local HEALTH_BAR_WIDTH = 3
local HEALTH_BAR_GAP = 4
local BOX_GLOW_EXTRA_THICKNESS = 4
local BOX_GLOW_TRANSPARENCY = 0.25
local HEAD_GLOW_SCALE = 1.8
local HEAD_GLOW_TRANSPARENCY = 0.35
local VISIBLE_CACHE_SECONDS = 0.1
local PFP_URL = "https://thumbnails.roblox.com/v1/users/avatar-headshot?size=48x48&format=Png&isCircular=false&userIds="
local PFP_RETRY_SECONDS = 60
local PFP_MAX_IN_FLIGHT = 3

local BLACK = Color3.new(0, 0, 0)
local hexCache, hexCacheCount = {}, 0

local function hexColor(hex)
	local c = hexCache[hex]
	if not c then
		if hexCacheCount >= 256 then
			hexCache, hexCacheCount = {}, 0
		end
		c = colorFromHex(hex)
		hexCache[hex] = c
		hexCacheCount = hexCacheCount + 1
	end
	return c
end

-- Players to draw: everyone else, plus yourself with Self ESP.
local function visualEntities(esp)
	local list = playerEntities()
	if esp.selfEsp then
		local ch = LocalPlayer.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local root = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and root and root:IsA("BasePart") and hum.Health > 0 then
			list[#list + 1] = { player = LocalPlayer, model = ch, hum = hum, root = root, isSelf = true }
		end
	end
	return list
end

-- Render Distance 0 means no limit. Team Check hides teammates (Player.Team; with no teams nobody is a teammate).
local function passesFilters(ent, esp, dist)
	if esp.renderDistance > 0 and dist > esp.renderDistance then
		return false
	end
	if esp.teamCheck and not ent.isSelf and sameTeam(ent) then
		return false
	end
	return true
end

local function cachedVisible(ent)
	local c = visVisible[ent.model]
	local now = os.clock()
	if not c or now - c.at > VISIBLE_CACHE_SECONDS then
		c = c or {}
		c.at = now
		c.value = visibleFromCamera(ent.root)
		visVisible[ent.model] = c
	end
	return c.value
end

-- One color rule for every ESP element: Visible Check (visible / hidden colors) wins, then Team Based Color, then the element's own color.
local function elementColor(ent, own, esp, visible)
	local vc = esp.visibleCheck
	if vc.enabled then
		return hexColor(visible and vc.visibleColor or vc.hiddenColor)
	end
	if esp.teamBasedColor and ent.player and ent.player.Team ~= nil then
		return ent.player.TeamColor.Color
	end
	return hexColor(own)
end

-- Vertical extent (studs) of the character's body: the direct BasePart children, not HumanoidRootPart (Hitbox Expander resizes it),
-- not fully transparent parts, not accessories or tools.
local function bodyBounds(model)
	local lo, hi = math.huge, -math.huge
	for _, part in ipairs(model:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Transparency < 1 then
			local _, y, _, _, _, _, r10, r11, r12 = part.CFrame:GetComponents()
			local size = part.Size
			local half = halfHeight(r10, r11, r12, size.X, size.Y, size.Z)
			lo = math.min(lo, y - half)
			hi = math.max(hi, y + half)
		end
	end
	if isFinite(lo) and isFinite(hi) and hi > lo then
		return lo, hi
	end
	return nil
end

-- Sizing Type "Bounding": height from the real body parts, width BOX_ASPECT of the height. Returns x, y, w, h, bodyStuds, or nil
-- (behind the camera, not finite, under 1 px high).
local function entityRect(ent)
	local lo, hi = bodyBounds(ent.model)
	local rp = ent.root.Position
	if not lo then
		lo, hi = rp.Y - 3.2, rp.Y + 3 -- the same extents projectBox uses
	end
	local top = Camera:WorldToViewportPoint(Vector3.new(rp.X, hi, rp.Z))
	local bottom = Camera:WorldToViewportPoint(Vector3.new(rp.X, lo, rp.Z))
	if top.Z <= 0 or bottom.Z <= 0 then
		return nil
	end
	local x, y, w, h = rectFromTopBottom(top.X, top.Y, bottom.X, bottom.Y)
	if not (isFinite(x) and isFinite(y) and isFinite(w) and isFinite(h)) or h < 1 or h > 20000 then
		return nil
	end
	return x, y, w, h, hi - lo
end

-- Drawing slots of one player: created when first needed, shown only on the frames they are used.
local function visualFor(model)
	local o = visObjects[model]
	if not o then
		o = { d = {}, live = {}, now = {} }
		visObjects[model] = o
	end
	return o
end

local function getSlot(o, name, class, z)
	local d = o.d[name]
	if d == nil then
		local ok, obj = pcall(Drawing.new, class)
		if not ok or not obj then
			warnOnce("draw." .. class, "Drawing.new('" .. class .. "') failed: " .. tostring(obj))
			o.d[name] = false
			return nil
		end
		if z then
			pcall(function()
				obj.ZIndex = z
			end)
		end
		o.d[name] = obj
		d = obj
	end
	return d or nil
end

-- Call after the slot's properties are set.
local function show(o, name)
	if not o.live[name] then
		o.d[name].Visible = true
	end
	o.now[name] = true
end

-- Hides what was drawn last frame and not this frame, then starts the next frame.
local function finishSlots(o)
	for name in pairs(o.live) do
		if not o.now[name] then
			local d = o.d[name]
			if d then
				d.Visible = false
			end
		end
	end
	o.live, o.now = o.now, o.live
	for k in pairs(o.now) do
		o.now[k] = nil
	end
end

-- Text centered on x with its top at y, optionally over a translucent black plate (Text Background).
local function setText(o, name, text, x, y, color, esp)
	local t = getSlot(o, name, "Text", 6)
	if not t then
		return
	end
	t.Size = TEXT_SIZE
	t.Center = true
	t.Outline = esp.outline
	t.Color = color
	t.Text = text
	t.Position = Vector2.new(x, y)
	show(o, name)
	if esp.textBackground then
		local bg = getSlot(o, name .. "Bg", "Square", 5)
		if bg then
			local okb, bounds = pcall(function()
				return t.TextBounds
			end)
			local w = (okb and bounds and bounds.X or #text * 7) + 6
			bg.Filled = true
			bg.Color = BLACK
			bg.Transparency = 0.5
			bg.Position = Vector2.new(x - w / 2, y - 1)
			bg.Size = Vector2.new(w, TEXT_SIZE + 2)
			show(o, name .. "Bg")
		end
	end
end

local function setLine(o, name, a, b, color, z)
	local l = getSlot(o, name, "Line", z)
	if l then
		l.From = a
		l.To = b
		l.Color = color
		l.Thickness = 1
		show(o, name)
	end
end

-- Profile Picture: the avatar headshot, downloaded once per player. Needs HttpGet and a Drawing "Image" that takes raw PNG bytes in
-- Data; neither is verified on your executor. A failed download is retried after PFP_RETRY_SECONDS.
local function profileImage(userId)
	local e = imageCache[userId]
	if e and e.state == "ready" then
		return e.data
	end
	if e and (e.state == "loading" or os.clock() - e.at < PFP_RETRY_SECONDS) then
		return nil
	end
	if imageInFlight >= PFP_MAX_IN_FLIGHT then
		return nil
	end
	e = { state = "loading", at = os.clock() }
	imageCache[userId] = e
	imageInFlight = imageInFlight + 1
	task.spawn(function()
		local ok, data = pcall(function()
			local decoded = HttpService:JSONDecode(game:HttpGet(PFP_URL .. tostring(userId)))
			local item = type(decoded) == "table" and type(decoded.data) == "table" and decoded.data[1]
			if type(item) ~= "table" or item.state ~= "Completed" or type(item.imageUrl) ~= "string" then
				error("thumbnail not ready")
			end
			return game:HttpGet(item.imageUrl)
		end)
		imageInFlight = imageInFlight - 1
		e.at = os.clock()
		if ok and type(data) == "string" and #data > 0 then
			e.state, e.data = "ready", data
		else
			e.state = "failed"
		end
	end)
	return nil
end

-- Skeleton: bones run between the real joints of the rig (its Motor6D), so they follow the avatar's pose instead of the part centers.
-- A joint's world position is Part1.CFrame * Motor6D.C1. Limb ends are the far end of the limb part along its local Y axis.
-- Standard joint names only: R15 (Neck, Waist, Left/RightShoulder, Elbow, Wrist, Hip, Knee, Ankle) and R6 (Neck, "Left Shoulder", "Left Hip"...).
local SKELETON = { motors = setmetatable({}, { __mode = "k" }) }

function SKELETON.motorsOf(model)
	local c = SKELETON.motors[model]
	local now = os.clock()
	-- A rig that has no Neck yet may still be loading: scan it again at most once a second.
	if c == nil or (c.map.Neck == nil and now - c.at > 1) then
		local map = {}
		for _, d in ipairs(model:GetDescendants()) do
			if d:IsA("Motor6D") then
				map[d.Name] = d
			end
		end
		c = { map = map, at = now }
		SKELETON.motors[model] = c
	end
	return c.map
end

function SKELETON.joint(map, name)
	local m = map[name]
	if m and m.Parent then
		local p1 = m.Part1
		if p1 and p1:IsA("BasePart") then
			return (p1.CFrame * m.C1).Position
		end
	end
	return nil
end

function SKELETON.tip(model, partName)
	local p = model:FindFirstChild(partName)
	if p and p:IsA("BasePart") then
		return p.CFrame:PointToWorldSpace(Vector3.new(0, -p.Size.Y / 2, 0))
	end
	return nil
end

-- Returns a list of { worldPointA, worldPointB }; a bone with a missing end is left out.
function SKELETON.bones(model, map, r15)
	local out = {}
	local function bone(a, b)
		if a and b then
			out[#out + 1] = { a, b }
		end
	end
	local head = model:FindFirstChild("Head")
	local headPos = head and head:IsA("BasePart") and head.Position or nil
	local neck = SKELETON.joint(map, "Neck")
	if r15 then
		local waist = SKELETON.joint(map, "Waist")
		bone(headPos, neck)
		bone(neck, waist)
		for _, side in ipairs({ "Left", "Right" }) do
			local sh = SKELETON.joint(map, side .. "Shoulder")
			local el = SKELETON.joint(map, side .. "Elbow")
			local wr = SKELETON.joint(map, side .. "Wrist")
			bone(neck, sh)
			bone(sh, el)
			bone(el, wr)
			bone(wr, SKELETON.tip(model, side .. "Hand"))
			local hip = SKELETON.joint(map, side .. "Hip")
			local kn = SKELETON.joint(map, side .. "Knee")
			local an = SKELETON.joint(map, side .. "Ankle")
			bone(waist, hip)
			bone(hip, kn)
			bone(kn, an)
			bone(an, SKELETON.tip(model, side .. "Foot"))
		end
	else
		local pelvis = SKELETON.tip(model, "Torso")
		bone(headPos, neck)
		bone(neck, pelvis)
		for _, side in ipairs({ "Left", "Right" }) do
			local sh = SKELETON.joint(map, side .. " Shoulder")
			bone(neck, sh)
			bone(sh, SKELETON.tip(model, side .. " Arm"))
			local hip = SKELETON.joint(map, side .. " Hip")
			bone(pelvis, hip)
			bone(hip, SKELETON.tip(model, side .. " Leg"))
		end
	end
	return out
end

local function drawSkeleton(o, ent, color)
	local model = ent.model
	local r15 = model:FindFirstChild("UpperTorso") ~= nil
	local list = SKELETON.bones(model, SKELETON.motorsOf(model), r15)
	for i, pair in ipairs(list) do
		local va = Camera:WorldToViewportPoint(pair[1])
		local vb = Camera:WorldToViewportPoint(pair[2])
		if va.Z > 0 and vb.Z > 0 then
			setLine(o, "bone" .. i, Vector2.new(va.X, va.Y), Vector2.new(vb.X, vb.Y), color, 4)
		end
	end
end

local function drawEntityVisuals(ent, cfg, dist)
	local v = cfg.visual
	local esp = v.esp
	local ind = v.indicators
	local hp = v.health
	local bx, by, bw, bh, studs = entityRect(ent)
	if not bx then
		return false
	end
	local o = visualFor(ent.model)
	local visible = esp.visibleCheck.enabled and cachedVisible(ent) or false
	local cx = bx + bw / 2
	local pos, size = Vector2.new(bx, by), Vector2.new(bw, bh)

	if v.box.enabled then
		local color = elementColor(ent, v.box.color, esp, visible)
		if esp.glow then
			local g = getSlot(o, "boxGlow", "Square", 1)
			if g then
				g.Filled = false
				g.Thickness = 1 + BOX_GLOW_EXTRA_THICKNESS
				g.Color = color
				g.Transparency = BOX_GLOW_TRANSPARENCY
				g.Position, g.Size = pos, size
				show(o, "boxGlow")
			end
		end
		if v.box.fill then
			local f = getSlot(o, "boxFill", "Square", 2)
			if f then
				f.Filled = true
				f.Color = hexColor(v.box.fillColor)
				f.Transparency = v.box.fillOpacity
				f.Position, f.Size = pos, size
				show(o, "boxFill")
			end
		end
		if esp.outline then
			local ol = getSlot(o, "boxOutline", "Square", 3)
			if ol then
				ol.Filled = false
				ol.Thickness = 3
				ol.Color = BLACK
				ol.Position, ol.Size = pos, size
				show(o, "boxOutline")
			end
		end
		local b = getSlot(o, "box", "Square", 4)
		if b then
			b.Filled = false
			b.Thickness = 1
			b.Color = color
			b.Position, b.Size = pos, size
			show(o, "box")
		end
	end

	local frac = healthFraction(ent.hum.Health, ent.hum.MaxHealth)
	local healthColor = hexColor(hp.healthBar.color)
	if hp.healthBased then
		healthColor = Color3.new(healthRgb(frac, healthColor.R, healthColor.G, healthColor.B))
	end
	if hp.healthBar.enabled then
		local x = bx - HEALTH_BAR_GAP - HEALTH_BAR_WIDTH
		local back = getSlot(o, "hpBack", "Square", 3)
		if back then
			back.Filled = true
			back.Color = BLACK
			back.Transparency = 0.6
			back.Position = Vector2.new(x - 1, by - 1)
			back.Size = Vector2.new(HEALTH_BAR_WIDTH + 2, bh + 2)
			show(o, "hpBack")
		end
		local fillH = bh * frac
		if fillH >= 1 then
			local fill = getSlot(o, "hpFill", "Square", 4)
			if fill then
				fill.Filled = true
				fill.Color = healthColor
				fill.Position = Vector2.new(x, by + bh - fillH)
				fill.Size = Vector2.new(HEALTH_BAR_WIDTH, fillH)
				show(o, "hpFill")
			end
		end
	end

	-- Lines above the box, nearest first: Name, then Health Text ("Above Name").
	local above = 0
	if v.name.enabled then
		above = above + 1
		setText(o, "name", ent.player.Name, cx, by - above * LINE_HEIGHT - 1, elementColor(ent, v.name.color, esp, visible), esp)
	end
	if hp.healthText and isFinite(ent.hum.Health) then
		above = above + 1
		setText(o, "hpText", tostring(math.floor(ent.hum.Health)), cx, by - above * LINE_HEIGHT - 1, healthColor, esp)
	end

	-- Lines under the box: Distance, then Equipped Item.
	local below = 0
	if ind.distance.enabled then
		setText(o, "dist", math.floor(dist) .. "m", cx, by + bh + 2 + below * LINE_HEIGHT, elementColor(ent, ind.distance.color, esp, visible), esp)
		below = below + 1
	end
	if ind.equippedItem.enabled then
		local tool = ent.model:FindFirstChildOfClass("Tool")
		if tool then
			setText(o, "item", tool.Name, cx, by + bh + 2 + below * LINE_HEIGHT, elementColor(ent, ind.equippedItem.color, esp, visible), esp)
			below = below + 1
		end
	end

	if ind.skeleton and ind.skeleton.enabled then
		drawSkeleton(o, ent, elementColor(ent, ind.skeleton.color, esp, visible))
	end

	if ind.headDot.enabled then
		local head = ent.model:FindFirstChild("Head")
		local radius = head and head:IsA("BasePart") and headRadius(head.Size.Y, studs, bh)
		if radius then
			local hv = Camera:WorldToViewportPoint(head.Position)
			if hv.Z > 0 then
				local center = Vector2.new(hv.X, hv.Y)
				local color = elementColor(ent, ind.headDot.color, esp, visible)
				if ind.headDotGlow then
					local g = getSlot(o, "headGlow", "Circle", 4)
					if g then
						g.Filled = true
						g.NumSides = 24
						g.Color = color
						g.Transparency = HEAD_GLOW_TRANSPARENCY
						g.Radius = radius * HEAD_GLOW_SCALE
						g.Position = center
						show(o, "headGlow")
					end
				end
				local dot = getSlot(o, "headDot", "Circle", 5)
				if dot then
					dot.Filled = true
					dot.NumSides = 24
					dot.Color = color
					dot.Radius = radius
					dot.Position = center
					show(o, "headDot")
				end
			end
		end
	end

	if v.tracer.enabled then
		setLine(o, "tracer", Vector2.new(Camera.ViewportSize.X / 2, 0), Vector2.new(cx, by + bh), elementColor(ent, v.tracer.color, esp, visible), 2)
	end

	if ind.profilePicture and caps.drawing then
		local data = profileImage(ent.player.UserId)
		if data then
			local img = getSlot(o, "pfp", "Image", 6)
			if img then
				if o.pfpData ~= data then
					local ok, err = pcall(function()
						img.Data = data
					end)
					if ok then
						o.pfpData = data
					else
						warnOnce("pfpData", "Profile Picture: this executor's Drawing Image rejected Data: " .. tostring(err))
					end
				end
				if o.pfpData == data then
					local px = math.min(math.max(bh * 0.22, 14), 48)
					img.Size = Vector2.new(px, px)
					img.Position = Vector2.new(bx - HEALTH_BAR_GAP - HEALTH_BAR_WIDTH - 4 - px, by)
					show(o, "pfp")
				end
			end
		end
	end

	finishSlots(o)
	return true
end

local function anyEntityVisual(v)
	local ind, h = v.indicators, v.health
	return v.box.enabled or v.name.enabled or v.tracer.enabled or h.healthBar.enabled or h.healthText
		or ind.distance.enabled or ind.equippedItem.enabled or (ind.skeleton and ind.skeleton.enabled) or ind.headDot.enabled or ind.profilePicture
end

local function stepEntityVisuals(cfg, keyOk)
	local v = cfg.visual
	local esp = v.esp
	local seen = {}
	if keyOk and anyEntityVisual(v) then
		local camPos = Camera.CFrame.Position
		for _, ent in ipairs(visualEntities(esp)) do
			local dist = (camPos - ent.root.Position).Magnitude
			if passesFilters(ent, esp, dist) and drawEntityVisuals(ent, cfg, dist) then
				seen[ent.model] = true
			end
		end
	end
	for model, o in pairs(visObjects) do
		if not seen[model] then
			finishSlots(o)
			if not model.Parent then
				removeVisual(model)
			end
		end
	end
end

-- Chams: one Highlight per player, always on top, parented to gethui() or CoreGui. Roblox renders at most 31 Highlights at a time.
local function newHighlight(model)
	local ok, h = pcall(Instance.new, "Highlight")
	if not ok or not h then
		warnOnce("highlight", "Instance.new('Highlight') failed: " .. tostring(h))
		return nil
	end
	h.Adornee = model
	local parent
	if isFn(gethui) then
		local okUi, ui = pcall(gethui)
		parent = okUi and ui or nil
	end
	parent = parent or game:GetService("CoreGui")
	if not pcall(function()
		h.Parent = parent
	end) then
		if not pcall(function()
			h.Parent = model
		end) then
			pcall(function()
				h:Destroy()
			end)
			warnOnce("highlightParent", "Chams: could not parent a Highlight to gethui(), CoreGui or the character")
			return nil
		end
		warnOnce("highlightParent", "Chams: gethui() / CoreGui refused the Highlight; it sits inside the character (the game can see it)")
	end
	return h
end

local function applyChams(h, c)
	h.FillColor = hexColor(c.fillColor)
	h.FillTransparency = c.filled and (1 - c.fillOpacity) or 1
	h.OutlineColor = hexColor(c.outlineColor)
	h.OutlineTransparency = 0
	h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
end

local function stepChams(cfg, keyOk)
	local c = cfg.visual.chams
	if not (c.enabled and keyOk) then
		for model in pairs(chamObjects) do
			removeCham(model)
		end
		return
	end
	local esp = cfg.visual.esp
	local camPos = Camera.CFrame.Position
	local seen = {}
	for _, ent in ipairs(visualEntities(esp)) do
		seen[ent.model] = true
		local h = chamObjects[ent.model]
		if h == nil then
			h = newHighlight(ent.model) or false
			chamObjects[ent.model] = h
		end
		if h then
			if chamApplied[h] ~= state.version then
				applyChams(h, c)
				chamApplied[h] = state.version
			end
			local on = passesFilters(ent, esp, (camPos - ent.root.Position).Magnitude)
			if h.Enabled ~= on then
				h.Enabled = on
			end
		end
	end
	for model in pairs(chamObjects) do
		if not seen[model] or not model.Parent then
			removeCham(model)
		end
	end
end


local function stepVisuals()
	local cfg = state.cfg
	local esp = cfg.visual.esp
	local keyOk = not esp.activation.enabled or isActive("esp", esp.activation.settings)
	guard("chams", stepChams, cfg, keyOk)
	if not caps.drawing then
		return
	end

	local seen = {}
	local color = colorFromHex(cfg.main.display.primaryColor)

	local espOn = esp.enabled and keyOk
	if espOn then
		local p = esp.urbanReload.players
		if p.enabled then
			for _, ent in ipairs(playerEntities()) do
				local shown = not (esp.teamCheck and sameTeam(ent))
					and drawEntity(ent, color, p.maxDistance, p.box, function(dist)
					local parts = {}
					parts[#parts + 1] = ent.player.Name
					if p.weapon then
						local tool = ent.model:FindFirstChildOfClass("Tool")
						parts[#parts + 1] = tool and tool.Name or "no tool"
					end
					if p.state then
						parts[#parts + 1] = ent.hum:GetState().Name
					end
					if p.distance then
						parts[#parts + 1] = math.floor(dist) .. "m"
					end
					return parts
				end)
				if shown then
					seen[ent.model] = true
				end
			end
		end

		local n = esp.urbanReload.npcs
		if n.enabled then
			local now = os.clock()
			if now - lastNpcScan > NPC_SCAN_SECONDS then
				lastNpcScan = now
				scanNpcs()
			end
			for _, ent in ipairs(npcList) do
				if ent.hum.Parent and ent.hum.Health > 0 and ent.root.Parent then
					local shown = drawEntity(ent, color, n.maxDistance, n.box, function()
						local parts = { ent.model.Name }
						if n.health then
							parts[#parts + 1] = math.floor(ent.hum.Health) .. "/" .. math.floor(ent.hum.MaxHealth)
						end
						return parts
					end)
					if shown then
						seen[ent.model] = true
					end
				end
			end
		end
	end

	for model, o in pairs(espObjects) do
		if not seen[model] then
			o.box.Visible = false
			o.text.Visible = false
			if not model.Parent then
				removeEsp(model)
			end
		end
	end

	guard("entityVisuals", stepEntityVisuals, cfg, keyOk)
	stepFovCircles(cfg)
	stepTargetHighlight(cfg)

	-- display title: position is read as percent of the viewport
	local d = cfg.main.display
	if d.enabled then
		if not hud then
			hud = Drawing.new("Text")
			hud.Size = 16
			hud.Outline = true
		end
		local vp = Camera.ViewportSize
		hud.Color = color
		hud.Text = d.title
		hud.Position = Vector2.new(vp.X * d.position.x / 100, vp.Y * d.position.y / 100)
		hud.Visible = true
	elseif hud then
		hud.Visible = false
	end
end

-- ---------------------------------------------------------------- gating report

local function computeGated(cfg)
	local list = {}
	local function add(msg)
		list[#list + 1] = msg
	end

	local c = cfg.combat
	if c.triggerBot.enabled and not caps.click then
		add("TriggerBot: executor lacks mouse1click")
	end
	if c.triggerBot.enabled and caps.click and not caps.press and (c.triggerBot.releaseMs or 0) > 0 then
		add("TriggerBot: executor lacks mouse1press / mouse1release; Release (ms) is ignored and a plain click is sent")
	end
	if c.triggerBot.enabled and (c.triggerBot.hitboxMul or 1) > 1 then
		add("TriggerBot (Hitbox Mul above 1): the cursor ray (Camera:ViewportPointToRay at GetMouseLocation) is tested against each enemy part's box scaled by the multiplier, parts that are direct children of the character only; a solid part in front blocks it. Unverified in-game")
	end
	if c.triggerBot.enabled and c.triggerBot.teamCheck then
		add("TriggerBot Team Check: compares Player.Team; in a game without teams nobody counts as a teammate")
	end
	if c.triggerBot.enabled and ((c.triggerBot.delayMs or 0) > 0 or (c.triggerBot.releaseMs or 0) > 0) then
		add("TriggerBot Delay / Release: checked once per Heartbeat frame, so the resolution is one frame (about 16 ms at 60 FPS), not 1 ms")
	end
	if c.aimbot.enabled and c.aimbot.method == "Mouse" and not caps.moveRel then
		add("Aimbot (Mouse): executor lacks mousemoverel")
	end
	if c.aimbot.enabled and c.aimbot.teamCheck then
		add("Aimbot Team Check: compares Player.Team; in a game without teams nobody counts as a teammate")
	end
	local sideUsed = false
	local function walk(t)
		for k, v in pairs(t) do
			if type(v) == "table" then
				walk(v)
			elseif (k == "key" or k == "targetKey") and SIDE_BUTTON_VK[v] then
				sideUsed = true
			end
		end
	end
	walk(cfg)
	if sideUsed and not caps.sideButtons then
		add("Mouse side buttons (MouseButton4 / MouseButton5): executor lacks a working iskeypressed; those binds never fire")
	elseif sideUsed then
		add("Mouse side buttons: read through iskeypressed with virtual-key codes 0x05 / 0x06; confirm in-game that this executor accepts them")
	end
	local v = cfg.visual
	local fovDrawn = (c.aimbot.enabled and c.aimbot.fov.enabled) or (c.triggerBot.enabled and c.triggerBot.fov.enabled)
	if (v.esp.enabled or cfg.main.display.enabled or fovDrawn or v.targetHighlight.enabled or anyEntityVisual(v)) and not caps.drawing then
		add("ESP/Display/FOV circle/TargetHighlight/Box/Name/Indicators/Health/Tracer: executor lacks the Drawing library")
	end

	local ind = v.indicators
	local entityOn = anyEntityVisual(v) or v.chams.enabled
	if entityOn and v.esp.activation.enabled then
		add("Visual (Box, Name, Indicators, Health, Tracer, Chams): ESP 'Use a key' is on, so the ESP key gates all of them")
	end
	if entityOn and v.esp.teamCheck then
		add("Visual Team Check: compares Player.Team; in a game without teams nobody counts as a teammate")
	end
	if entityOn and v.esp.renderDistance <= 0 then
		add("Visual Render Distance 0 is read as no limit")
	end
	if entityOn and v.esp.textGradient then
		add("ESP Text Gradient: Drawing text cannot be gradient-filled; not implemented")
	end
	if anyEntityVisual(v) then
		add("Visual Box / Name / Indicators / Health / Tracer: box height is fitted to the character's body parts and its width is 0.55 of the height (upright characters); Visible Check colors by a camera ray (visible / hidden colors), then Team Based Color, then each element's own color; Glow is a wider translucent ring; Health Based goes from red to the bar color; Distance is in studs. Unverified in-game")
	end
	if ind.skeleton and ind.skeleton.enabled then
		add("Skeleton: bones join the rig's Motor6D joints (standard R15 / R6 names) and the far end of each hand, foot, arm and leg part; a custom rig without those joints draws partially or not at all. Unverified in-game")
	end
	if ind.profilePicture then
		add("Profile Picture: needs HttpGet to thumbnails.roblox.com and a Drawing 'Image' that accepts PNG bytes in Data; unverified on your executor")
	end
	if v.chams.enabled then
		add("Chams: one Highlight per player (Roblox renders at most 31 at once), always on top, parented to gethui() or CoreGui; Mode Default and Rendering Type Static are read as fixed colors with no animation. Unverified in-game")
	end

	local m = cfg.main
	for _, set in ipairs({ { "Checks", m.checks }, { "Feature Checks", m.featureChecks } }) do
		local s = set[2]
		for _, k in ipairs({ "knocked", "selfKnocked", "crew" }) do
			if s[k] then
				add(set[1] .. "." .. k .. ": needs this game's knocked/crew data (not implemented)")
			end
		end
		for k, v in pairs(s.urbanReload) do
			if v then
				add(set[1] .. ".urbanReload." .. k .. ": game-specific (not implemented)")
			end
		end
	end

	local ch = cfg.character
	if ch.walkSpeed.enabled and (ch.walkSpeed.ramp.enabled) then
		add("WalkSpeed.ramp: meaning unknown (not implemented)")
	end
	if ch.walkSpeed.enabled or ch.jumpPower.enabled then
		add("WalkSpeed/JumpPower: only the 'normal' value is used; shooting/reloading states are not detected")
	end
	local mv = ch.movement
	if mv.speed.enabled and ch.walkSpeed.enabled then
		add("Movement.Speed and Walk Speed are both on: their speeds stack")
	end
	if mv.jump.enabled and ch.jumpPower.enabled then
		add("Movement.Jump and Jump Power are both on: they write the same Humanoid value")
	end
	if mv.noClip.enabled or mv.infJump.enabled or mv.clickTp.enabled or mv.speed.enabled or mv.flight.enabled or mv.jump.enabled or mv.float.enabled then
		add("Movement: Speed / Fly Amount (multiplier of WalkSpeed), Flight keys (W A S D, Space, LeftShift), Float Height (studs from the floor to HumanoidRootPart) and Click TP (cursor ray) are interpreted as documented in the README; verify in-game")
	end
	if ch.wallJump.enabled then
		add("WallJump: not implemented")
	end
	if ch.macro.enabled then
		add("Macro: action unknown (not implemented)")
	end
	if ch.avatarChanger.enabled then
		add("AvatarChanger: not implemented")
	end

	local w = cfg.weapon
	if w.spreadModifier.enabled then
		add("SpreadModifier: needs this game's weapon values (not implemented)")
	end
	if w.delayModifier.enabled then
		add("DelayModifier: needs this game's weapon values (not implemented)")
	end
	if w.damageOverrider.enabled then
		add("DamageOverrider: needs this game's weapon values (not implemented)")
	end
	if w.skinModifier.enabled then
		add("SkinModifier: needs this game's skin data (not implemented)")
	end
	if w.misc.rageMode or w.misc.wallBang or w.misc.future.enabled then
		add("Weapon.Misc: game-specific (not implemented)")
	end
	for hood, set in pairs(w.misc.gameSpecific) do
		for k, v in pairs(set) do
			if v then
				add("Weapon.Misc." .. hood .. "." .. k .. ": game-specific (not implemented)")
			end
		end
	end

	local u = cfg.utilities
	if u.utilities.antiStomp then
		add("AntiStomp: game-specific (not implemented)")
	end
	if u.inventorySorter.enabled then
		add("InventorySorter: game-specific (not implemented)")
	end
	if u.reportSystem.enabled then
		add("ReportSystem: game-specific (not implemented)")
	end
	if u.streamproof and u.streamproof.enabled and STREAMPROOF.apply == nil then
		add("Streamproof: the executor call that hides the menu and the overlay from capture is not set (STREAMPROOF.apply); nothing is hidden")
	end
	if cfg.combat.triggerBot.enabled or cfg.combat.aimbot.enabled then
		add("Prediction (velocity / division), Smoothness (1 / value per axis, Aimbot), FOV glow/fill/style, closestPoint.scale: interpreted as documented in the README; verify in-game")
	end
	return list
end

-- ---------------------------------------------------------------- networking

local function httpGet(url)
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok then
		return body
	end
	return nil
end

local function sendReport()
	if STANDALONE or not caps.request or not state.cfg then
		return
	end
	local payload = {
		version = state.version,
		placeId = game.PlaceId,
		capabilities = caps,
		gated = computeGated(state.cfg),
	}
	pcall(requestFn, {
		Url = PANEL_URL .. "/report?key=" .. PANEL_KEY,
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = HttpService:JSONEncode(payload),
	})
end

local restoreRageVisuals -- forward declaration: unload must restore local camera/lighting state

local function resetTransient()
	state.manualLock = nil
	state.current = nil
	releaseTrigger()
	trig.model, trig.since = nil, nil
	restoreAllHitboxes()
	restoreJump()
	restoreMovement()
end

local function pollOnce()
	local body = httpGet(PANEL_URL .. "/poll?key=" .. PANEL_KEY .. "&v=" .. tostring(state.version))
	if not body then
		return false
	end
	local ok, data = pcall(HttpService.JSONDecode, HttpService, body)
	if not ok or type(data) ~= "table" then
		return false
	end
	if data.unchanged then
		return true
	end
	if type(data.config) == "table" and type(data.version) == "number" then
		state.cfg = data.config
		state.version = data.version
		resetTransient()
		print("[panel] config applied: " .. tostring(data.name) .. " (v" .. data.version .. ")")
		sendReport()
	end
	return true
end

local function loadEmbedded()
	local ok, data = pcall(HttpService.JSONDecode, HttpService, EMBEDDED_CONFIG)
	if not ok or type(data) ~= "table" then
		warn("[panel] embedded config is not valid JSON: " .. tostring(data))
		return false
	end
	state.cfg = data
	state.version = 1
	resetTransient()
	print("[panel] embedded config applied")
	return true
end

-- ---------------------------------------------------------------- unload / main loops

local function unload(reason)
	if not state.live then
		return
	end
	state.live = false
	for _, c in ipairs(connections) do
		pcall(function()
			c:Disconnect()
		end)
	end
	restoreAllHitboxes()
	restoreJump()
	restoreMovement()
	pcall(restoreRageVisuals)
	removeAllEsp()
	releaseTrigger()
	for _, hook in ipairs(state.unloadHooks or {}) do
		pcall(hook)
	end
	genv.__PANEL_UNLOAD = nil
	warn("[panel] unloaded: " .. tostring(reason))
end

genv.__PANEL_UNLOAD = unload

-- One press of a key or button. hit(spec) says whether `spec` is the one that was pressed.
local function onPress(hit)
	if typing() or not state.cfg then
		return
	end
	for _, t in pairs(toggles) do
		if t.spec and hit(t.spec) then
			t.on = not t.on
		end
	end
	for _, c in pairs(clicks) do
		if c.spec and hit(c.spec) then
			c.at = os.clock()
		end
	end
	local sel = state.cfg.main.selection
	local lockSpec = parseKey(sel.targetKey)
	if sel.mode == "Manual" and lockSpec and hit(lockSpec) then
		if state.manualLock then
			state.manualLock = nil
		else
			guard("manualLock", function()
				state.manualLock = pickTarget(sel.fov, requireVisible())
			end)
		end
	end
	local pg = state.cfg.utilities.panicGround
	local panicSpec = parseKey(pg.key)
	if pg.enabled and panicSpec and hit(panicSpec) then
		unload("panic key")
	end
end

connections[#connections + 1] = UserInputService.InputBegan:Connect(function(input)
	onPress(function(spec)
		return matches(spec, input)
	end)
end)

-- Side buttons 4 / 5 produce no input event in Roblox: their presses are found by polling and reported through the same onPress.
local sidePrev = {}

local function pollSideButtons()
	if not caps.sideButtons then
		return
	end
	for _, vk in pairs(SIDE_BUTTON_VK) do
		local down = vkDown(vk)
		if down and not sidePrev[vk] then
			onPress(function(spec)
				return spec.vk == vk
			end)
		end
		sidePrev[vk] = down
	end
end

-- ---------------------------------------------------------------- local RAGE visuals (camera / lighting only)
local rageOriginal = nil
local function captureRageOriginal()
	if rageOriginal then return end
	rageOriginal = {
		cameraMode = LocalPlayer.CameraMode,
		minZoom = LocalPlayer.CameraMinZoomDistance,
		maxZoom = LocalPlayer.CameraMaxZoomDistance,
		fieldOfView = (Workspace.CurrentCamera and Workspace.CurrentCamera.FieldOfView) or 70,
		brightness = Lighting.Brightness,
		clockTime = Lighting.ClockTime,
		globalShadows = Lighting.GlobalShadows,
	}
end

restoreRageVisuals = function()
	if not rageOriginal then return end
	pcall(function() LocalPlayer.CameraMode = rageOriginal.cameraMode end)
	pcall(function() LocalPlayer.CameraMinZoomDistance = rageOriginal.minZoom end)
	pcall(function() LocalPlayer.CameraMaxZoomDistance = rageOriginal.maxZoom end)
	pcall(function()
		local cam = Workspace.CurrentCamera
		if cam then cam.FieldOfView = rageOriginal.fieldOfView end
	end)
	pcall(function() Lighting.Brightness = rageOriginal.brightness end)
	pcall(function() Lighting.ClockTime = rageOriginal.clockTime end)
	pcall(function() Lighting.GlobalShadows = rageOriginal.globalShadows end)
	rageOriginal = nil
end

local function stepRageVisuals()
	local cfg = state.cfg and state.cfg.rage
	if type(cfg) ~= "table" then return end
	local third = cfg.thirdPerson or {}
	local first = cfg.firstPersonFov or {}
	local world = cfg.worldCamera or {}
	local cameraEnabled = third.enabled == true or first.enabled == true
	if cameraEnabled or world.enabled then captureRageOriginal() end
	if third.enabled then
		pcall(function() LocalPlayer.CameraMode = Enum.CameraMode.Classic end)
		local distance = math.max(6, math.min(30, tonumber(third.distance) or 12))
		pcall(function() LocalPlayer.CameraMinZoomDistance = distance end)
		pcall(function() LocalPlayer.CameraMaxZoomDistance = distance end)
		pcall(function()
			local cam = Workspace.CurrentCamera
			if cam then cam.FieldOfView = math.max(50, math.min(120, tonumber(third.fieldOfView) or 90)) end
		end)
	elseif first.enabled then
		pcall(function() LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson end)
		pcall(function() LocalPlayer.CameraMinZoomDistance = 0.5 end)
		pcall(function() LocalPlayer.CameraMaxZoomDistance = 0.5 end)
		pcall(function()
			local cam = Workspace.CurrentCamera
			if cam then cam.FieldOfView = math.max(50, math.min(120, tonumber(first.fieldOfView) or 110)) end
		end)
	elseif rageOriginal then
		pcall(function() LocalPlayer.CameraMode = rageOriginal.cameraMode end)
		pcall(function() LocalPlayer.CameraMinZoomDistance = rageOriginal.minZoom end)
		pcall(function() LocalPlayer.CameraMaxZoomDistance = rageOriginal.maxZoom end)
		pcall(function() if Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView = rageOriginal.fieldOfView end end)
	end
	if world.enabled then
		pcall(function() Lighting.Brightness = math.max(0, math.min(5, tonumber(world.brightness) or 2)) end)
		pcall(function() Lighting.ClockTime = math.max(0, math.min(24, tonumber(world.clockTime) or 14)) end)
		pcall(function() Lighting.GlobalShadows = world.globalShadows == true end)
	elseif rageOriginal then
		pcall(function() Lighting.Brightness = rageOriginal.brightness end)
		pcall(function() Lighting.ClockTime = rageOriginal.clockTime end)
		pcall(function() Lighting.GlobalShadows = rageOriginal.globalShadows end)
	end
	if not cameraEnabled and not world.enabled then rageOriginal = nil end
end

-- ---------------------------------------------------------------- local shot sound (cosmetic only)
local shotSoundObject = nil
local shotSoundAsset = nil
local shotSoundNames = {
    ["Tok1"] = "Tok1.ogg",
    ["pew"] = "pew.ogg",
    ["Glass1"] = "Glass1.ogg",
    ["aimbooster_hit"] = "aimbooster_hit.ogg",
    ["Bass Drum"] = "Bass Drum.ogg",
    ["Tok3"] = "Tok3.ogg",
    ["Tok5"] = "Tok5.ogg",
    ["Tok7"] = "Tok7.ogg",
    ["Tok8"] = "Tok8.ogg",
    ["zeeqpop2"] = "zeeqpop2.ogg",
}

local function stopShotSound()
    if shotSoundObject then
        pcall(function() shotSoundObject:Stop() end)
        pcall(function() shotSoundObject:Destroy() end)
        shotSoundObject = nil
    end
    shotSoundAsset = nil
end

local function playLocalShotSound()
    local cfg = state.cfg and state.cfg.rage and state.cfg.rage.shotSound
    if type(cfg) ~= "table" or cfg.enabled ~= true then return end
    local filename = shotSoundNames[tostring(cfg.selected or "Tok1")]
    if not filename then return end

    local assetGetter = getcustomasset or getsynasset
    if type(assetGetter) ~= "function" then
        if not state.shotSoundWarned then
            state.shotSoundWarned = true
            warn("[panel] shot sound: executor must support getcustomasset/getsynasset")
        end
        return
    end

    local localPath = "sounds/" .. filename
    if shotSoundAsset ~= localPath or not shotSoundObject then
        stopShotSound()
        local ok, assetId = pcall(assetGetter, localPath)
        if not ok or type(assetId) ~= "string" then
            if not state.shotSoundWarned then
                state.shotSoundWarned = true
                warn("[panel] shot sound: cannot load " .. localPath .. "; keep the sounds folder beside the script")
            end
            return
        end
        local SoundService = game:GetService("SoundService")
        shotSoundObject = Instance.new("Sound")
        shotSoundObject.Name = "StandaloneLocalShotSound"
        shotSoundObject.SoundId = assetId
        shotSoundObject.Parent = SoundService
        shotSoundAsset = localPath
    end

    pcall(function()
        shotSoundObject.Volume = math.max(0, math.min(1, tonumber(cfg.volume) or 0.7))
        shotSoundObject:Stop()
        shotSoundObject.TimePosition = 0
        shotSoundObject:Play()
    end)
end

connections[#connections + 1] = UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or not state.live then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        playLocalShotSound()
    end
end)

state.unloadHooks = state.unloadHooks or {}
state.unloadHooks[#state.unloadHooks + 1] = stopShotSound

connections[#connections + 1] = RunService.RenderStepped:Connect(function()
	if not state.live or not state.cfg then
		return
	end
	Camera = Workspace.CurrentCamera
	if not Camera then
		return
	end
	guard("aimbot", stepAimbot)
	guard("visuals", stepVisuals)
	guard("rageVisuals", stepRageVisuals)
end)

connections[#connections + 1] = RunService.Heartbeat:Connect(function(dt)
	if not state.live or not state.cfg or not Camera then
		return
	end
	guard("sideButtons", pollSideButtons)
	guard("triggerBot", stepTriggerBot)
	guard("hitbox", stepHitbox)
	guard("character", stepCharacter, dt)
	guard("movement", stepMovement)
end)

-- No-Clip has to run before the physics step, because the humanoid resets CanCollide on every step.
connections[#connections + 1] = RunService.Stepped:Connect(function()
	if not state.live or not state.cfg then
		return
	end
	guard("noClip", stepNoClip)
end)

connections[#connections + 1] = UserInputService.JumpRequest:Connect(function()
	guard("infJump", onJumpRequest)
end)

-- Click TP: a left click that no GUI took, while its key is active.
connections[#connections + 1] = UserInputService.InputBegan:Connect(function(input, processed)
	if processed or input.UserInputType ~= Enum.UserInputType.MouseButton1 then
		return
	end
	guard("clickTp", clickTp)
end)

if STANDALONE then
	if loadEmbedded() then
		guard("menu", function()
			local createMenu = (function()
-- In-game menu for the standalone build. This file is not run on its own: tools/build-standalone.js puts it into client/main.lua
-- at the menu marker comment, with the UI spec (tools/ui-spec.js, made from web/basic.js + server/config.js) filled in.
-- It is the Basic view of the web editor drawn with Roblox Instances: same tabs, panels, sub-tabs, labels, sliders, key buttons and color pickers.
-- It edits state.cfg in place; the features of main.lua read state.cfg every frame, so changes are live.
-- Plain Lua 5.1 syntax (no Luau-only syntax) so it parses in any executor.

local SPEC_JSON = [==[{"tabs":[{"id":"combat","label":"Combat","columns":[[{"path":"combat.aimbot","title":"Aimbot","subtabs":[{"name":"Aimbot","rows":[{"k":"check","path":"combat.aimbot.enabled","label":"On","sw":[]},{"k":"enum","path":"combat.aimbot.method","label":"Method","options":["Camera","Mouse"]},{"k":"enum","path":"combat.aimbot.hitLocation.part","label":"Aim at","options":["Head","Body","Left Leg","Right Leg","Left Arm","Right Arm","Closest Part"],"help":"Closest Part picks, every time, the body part nearest to your cursor (head, torso, arms or legs)."},{"k":"check","path":"combat.aimbot.teamCheck","label":"Team Check","sw":[],"help":"Skips your teammates (Player.Team) when the aimbot picks a target. In a game without teams nobody counts as a teammate."},{"k":"check","path":"combat.aimbot.activation.enabled","label":"Use a key","sw":[]},{"k":"bind","path":"combat.aimbot.activation.settings","label":"Key"}],"hint":"Pulls your aim toward the target. Use a key off means always on."},{"name":"Prediction","rows":[{"k":"check","path":"combat.aimbot.prediction.enabled","label":"Enabled","sw":[],"help":"Aims ahead of a moving target: the target velocity divided by X (horizontal) and Y (vertical) is added to the aim point. A bigger number predicts less."},{"k":"slider","path":"combat.aimbot.prediction.settings.x","label":"X (Division)","min":1,"max":20,"step":0.01},{"k":"slider","path":"combat.aimbot.prediction.settings.y","label":"Y (Division)","min":1,"max":20,"step":0.01}]},{"name":"Smoothness","rows":[{"k":"check","path":"combat.aimbot.smoothness.enabled","label":"Enabled","sw":[]},{"k":"slider","path":"combat.aimbot.smoothness.x","label":"Smoothness X","min":1,"max":20,"step":0.1},{"k":"slider","path":"combat.aimbot.smoothness.y","label":"Smoothness Y","min":1,"max":20,"step":0.1}]},{"name":"FOV","rows":[{"k":"check","path":"combat.aimbot.fov.enabled","label":"Enabled","sw":[{"path":"combat.aimbot.fov.color","label":"Color"},{"path":"combat.aimbot.fov.fillColor","label":"Fill color","op":"combat.aimbot.fov.fillOpacity"}]},{"k":"check","path":"combat.aimbot.fov.glow","label":"Glow","sw":[]},{"k":"check","path":"combat.aimbot.fov.filled","label":"Filled","sw":[]},{"k":"slider","path":"combat.aimbot.fov.size.x","label":"Size","min":1,"max":1000,"step":1},{"k":"enum","path":"combat.aimbot.fov.style","label":"Style","options":["Smooth"]}]}]},{"path":"combat.triggerBot","title":"Trigger Bot","hint":"Clicks for you while an enemy is under the cursor. Hitbox Mul 1.00 is the real hitbox; higher makes enemies easier to hit.","rows":[{"k":"check","path":"combat.triggerBot.enabled","label":"Enabled","sw":[]},{"k":"check","path":"combat.triggerBot.visibleCheck","label":"Visible Check","sw":[]},{"k":"check","path":"combat.triggerBot.teamCheck","label":"Team Check","sw":[]},{"k":"slider","path":"combat.triggerBot.hitboxMul","label":"Hitbox Mul","min":1,"max":5,"step":0.01},{"k":"slider","path":"combat.triggerBot.delayMs","label":"Delay (ms)","min":0,"max":500,"step":1},{"k":"slider","path":"combat.triggerBot.releaseMs","label":"Release (ms)","min":0,"max":500,"step":1},{"k":"slider","path":"combat.triggerBot.clickCooldown","label":"Seconds between clicks","min":0,"max":1,"step":0.01},{"k":"check","path":"combat.triggerBot.activation.enabled","label":"Use a key","sw":[]},{"k":"bind","path":"combat.triggerBot.activation.settings","label":"Key"}]},{"path":"combat.hitboxExpander","title":"Hitbox Expander","hint":"Makes enemy hitboxes bigger.","rows":[{"k":"check","path":"combat.hitboxExpander.enabled","label":"On","sw":[]},{"k":"check","path":"combat.hitboxExpander.targetOnly","label":"Only my target","sw":[]},{"k":"enum","path":"combat.hitboxExpander.type","label":"Mode","options":["Multiply","Set"]},{"k":"slider","path":"combat.hitboxExpander.size.x","label":"Size X","min":1,"max":50,"step":0.5},{"k":"slider","path":"combat.hitboxExpander.size.y","label":"Size Y","min":1,"max":50,"step":0.5},{"k":"slider","path":"combat.hitboxExpander.size.z","label":"Size Z","min":1,"max":50,"step":0.5},{"k":"check","path":"combat.hitboxExpander.activation.enabled","label":"Use a key","sw":[]},{"k":"bind","path":"combat.hitboxExpander.activation.settings","label":"Key"}]}]]},{"id":"character","label":"Movement","columns":[[{"path":"character.movement","title":"Movement","hint":"Speed Amount and Fly Amount multiply your walk speed: 1 is normal, 2 is double. Height is studs above the floor. Right-click a key to pick Hold / Toggle / Always / Click.","rows":[{"k":"check","path":"character.movement.noClip.enabled","label":"No-Clip","sw":[],"bind":"character.movement.noClip.activation"},{"k":"check","path":"character.movement.infJump.enabled","label":"Inf Jump","sw":[],"help":"Lets you jump again while you are in the air."},{"k":"check","path":"character.movement.clickTp.enabled","label":"Click TP","sw":[],"bind":"character.movement.clickTp.activation"},{"k":"check","path":"character.movement.speed.enabled","label":"Speed","sw":[],"bind":"character.movement.speed.activation"},{"k":"enum","path":"character.movement.speed.method","label":"Speed Method","options":["Velocity"]},{"k":"slider","path":"character.movement.speed.amount","label":"Speed Amount","min":1,"max":10,"step":0.1},{"k":"check","path":"character.movement.flight.enabled","label":"Flight","sw":[],"bind":"character.movement.flight.activation"},{"k":"enum","path":"character.movement.flight.method","label":"Fly Method","options":["Velocity"]},{"k":"slider","path":"character.movement.flight.amount","label":"Fly Amount","min":1,"max":10,"step":0.1},{"k":"check","path":"character.movement.jump.enabled","label":"Jump","sw":[],"tone":"warn"},{"k":"slider","path":"character.movement.jump.power","label":"Jump Power","min":0,"max":500,"step":1},{"k":"check","path":"character.movement.float.enabled","label":"Float","sw":[],"tone":"warn"},{"k":"slider","path":"character.movement.float.height","label":"Height","min":1,"max":20,"step":0.5}]}]]},{"id":"visual","label":"Visuals","columns":[[{"path":"visual.esp","title":"ESP","subtabs":[{"name":"ESP","rows":[{"k":"check","path":"visual.esp.enabled","label":"Enabled","sw":[]},{"k":"check","path":"visual.esp.activation.enabled","label":"Use a key","sw":[]},{"k":"bind","path":"visual.esp.activation.settings","label":"Key"},{"k":"check","path":"visual.esp.teamCheck","label":"Team Check","sw":[],"help":"Hides the ESP of your teammates (Player.Team): boxes, names, health, indicators, chams and player boxes. In a game without teams nobody counts as a teammate."},{"k":"check","path":"visual.esp.visibleCheck.enabled","label":"Visible Check","sw":[{"path":"visual.esp.visibleCheck.visibleColor","label":"Visible color"},{"path":"visual.esp.visibleCheck.hiddenColor","label":"Hidden color"}]},{"k":"check","path":"visual.esp.teamBasedColor","label":"Team Based Color","sw":[]},{"k":"check","path":"visual.esp.textGradient","label":"Text Gradient","sw":[]},{"k":"check","path":"visual.esp.textBackground","label":"Text Background","sw":[]},{"k":"check","path":"visual.esp.outline","label":"Outline","sw":[]},{"k":"check","path":"visual.esp.glow","label":"Glow","sw":[]},{"k":"check","path":"visual.esp.selfEsp","label":"Self ESP","sw":[]},{"k":"enum","path":"visual.esp.sizingType","label":"Sizing Type","options":["Bounding"]},{"k":"slider","path":"visual.esp.renderDistance","label":"Render Distance","min":0,"max":10000,"step":50},{"k":"check","path":"visual.esp.urbanReload.players.enabled","label":"Show players","sw":[]},{"k":"slider","path":"visual.esp.urbanReload.players.maxDistance","label":"Player max distance","min":50,"max":5000,"step":50},{"k":"check","path":"visual.esp.urbanReload.players.box","label":"Player boxes","sw":[]},{"k":"check","path":"visual.esp.urbanReload.players.distance","label":"Player distance","sw":[]},{"k":"check","path":"visual.esp.urbanReload.npcs.enabled","label":"Show NPCs","sw":[]},{"k":"slider","path":"visual.esp.urbanReload.npcs.maxDistance","label":"NPC max distance","min":50,"max":5000,"step":50},{"k":"check","path":"visual.esp.urbanReload.npcs.box","label":"NPC boxes","sw":[]}],"hint":"Draws boxes and names on players and NPCs."},{"name":"Crosshair","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."},{"name":"Misc","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."},{"name":"Flags","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."}]},{"path":"visual.box","title":"Box","rows":[{"k":"check","path":"visual.box.enabled","label":"Enabled","sw":[{"path":"visual.box.color","label":"Box color"},{"path":"visual.box.fillColor","label":"Fill color","op":"visual.box.fillOpacity"}]},{"k":"check","path":"visual.box.fill","label":"Fill Box","sw":[]},{"k":"enum","path":"visual.box.type","label":"Box Type","options":["2D"]}]},{"path":"visual.name","title":"Name","rows":[{"k":"check","path":"visual.name.enabled","label":"Enabled","sw":[{"path":"visual.name.color","label":"Name color"}]},{"k":"enum","path":"visual.name.type","label":"Type","options":["Name"]}]},{"path":"visual.fovCircle","title":"FOV Circle","hint":"Line thickness of every FOV circle. Each circle is turned on in the FOV tab of its feature.","rows":[{"k":"slider","path":"visual.fovCircle.thickness","label":"Line thickness","min":1,"max":10,"step":1}]},{"path":"visual.targetHighlight","title":"Target Highlight","hint":"Marks the target you are aiming at.","rows":[{"k":"check","path":"visual.targetHighlight.enabled","label":"On","sw":[{"path":"visual.targetHighlight.color","label":"Color","op":"visual.targetHighlight.opacity"}]},{"k":"check","path":"visual.targetHighlight.box","label":"Box","sw":[]},{"k":"check","path":"visual.targetHighlight.name","label":"Name","sw":[]}]}],[{"path":"visual.indicators","title":"Indicators","subtabs":[{"name":"Indicators","rows":[{"k":"check","path":"visual.indicators.distance.enabled","label":"Distance","sw":[{"path":"visual.indicators.distance.color","label":"Distance color"}]},{"k":"check","path":"visual.indicators.equippedItem.enabled","label":"Equipped Item","sw":[{"path":"visual.indicators.equippedItem.color","label":"Equipped item color"}]},{"k":"check","path":"visual.indicators.skeleton.enabled","label":"Skeleton","sw":[{"path":"visual.indicators.skeleton.color","label":"Skeleton color"}]},{"k":"check","path":"visual.indicators.headDot.enabled","label":"Head Dot","sw":[{"path":"visual.indicators.headDot.color","label":"Head dot color"}]},{"k":"check","path":"visual.indicators.headDotGlow","label":"Head Dot Glow","sw":[]},{"k":"check","path":"visual.indicators.profilePicture","label":"Profile Picture","sw":[]}]},{"name":"OOF Arrow","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."},{"name":"Radar","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."}]},{"path":"visual.health","title":"Health","rows":[{"k":"check","path":"visual.health.healthBar.enabled","label":"Health Bar","sw":[{"path":"visual.health.healthBar.color","label":"Health bar color"}]},{"k":"check","path":"visual.health.healthBased","label":"Health Based","sw":[]},{"k":"check","path":"visual.health.healthText","label":"Health Text","sw":[]},{"k":"enum","path":"visual.health.textPos","label":"Text Pos","options":["Above Name"]}]},{"path":"visual.chams","title":"Chams","rows":[{"k":"enum","path":"visual.chams.mode","label":"Mode","options":["Default"]},{"k":"check","path":"visual.chams.enabled","label":"Enabled","sw":[{"path":"visual.chams.fillColor","label":"Fill color","op":"visual.chams.fillOpacity"},{"path":"visual.chams.outlineColor","label":"Outline color"}]},{"k":"check","path":"visual.chams.filled","label":"Filled","sw":[]},{"k":"enum","path":"visual.chams.renderingType","label":"Rendering Type","options":["Static"]}]},{"path":"visual.tracer","title":"Tracer","rows":[{"k":"check","path":"visual.tracer.enabled","label":"Enabled","sw":[{"path":"visual.tracer.color","label":"Tracer color"}]},{"k":"enum","path":"visual.tracer.origin","label":"Origin","options":["Top"]}]}]]},{"id":"utilities","label":"Safety","columns":[[{"path":"utilities.panicGround","title":"Panic Key","hint":"Press the key to unload the script.","rows":[{"k":"check","path":"utilities.panicGround.enabled","label":"On","sw":[]},{"k":"key","path":"utilities.panicGround.key","label":"Key"}]},{"path":"utilities.streamproof","title":"Streamproof","hint":"Hides the menu and the overlay from screen capture. Needs the executor call set in STREAMPROOF.apply at the top of the script; until it is set, turning this on only prints candidate functions to the console.","rows":[{"k":"check","path":"utilities.streamproof.enabled","label":"Enabled","sw":[]}]}]]},{"id":"rage","label":"RAGE","columns":[[{"path":"rage.thirdPerson","title":"Third Person","hint":"Activa la cámara en tercera persona y ajusta distancia y FOV. Se restaura la cámara original al desactivar.","rows":[{"k":"check","path":"rage.thirdPerson.enabled","label":"Enable third person","sw":[]},{"k":"slider","path":"rage.thirdPerson.distance","label":"Camera distance","min":6,"max":30,"step":1},{"k":"slider","path":"rage.thirdPerson.fieldOfView","label":"Third-person FOV","min":50,"max":120,"step":1}]},{"path":"rage.firstPersonFov","title":"First Person FOV","hint":"Amplía el campo de visión cuando la cámara está en primera persona. Se restaura el FOV original al desactivar.","rows":[{"k":"check","path":"rage.firstPersonFov.enabled","label":"Enable first-person FOV","sw":[]},{"k":"slider","path":"rage.firstPersonFov.fieldOfView","label":"First-person FOV","min":50,"max":120,"step":1}]},{"path":"rage.worldCamera","title":"World & Camera","hint":"Brillo, hora y sombras solo en tu cliente. Los valores originales se restauran al desactivar o descargar el script.","rows":[{"k":"check","path":"rage.worldCamera.enabled","label":"Enable local world settings","sw":[]},{"k":"slider","path":"rage.worldCamera.brightness","label":"Brightness","min":0,"max":5,"step":0.1},{"k":"slider","path":"rage.worldCamera.clockTime","label":"Time of day","min":0,"max":24,"step":0.5},{"k":"check","path":"rage.worldCamera.globalShadows","label":"Global shadows","sw":[]}]},
{"path":"rage.shotSound","title":"Shot Sound","hint":"Efecto de sonido local. Selecciona un audio; se reproduce al hacer clic izquierdo fuera del menú. Requiere la carpeta sounds junto al script y soporte getcustomasset/getsynasset.","rows":[{"k":"check","path":"rage.shotSound.enabled","label":"Enable local shot sound","sw":[]},{"k":"enum","path":"rage.shotSound.selected","label":"Sound","options":["Tok1","pew","Glass1","aimbooster_hit","Bass Drum","Tok3","Tok5","Tok7","Tok8","zeeqpop2"]},{"k":"slider","path":"rage.shotSound.volume","label":"Volume","min":0,"max":1,"step":0.05}]}]]}]}]==]

return function(env)
	local state = env.state
	local caps = env.caps
	local HttpService = env.HttpService
	local UserInputService = env.UserInputService
	local RunService = env.RunService
	local LocalPlayer = env.LocalPlayer
	local connections = env.connections

	local SAVE_FILE = "rbx-panel-config.json"
	local TOGGLE_KEYS = { RightShift = true, Insert = true }
	local APPLY_DELAY = 0.15

	-- Legit preset for recording: values are my starting point, uncalibrated (Smoothness 10 means each frame closes 1/10 of the
	-- remaining angle per axis). It only touches combat.aimbot and visual; mergeInto never adds keys and keeps types.
	local LEGIT_PRESET = {
		combat = {
			aimbot = {
				enabled = true,
				method = "Camera",
				teamCheck = true,
				hitLocation = { part = "Body" },
				smoothness = { enabled = true, x = 10, y = 10 },
				prediction = { enabled = false },
				activation = { enabled = true, settings = { type = "Hold", key = "MouseButton2" } },
				fov = { enabled = true, filled = false, glow = false, size = { x = 120, y = 120, z = 120 } },
			},
		},
		visual = {
			esp = { enabled = false, teamCheck = true, renderDistance = 1500, visibleCheck = { enabled = true }, outline = false, glow = false },
			box = { enabled = true, fill = false },
			name = { enabled = true },
			indicators = {
				distance = { enabled = true },
				equippedItem = { enabled = false },
				headDot = { enabled = false },
				headDotGlow = false,
				profilePicture = false,
			},
			health = { healthBar = { enabled = true }, healthBased = true, healthText = false },
			chams = { enabled = false },
			tracer = { enabled = false },
			targetHighlight = { enabled = false },
		},
	}

	local okSpec, SPEC = pcall(HttpService.JSONDecode, HttpService, SPEC_JSON)
	if not okSpec or type(SPEC) ~= "table" then
		warn("[panel] menu: UI spec is not valid JSON: " .. tostring(SPEC))
		return nil
	end

	-- ------------------------------------------------------------ theme (glass look: gradient window, frosted cards, blue accent)
	local C = {
		bg = Color3.fromRGB(18, 18, 28),
		panel = Color3.fromRGB(44, 45, 58),
		field = Color3.fromRGB(64, 65, 80),
		box = Color3.fromRGB(78, 79, 96),
		track = Color3.fromRGB(86, 87, 104),
		line = Color3.fromRGB(255, 255, 255),
		text = Color3.fromRGB(245, 245, 247),
		muted = Color3.fromRGB(156, 157, 170),
		accent = Color3.fromRGB(10, 132, 255),
		green = Color3.fromRGB(48, 209, 88),
		off = Color3.fromRGB(80, 81, 94),
		white = Color3.fromRGB(255, 255, 255),
		warn = Color3.fromRGB(255, 214, 10),
		bad = Color3.fromRGB(255, 69, 58),
		yellow = Color3.fromRGB(255, 189, 46),
	}
	local FONT = Enum.Font.Gotham
	local FONT_BOLD = Enum.Font.GothamBold
	local TEXT_SIZE = 13
	local TweenService = game:GetService("TweenService")

	-- Sidebar entries: icon glyph, icon tile color and the subtitle under the page title. Tabs not listed here get DEFAULT_META.
	local TAB_META = {
		combat = { sub = "Aimbot, trigger bot and hitbox assist" },
		character = { sub = "Movement and character modifiers" },
		visual = { sub = "ESP, chams and on-screen indicators" },
		utilities = { sub = "Safety and panic controls" },
		rage = { sub = "Local camera and world visuals" },
		config = { sub = "Saved settings and script control" },
	}
	local DEFAULT_META = { sub = "" }

	-- ------------------------------------------------------------ pure helpers
	local function splitPath(path)
		local parts = {}
		for part in string.gmatch(path, "[^%.]+") do
			parts[#parts + 1] = part
		end
		return parts
	end

	local function getPath(root, path)
		local node = root
		for _, key in ipairs(splitPath(path)) do
			if type(node) ~= "table" then
				return nil
			end
			node = node[key]
		end
		return node
	end

	local function setPath(root, path, value)
		local parts = splitPath(path)
		local node = root
		for i = 1, #parts - 1 do
			if type(node[parts[i]]) ~= "table" then
				return false
			end
			node = node[parts[i]]
		end
		node[parts[#parts]] = value
		return true
	end

	local function deepCopy(v)
		if type(v) ~= "table" then
			return v
		end
		local out = {}
		for k, x in pairs(v) do
			out[k] = deepCopy(x)
		end
		return out
	end

	-- Copies values of `src` into `dst` where the key exists in `dst` and the type is the same. Never adds keys.
	local function mergeInto(dst, src)
		if type(src) ~= "table" then
			return
		end
		for k, cur in pairs(dst) do
			local incoming = src[k]
			if type(cur) == "table" then
				mergeInto(cur, incoming)
			elseif incoming ~= nil and type(incoming) == type(cur) then
				dst[k] = incoming
			end
		end
	end

	local function isHex(s)
		return type(s) == "string" and string.match(s, "^#%x%x%x%x%x%x$") ~= nil
	end

	local function hexToColor3(hex)
		if not isHex(hex) then
			return Color3.fromRGB(255, 255, 255)
		end
		return Color3.fromRGB(tonumber(string.sub(hex, 2, 3), 16), tonumber(string.sub(hex, 4, 5), 16), tonumber(string.sub(hex, 6, 7), 16))
	end

	local function rgbToHex(r, g, b)
		local function c(v)
			return math.max(0, math.min(255, math.floor(v + 0.5)))
		end
		return string.format("#%02x%02x%02x", c(r), c(g), c(b))
	end

	local function hexParts(hex)
		if not isHex(hex) then
			return 255, 255, 255
		end
		return tonumber(string.sub(hex, 2, 3), 16), tonumber(string.sub(hex, 4, 5), 16), tonumber(string.sub(hex, 6, 7), 16)
	end

	local function decimalsOf(step)
		if step >= 1 then
			return 0
		end
		return math.min(3, math.ceil(-math.log(step) / math.log(10) - 1e-9))
	end

	local function snap(value, lo, hi, step)
		local v = lo + math.floor((value - lo) / step + 0.5) * step
		v = math.max(lo, math.min(hi, v))
		return tonumber(string.format("%.6f", v))
	end

	local DIGITS = { "Zero", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
	local function displayKey(name)
		local fixed = { MouseButton1 = "Mouse 1", MouseButton2 = "Mouse 2", MouseButton3 = "Mouse 3", MouseButton4 = "Mouse 4", MouseButton5 = "Mouse 5" }
		if fixed[name] then
			return fixed[name]
		end
		for i, d in ipairs(DIGITS) do
			if name == d then
				return tostring(i - 1)
			end
			if name == "Keypad" .. d then
				return "kp" .. tostring(i - 1)
			end
		end
		return tostring(name)
	end

	-- Walks every row of the spec once.
	local function eachRow(fn)
		for _, tab in ipairs(SPEC.tabs) do
			for _, col in ipairs(tab.columns) do
				for _, panel in ipairs(col) do
					if panel.rows then
						for _, row in ipairs(panel.rows) do
							fn(row)
						end
					else
						for _, st in ipairs(panel.subtabs) do
							for _, row in ipairs(st.rows) do
								fn(row)
							end
						end
					end
				end
			end
		end
	end

	-- Puts every value the menu can edit back into what the spec allows (a hand-edited save file can hold anything).
	local function validate(cfg, defaults)
		local function fix(path, check)
			local cur = getPath(cfg, path)
			if not check(cur) then
				setPath(cfg, path, deepCopy(getPath(defaults, path)))
			end
		end
		local function isBind(v)
			return type(v) == "table" and type(v.type) == "string" and type(v.key) == "string" and string.match(v.key, "^%w+$") ~= nil
		end
		eachRow(function(row)
			if row.k == "check" then
				fix(row.path, function(v)
					return type(v) == "boolean"
				end)
				for _, sw in ipairs(row.sw or {}) do
					fix(sw.path, isHex)
					if sw.op then
						fix(sw.op, function(v)
							return type(v) == "number" and v >= 0 and v <= 1
						end)
					end
				end
				if row.bind then
					fix(row.bind, isBind)
				end
			elseif row.k == "slider" or row.k == "num" then
				fix(row.path, function(v)
					return type(v) == "number" and v == v and math.abs(v) < 1e6
				end)
			elseif row.k == "enum" then
				fix(row.path, function(v)
					for _, o in ipairs(row.options) do
						if o == v then
							return true
						end
					end
					return false
				end)
			elseif row.k == "color" then
				fix(row.path, isHex)
				if row.op then
					fix(row.op, function(v)
						return type(v) == "number" and v >= 0 and v <= 1
					end)
				end
			elseif row.k == "bind" then
				fix(row.path, isBind)
			elseif row.k == "key" then
				fix(row.path, function(v)
					return type(v) == "string" and string.match(v, "^%w+$") ~= nil
				end)
			end
		end)
		-- Activation modes must be one of the four the script understands.
		local modes = { Hold = true, Toggle = true, Always = true, Click = true }
		eachRow(function(row)
			local bindPath = (row.k == "bind" and row.path) or row.bind
			if bindPath then
				local node = getPath(cfg, bindPath)
				if type(node) == "table" and not modes[node.type] then
					node.type = getPath(defaults, bindPath).type
				end
			end
		end)
	end

	-- ------------------------------------------------------------ saved settings (executor file, optional)
	local defaults = deepCopy(state.cfg)
	local function readSaved()
		if not (type(isfile) == "function" and type(readfile) == "function") then
			return
		end
		local okExists, exists = pcall(isfile, SAVE_FILE)
		if not okExists or not exists then
			return
		end
		local okRead, text = pcall(readfile, SAVE_FILE)
		if not okRead or type(text) ~= "string" then
			return
		end
		local okJson, data = pcall(HttpService.JSONDecode, HttpService, text)
		if not okJson or type(data) ~= "table" then
			warn("[panel] menu: saved settings are not valid JSON, ignored")
			return
		end
		mergeInto(state.cfg, data)
		validate(state.cfg, defaults)
		print("[panel] menu: loaded saved settings from " .. SAVE_FILE)
	end

	local function writeSaved()
		if not (type(writefile) == "function") then
			return
		end
		local okEnc, text = pcall(HttpService.JSONEncode, HttpService, state.cfg)
		if okEnc then
			pcall(writefile, SAVE_FILE, text)
		end
	end

	readSaved()

	-- ------------------------------------------------------------ applying changes
	local refreshers = {}
	local pendingAt = nil

	local function commit(path, value)
		if setPath(state.cfg, path, value) then
			pendingAt = os.clock()
		end
	end

	local afterApply = nil -- set once the ScreenGui exists

	local function applyNow()
		pendingAt = nil
		state.version = state.version + 1
		env.resetTransient()
		writeSaved()
		if afterApply then
			afterApply()
		end
	end

	local function refreshAll()
		for _, fn in ipairs(refreshers) do
			fn()
		end
	end

	-- ------------------------------------------------------------ Instance helpers
	local function new(class, props, parent)
		local inst = Instance.new(class)
		for k, v in pairs(props or {}) do
			inst[k] = v
		end
		if parent then
			inst.Parent = parent
		end
		return inst
	end

	local function stroke(inst, color, thickness, transparency)
		return new("UIStroke", { Color = color or C.line, Thickness = thickness or 1, Transparency = transparency or 0.88, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, inst)
	end

	local function corner(inst, radius)
		return new("UICorner", { CornerRadius = UDim.new(0, radius) }, inst)
	end
	local function pad(inst, l, t, r, b)
		return new("UIPadding", {
			PaddingLeft = UDim.new(0, l),
			PaddingTop = UDim.new(0, t),
			PaddingRight = UDim.new(0, r or l),
			PaddingBottom = UDim.new(0, b or t),
		}, inst)
	end

	local function vlist(inst, gap)
		return new("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, gap or 4) }, inst)
	end

	local function label(parent, text, props)
		local p = {
			BackgroundTransparency = 1,
			Text = text,
			TextColor3 = C.text,
			Font = FONT,
			TextSize = TEXT_SIZE,
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.new(1, 0, 0, 16),
		}
		for k, v in pairs(props or {}) do
			p[k] = v
		end
		return new("TextLabel", p, parent)
	end

	local function button(parent, text, props)
		local p = {
			AutoButtonColor = false,
			BackgroundColor3 = C.field,
			BorderSizePixel = 0,
			Text = text,
			TextColor3 = C.text,
			Font = FONT,
			TextSize = TEXT_SIZE,
		}
		for k, v in pairs(props or {}) do
			p[k] = v
		end
		return new("TextButton", p, parent)
	end

	-- ------------------------------------------------------------ ScreenGui
	local function makeGui()
		local gui = Instance.new("ScreenGui")
		gui.Name = "rbx-panel-menu"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 2147483000
		gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		if syn and type(syn.protect_gui) == "function" then
			pcall(syn.protect_gui, gui)
		end
		local parents = {}
		if type(gethui) == "function" then
			parents[#parents + 1] = function()
				return gethui()
			end
		end
		parents[#parents + 1] = function()
			return game:GetService("CoreGui")
		end
		parents[#parents + 1] = function()
			return LocalPlayer:WaitForChild("PlayerGui", 5)
		end
		for _, get in ipairs(parents) do
			local okGet, target = pcall(get)
			if okGet and target then
				local okSet = pcall(function()
					gui.Parent = target
				end)
				if okSet and gui.Parent then
					return gui
				end
			end
		end
		return nil
	end

	local gui = makeGui()
	if not gui then
		warn("[panel] menu: no place to put the window (gethui, CoreGui and PlayerGui all failed)")
		return nil
	end

	afterApply = function()
		local u = state.cfg.utilities
		local sp = u and u.streamproof
		env.applyStreamproof(sp ~= nil and sp.enabled == true, gui)
	end
	afterApply()

	-- ------------------------------------------------------------ popups (one at a time) and tooltips
	local overlay = new("Frame", { Name = "Overlay", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = 100 }, gui)
	local popup = nil -- { blocker, frame }

	local function closePopup()
		if popup then
			popup.blocker:Destroy()
			popup.frame:Destroy()
			popup = nil
		end
	end

	-- build(frame) fills the popup and returns its size in pixels. The popup opens under `anchor`, kept inside the screen.
	local function openPopup(anchor, build)
		closePopup()
		local blocker = button(overlay, "", { Name = "Blocker", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = 100 })
		local frame = new("Frame", { Name = "Popup", BackgroundColor3 = Color3.fromRGB(34, 35, 46), BorderSizePixel = 0, ZIndex = 101 }, overlay)
		corner(frame, 10)
		stroke(frame, C.white, 1, 0.8)
		local w, h = build(frame)
		local screen = gui.AbsoluteSize
		local x = anchor.AbsolutePosition.X
		local y = anchor.AbsolutePosition.Y + anchor.AbsoluteSize.Y + 4
		x = math.max(4, math.min(x, screen.X - w - 4))
		if y + h > screen.Y - 4 then
			y = math.max(4, anchor.AbsolutePosition.Y - h - 4)
		end
		frame.Size = UDim2.fromOffset(w, h)
		frame.Position = UDim2.fromOffset(x, y)
		blocker.Activated:Connect(closePopup)
		popup = { blocker = blocker, frame = frame }
	end

	local tip = new("TextLabel", {
		Name = "Tooltip", Visible = false, BackgroundColor3 = C.bg, BorderSizePixel = 0, TextColor3 = C.text, Font = FONT, TextSize = 11,
		TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 120, Size = UDim2.fromOffset(240, 20),
	}, overlay)
	stroke(tip, C.line)
	pad(tip, 6, 4)

	local function attachTip(inst, text)
		inst.MouseEnter:Connect(function()
			tip.Text = text
			local lines = math.ceil(#text / 38)
			tip.Size = UDim2.fromOffset(240, 12 * lines + 10)
			local m = UserInputService:GetMouseLocation()
			tip.Position = UDim2.fromOffset(m.X + 12, m.Y + 12)
			tip.Visible = true
		end)
		inst.MouseLeave:Connect(function()
			tip.Visible = false
		end)
	end

	-- ------------------------------------------------------------ drag handling shared by sliders and the window
	local activeDrag = nil -- function(mouseX, mouseY) called on mouse movement while a drag is active

	connections[#connections + 1] = UserInputService.InputChanged:Connect(function(input)
		if activeDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local m = UserInputService:GetMouseLocation()
			activeDrag(m.X, m.Y)
		end
	end)

	connections[#connections + 1] = UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			activeDrag = nil
		end
	end)

	local function isPrimary(input)
		return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
	end

	-- ------------------------------------------------------------ slider (track only; the caller shows the number)
	-- Returns { frame, set(value), range(lo, hi) }. onChange(value) gets snapped values.
	local function sliderTrack(parent, lo, hi, step, value, onChange)
		local track = new("TextButton", {
			Name = "Track", AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 18),
		}, parent)
		local bar = new("Frame", {
			Name = "Bar", BackgroundColor3 = C.track, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(1, 0, 0, 4),
		}, track)
		corner(bar, 2)
		local fill = new("Frame", { Name = "Fill", BackgroundColor3 = C.accent, BorderSizePixel = 0, Size = UDim2.new(0, 0, 1, 0) }, bar)
		corner(fill, 2)
		local knob = new("Frame", {
			Name = "Knob", BackgroundColor3 = C.white, BorderSizePixel = 0, Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0), ZIndex = 2,
		}, track)
		corner(knob, 8)
		local cur = value
		local self = { frame = track }

		local function paint()
			local span = hi - lo
			local f = span > 0 and (cur - lo) / span or 0
			f = math.max(0, math.min(1, f))
			fill.Size = UDim2.new(f, 0, 1, 0)
			knob.AnchorPoint = Vector2.new(f, 0.5)
			knob.Position = UDim2.new(f, 0, 0.5, 0)
		end

		function self.set(v)
			cur = math.max(lo, math.min(hi, v))
			paint()
		end

		function self.range(newLo, newHi)
			lo, hi = newLo, newHi
			paint()
		end

		local function fromMouse(x)
			local w = track.AbsoluteSize.X
			if w <= 0 then
				return
			end
			local f = math.max(0, math.min(1, (x - track.AbsolutePosition.X) / w))
			local v = snap(lo + f * (hi - lo), lo, hi, step)
			if v ~= cur then
				cur = v
				paint()
				onChange(v)
			end
		end

		track.InputBegan:Connect(function(input)
			if isPrimary(input) then
				fromMouse(UserInputService:GetMouseLocation().X)
				activeDrag = function(x)
					fromMouse(x)
				end
			end
		end)
		paint()
		return self
	end

	-- ------------------------------------------------------------ key listening
	local listening = nil -- { cancel = function }

	local function stopListening()
		if listening then
			local l = listening
			listening = nil
			state.uiListening = false
			l.conn:Disconnect()
			l.poll:Disconnect()
			l.done()
		end
	end

	-- Next key or mouse button becomes the binding. Esc or a left click cancels (like the web editor); right click = MouseButton2,
	-- middle click = MouseButton3, side buttons = MouseButton4 / 5 (read with iskeypressed, so only when the executor supports it).
	local function listenKey(onBound, onDone)
		stopListening()
		state.uiListening = true
		local startedAt = os.clock()
		local prevSide = {}
		if caps.sideButtons then
			for name, vk in pairs(env.SIDE_BUTTON_VK) do
				prevSide[name] = env.vkDown(vk)
			end
		end
		local conn = UserInputService.InputBegan:Connect(function(input)
			if os.clock() - startedAt < 0.05 then
				return
			end
			local t = input.UserInputType
			if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
				stopListening()
			elseif t == Enum.UserInputType.MouseButton2 then
				onBound("MouseButton2")
				stopListening()
			elseif t == Enum.UserInputType.MouseButton3 then
				onBound("MouseButton3")
				stopListening()
			elseif input.KeyCode == Enum.KeyCode.Escape then
				stopListening()
			elseif input.KeyCode ~= Enum.KeyCode.Unknown then
				local name = input.KeyCode.Name
				if string.match(name, "^%w+$") then
					onBound(name)
				end
				stopListening()
			end
		end)
		local poll = RunService.Heartbeat:Connect(function()
			if caps.sideButtons then
				for name, vk in pairs(env.SIDE_BUTTON_VK) do
					local down = env.vkDown(vk)
					if down and not prevSide[name] then
						onBound(name)
						stopListening()
						return
					end
					prevSide[name] = down
				end
			end
		end)
		listening = { conn = conn, poll = poll, done = onDone }
	end

	-- ------------------------------------------------------------ controls
	local MODES = { "Hold", "Toggle", "Always", "Click" }

	local function popupItem(item, selected)
		item.BackgroundColor3 = C.white
		item.BackgroundTransparency = 1
		item.TextColor3 = selected and C.accent or C.text
		item.Font = selected and FONT_BOLD or FONT
		item.MouseEnter:Connect(function()
			item.BackgroundTransparency = 0.88
		end)
		item.MouseLeave:Connect(function()
			item.BackgroundTransparency = 1
		end)
	end

	-- Key button (+ mode chip when withMode). path points at a { type, key } node, or at a plain key string when withMode is false.
	local function keyControl(parent, path, withMode)
		local box = new("Frame", { Name = "Bind", BackgroundTransparency = 1, Size = UDim2.fromOffset(withMode and 126 or 76, 26), ZIndex = 3 }, parent)
		new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6),
			HorizontalAlignment = Enum.HorizontalAlignment.Right, VerticalAlignment = Enum.VerticalAlignment.Center,
		}, box)
		local chip
		if withMode then
			chip = new("TextLabel", {
				Name = "Mode", LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.fromOffset(44, 26), Text = "", TextColor3 = C.muted,
				Font = FONT, TextSize = 11, ZIndex = 3,
			}, box)
		end
		local btn = button(box, "", {
			Name = "Key:" .. path, LayoutOrder = 2, Size = UDim2.fromOffset(76, 26), ZIndex = 3, BackgroundColor3 = C.field, TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
		corner(btn, 8)
		stroke(btn)

		local function node()
			return getPath(state.cfg, path)
		end
		local function keyName()
			local n = node()
			return withMode and n.key or n
		end
		local function paint()
			if listening and listening.btn == btn then
				btn.Text = "..."
			else
				btn.Text = displayKey(keyName())
			end
			if chip then
				chip.Text = node().type
			end
		end

		btn.Activated:Connect(function()
			closePopup()
			listenKey(function(name)
				if withMode then
					commit(path .. ".key", name)
				else
					commit(path, name)
				end
			end, paint)
			listening.btn = btn
			paint()
		end)

		if withMode then
			btn.MouseButton2Click:Connect(function()
				if listening then
					return
				end
				openPopup(btn, function(frame)
					pad(frame, 4, 4)
					vlist(frame, 0)
					for _, mode in ipairs(MODES) do
						local item = button(frame, mode, { Name = "Mode:" .. mode, Size = UDim2.new(1, 0, 0, 26), ZIndex = 102 })
						corner(item, 6)
						popupItem(item, node().type == mode)
						item.Activated:Connect(function()
							commit(path .. ".type", mode)
							closePopup()
							paint()
						end)
					end
					return 92, 26 * #MODES + 8
				end)
			end)
		end

		refreshers[#refreshers + 1] = paint
		paint()
		return box
	end

	-- ------------------------------------------------------------ color picker (square + hue + alpha + HEX), pure helpers first
	local function hsvToRgb(h, s, v)
		h = (h % 1) * 6
		local i = math.floor(h)
		local f = h - i
		local p1, q, t = v * (1 - s), v * (1 - s * f), v * (1 - s * (1 - f))
		local r, g, b
		if i == 0 then r, g, b = v, t, p1
		elseif i == 1 then r, g, b = q, v, p1
		elseif i == 2 then r, g, b = p1, v, t
		elseif i == 3 then r, g, b = p1, q, v
		elseif i == 4 then r, g, b = t, p1, v
		else r, g, b = v, p1, q end
		return r * 255, g * 255, b * 255
	end

	local function rgbToHsv(r, g, b)
		r, g, b = r / 255, g / 255, b / 255
		local mx, mn = math.max(r, g, b), math.min(r, g, b)
		local d = mx - mn
		local h = 0
		if d > 0 then
			if mx == r then h = ((g - b) / d) % 6
			elseif mx == g then h = (b - r) / d + 2
			else h = (r - g) / d + 4 end
			h = h / 6
		end
		return h, mx > 0 and d / mx or 0, mx
	end

	local function rgbColor(r, g, b)
		return Color3.fromRGB(math.floor(r + 0.5), math.floor(g + 0.5), math.floor(b + 0.5))
	end

	-- Calls fn(x, y) with the mouse position on press and while the button stays down.
	local function dragArea(btn, fn)
		btn.InputBegan:Connect(function(input)
			if isPrimary(input) then
				local m = UserInputService:GetMouseLocation()
				fn(m.X, m.Y)
				activeDrag = fn
			end
		end)
	end

	local function frac(v, origin, size)
		if size <= 0 then
			return 0
		end
		return math.max(0, math.min(1, (v - origin) / size))
	end

	local PICK_W = 210

	local function colorSwatch(parent, path, opPath, title)
		local sw = button(parent, "", { Name = "Swatch:" .. path, Size = UDim2.fromOffset(22, 22), ZIndex = 3, BackgroundColor3 = C.box })
		corner(sw, 11)
		stroke(sw, C.white, 1, 0.7)
		local function paint()
			sw.BackgroundColor3 = hexToColor3(getPath(state.cfg, path))
			if opPath then
				sw.BackgroundTransparency = 1 - math.max(0, math.min(1, getPath(state.cfg, opPath)))
			end
		end
		sw.Activated:Connect(function()
			openPopup(sw, function(frame)
				pad(frame, 10, 10)
				vlist(frame, 8)
				local r0, g0, b0 = hexParts(getPath(state.cfg, path))
				local h, s, v = rgbToHsv(r0, g0, b0)
				local a = opPath and getPath(state.cfg, opPath) or 1

				-- saturation / brightness square
				local sv = new("TextButton", {
					Name = "SV", AutoButtonColor = false, Text = "", BorderSizePixel = 0, Size = UDim2.fromOffset(PICK_W, 150), LayoutOrder = 1, ZIndex = 102,
				}, frame)
				corner(sv, 8)
				local white = new("Frame", { BackgroundColor3 = C.white, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0), ZIndex = 102 }, sv)
				corner(white, 8)
				new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
				local black = new("Frame", { BackgroundColor3 = Color3.fromRGB(0, 0, 0), BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0), ZIndex = 102 }, sv)
				corner(black, 8)
				new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, black)
				local svKnob = new("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14), ZIndex = 104 }, sv)
				corner(svKnob, 7)
				stroke(svKnob, C.white, 2, 0)

				-- hue bar
				local hue = new("TextButton", {
					Name = "Hue", AutoButtonColor = false, Text = "", BackgroundColor3 = C.white, BorderSizePixel = 0, Size = UDim2.fromOffset(PICK_W, 14), LayoutOrder = 2, ZIndex = 102,
				}, frame)
				corner(hue, 7)
				new("UIGradient", {
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)), ColorSequenceKeypoint.new(1 / 6, Color3.fromRGB(255, 255, 0)),
						ColorSequenceKeypoint.new(2 / 6, Color3.fromRGB(0, 255, 0)), ColorSequenceKeypoint.new(3 / 6, Color3.fromRGB(0, 255, 255)),
						ColorSequenceKeypoint.new(4 / 6, Color3.fromRGB(0, 0, 255)), ColorSequenceKeypoint.new(5 / 6, Color3.fromRGB(255, 0, 255)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
					}),
				}, hue)
				local hueKnob = new("Frame", { BackgroundColor3 = C.white, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(8, 18), ZIndex = 104 }, hue)
				corner(hueKnob, 4)

				-- alpha bar (only for colors that have an opacity setting)
				local alphaBar, alphaFill, alphaKnob
				if opPath then
					alphaBar = new("TextButton", {
						Name = "Alpha", AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.fromRGB(120, 121, 134), BorderSizePixel = 0,
						Size = UDim2.fromOffset(PICK_W, 14), LayoutOrder = 3, ZIndex = 102,
					}, frame)
					corner(alphaBar, 7)
					alphaFill = new("Frame", { BackgroundColor3 = C.white, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0), ZIndex = 103 }, alphaBar)
					corner(alphaFill, 7)
					new("UIGradient", { Transparency = NumberSequence.new(1, 0) }, alphaFill)
					alphaKnob = new("Frame", { BackgroundColor3 = C.white, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(8, 18), ZIndex = 104 }, alphaBar)
					corner(alphaKnob, 4)
				end

				-- HEX row: label chip, preview + hex text, opacity percent
				local row = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(PICK_W, 28), LayoutOrder = 4, ZIndex = 102 }, frame)
				local chip = label(row, "HEX", { Size = UDim2.fromOffset(46, 28), BackgroundTransparency = 0, BackgroundColor3 = C.field, TextXAlignment = Enum.TextXAlignment.Center, Font = FONT_BOLD, TextSize = 11, ZIndex = 102 })
				corner(chip, 7)
				local hexHolder = new("Frame", { BackgroundColor3 = C.field, BorderSizePixel = 0, Position = UDim2.fromOffset(52, 0), Size = UDim2.fromOffset(opPath and 96 or 158, 28), ZIndex = 102 }, row)
				corner(hexHolder, 7)
				local preview = new("Frame", { BackgroundColor3 = C.white, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(14, 14), ZIndex = 103 }, hexHolder)
				corner(preview, 4)
				local hexBox = new("TextBox", {
					Name = "Hex", BackgroundTransparency = 1, Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -32, 1, 0), Text = "", TextColor3 = C.text, Font = FONT,
					TextSize = 12, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 103,
				}, hexHolder)
				local pctBox
				if opPath then
					pctBox = new("TextBox", {
						Name = "Percent", BackgroundColor3 = C.field, BorderSizePixel = 0, Position = UDim2.fromOffset(154, 0), Size = UDim2.fromOffset(56, 28), Text = "", TextColor3 = C.text,
						Font = FONT, TextSize = 12, ClearTextOnFocus = false, ZIndex = 102,
					}, row)
					corner(pctBox, 7)
				end

				local function redraw()
					local r, g, b = hsvToRgb(h, s, v)
					local col = rgbColor(r, g, b)
					sv.BackgroundColor3 = rgbColor(hsvToRgb(h, 1, 1))
					svKnob.Position = UDim2.new(s, 0, 1 - v, 0)
					hueKnob.Position = UDim2.new(h, 0, 0.5, 0)
					preview.BackgroundColor3 = col
					hexBox.Text = rgbToHex(r, g, b)
					if alphaFill then
						alphaFill.BackgroundColor3 = col
						alphaKnob.Position = UDim2.new(a, 0, 0.5, 0)
						pctBox.Text = string.format("%d%%", math.floor(a * 100 + 0.5))
					end
				end
				local function push()
					local r, g, b = hsvToRgb(h, s, v)
					commit(path, rgbToHex(r, g, b))
					if opPath then
						commit(opPath, tonumber(string.format("%.2f", a)))
					end
					redraw()
					paint()
				end

				dragArea(sv, function(x, y)
					s = frac(x, sv.AbsolutePosition.X, sv.AbsoluteSize.X)
					v = 1 - frac(y, sv.AbsolutePosition.Y, sv.AbsoluteSize.Y)
					push()
				end)
				dragArea(hue, function(x)
					h = math.min(frac(x, hue.AbsolutePosition.X, hue.AbsoluteSize.X), 0.9999)
					push()
				end)
				if alphaBar then
					dragArea(alphaBar, function(x)
						a = frac(x, alphaBar.AbsolutePosition.X, alphaBar.AbsoluteSize.X)
						push()
					end)
					pctBox.FocusLost:Connect(function()
						local n = tonumber(string.match(pctBox.Text, "[%d%.]+"))
						if n then
							a = math.max(0, math.min(1, n / 100))
							push()
						else
							redraw()
						end
					end)
				end
				hexBox.FocusLost:Connect(function()
					local text = hexBox.Text
					if string.sub(text, 1, 1) ~= "#" then
						text = "#" .. text
					end
					if isHex(text) then
						h, s, v = rgbToHsv(hexParts(text))
						push()
					else
						redraw()
					end
				end)

				redraw()
				local height = 20 + 150 + 14 + (opPath and 14 or 0) + 28 + 8 * (opPath and 3 or 2)
				return PICK_W + 20, height
			end)
		end)
		refreshers[#refreshers + 1] = paint
		paint()
		return sw
	end

	-- iOS-style switch. onClick toggles the value; the returned paint(on) draws the state.
	local function makeToggle(parent, name, onClick)
		local t = button(parent, "", { Name = name, Size = UDim2.fromOffset(44, 26), ZIndex = 3, BackgroundColor3 = C.off })
		corner(t, 13)
		local knob = new("Frame", {
			Name = "Knob", BackgroundColor3 = C.white, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(22, 22),
			Position = UDim2.new(0, 2, 0.5, 0), ZIndex = 4,
		}, t)
		corner(knob, 11)
		local first = true
		local function paint(on)
			t.BackgroundColor3 = on and C.green or C.off
			local target = UDim2.new(0, on and 20 or 2, 0.5, 0)
			if first then
				first = false
				knob.Position = target
				return
			end
			local okTween = pcall(function()
				TweenService:Create(knob, TweenInfo.new(0.12), { Position = target }):Play()
			end)
			if not okTween then
				knob.Position = target
			end
		end
		t.Activated:Connect(onClick)
		return t, paint
	end

	-- Segmented control (like Head / Neck / Chest). Returns the bar and paint(currentOption).
	local function makeSegmented(parent, options, size, onPick)
		local bar = new("Frame", {
			Name = "Segmented", BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.55, BorderSizePixel = 0, Size = size, ZIndex = 3,
		}, parent)
		corner(bar, 9)
		pad(bar, 2, 2)
		new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder }, bar)
		local btns = {}
		for i, option in ipairs(options) do
			local b = button(bar, option, {
				Name = "Option:" .. option, LayoutOrder = i, Size = UDim2.new(1 / #options, 0, 1, 0), BackgroundColor3 = C.box,
				BackgroundTransparency = 1, TextSize = 12, ZIndex = 4, TextTruncate = Enum.TextTruncate.AtEnd,
			})
			corner(b, 7)
			btns[option] = b
			b.Activated:Connect(function()
				onPick(option)
			end)
		end
		local function paint(cur)
			for option, b in pairs(btns) do
				local on = option == cur
				b.BackgroundTransparency = on and 0 or 1
				b.TextColor3 = on and C.text or C.muted
				b.Font = on and FONT_BOLD or FONT
			end
		end
		return bar, paint
	end

	-- ------------------------------------------------------------ rows
	local ROW_H = 38
	local groups = {} -- every list of rows that share a card (or a sub-tab page): used to hide the divider above the first visible row
	local panelEntries = {} -- every panel, for the search box

	local function makeRow(parent, order)
		local f = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, ROW_H), LayoutOrder = order }, parent)
		new("Frame", {
			Name = "Divider", BackgroundColor3 = C.line, BackgroundTransparency = 0.9, BorderSizePixel = 0, Position = UDim2.fromOffset(14, 0),
			Size = UDim2.new(1, -28, 0, 1), ZIndex = 1,
		}, f)
		return f
	end

	local function rowLabel(f, text, rightWidth, help)
		local l = label(f, text, {
			Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -(14 + rightWidth + 16), 1, 0), ZIndex = 2, TextTruncate = Enum.TextTruncate.AtEnd,
		})
		if help then
			attachTip(l, help)
		end
		return l
	end

	local function buildCheck(parent, row, order)
		local f = makeRow(parent, order)
		local hit = button(f, "", { Name = "Row:" .. row.path, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = 1 })
		local nsw = #(row.sw or {})
		local rightW = 44 + nsw * 28 + (row.bind and 134 or 0)
		local text = rowLabel(f, row.label, rightW, nil)
		if row.tone == "warn" then
			text.TextColor3 = C.warn
		end
		if row.help then
			attachTip(hit, row.help)
		end
		local right = new("Frame", {
			Name = "Right", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0),
			Size = UDim2.fromOffset(rightW, 28), ZIndex = 3,
		}, f)
		new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8),
			HorizontalAlignment = Enum.HorizontalAlignment.Right, VerticalAlignment = Enum.VerticalAlignment.Center,
		}, right)
		for i, sw in ipairs(row.sw or {}) do
			local s = colorSwatch(right, sw.path, sw.op, sw.label)
			s.LayoutOrder = i
		end
		if row.bind then
			local k = keyControl(right, row.bind, true)
			k.LayoutOrder = 50
		end
		local function toggle()
			closePopup()
			commit(row.path, not (getPath(state.cfg, row.path) == true))
			refreshAll()
		end
		local sw, paintSwitch = makeToggle(right, "Switch:" .. row.path, toggle)
		sw.LayoutOrder = 100
		hit.Activated:Connect(toggle)
		refreshers[#refreshers + 1] = function()
			paintSwitch(getPath(state.cfg, row.path) == true)
		end
		paintSwitch(getPath(state.cfg, row.path) == true)
		return f
	end

	local function buildSlider(parent, row, order)
		local f = makeRow(parent, order)
		local value = getPath(state.cfg, row.path)
		local lo = math.min(row.min, value)
		local hi = math.max(row.max, value)
		local decimals = decimalsOf(row.step)
		local fmt = "%." .. decimals .. "f"
		rowLabel(f, row.label, 90 + 8 + 44, row.help)
		local out = label(f, string.format(fmt, value), {
			Name = "Value", AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(44, 20), Position = UDim2.new(1, -14, 0.5, 0),
			TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = C.muted, ZIndex = 2,
		})
		local holder = new("Frame", {
			Name = "Row:" .. row.path, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -(14 + 44 + 8), 0.5, 0),
			Size = UDim2.fromOffset(90, 18), ZIndex = 2,
		}, f)
		local s = sliderTrack(holder, lo, hi, row.step, value, function(v)
			out.Text = string.format(fmt, v)
			commit(row.path, v)
		end)
		refreshers[#refreshers + 1] = function()
			local v = getPath(state.cfg, row.path)
			lo, hi = math.min(row.min, v), math.max(row.max, v)
			s.range(lo, hi)
			s.set(v)
			out.Text = string.format(fmt, v)
		end
		return f
	end

	local function buildEnum(parent, row, order)
		local f = makeRow(parent, order)
		local useSegments = #row.options <= 3
		for _, option in ipairs(row.options) do
			if #option > 9 then
				useSegments = false
			end
		end
		local ctrlW = useSegments and math.min(210, #row.options * 66 + 4) or 156
		rowLabel(f, row.label, ctrlW, row.help)
		if useSegments then
			local paintSeg
			local bar
			bar, paintSeg = makeSegmented(f, row.options, UDim2.fromOffset(ctrlW, 30), function(option)
				closePopup()
				commit(row.path, option)
				paintSeg(option)
			end)
			bar.Name = "Row:" .. row.path
			bar.AnchorPoint = Vector2.new(1, 0.5)
			bar.Position = UDim2.new(1, -14, 0.5, 0)
			refreshers[#refreshers + 1] = function()
				paintSeg(getPath(state.cfg, row.path))
			end
			paintSeg(getPath(state.cfg, row.path))
			return f
		end
		local btn = button(f, "", {
			Name = "Row:" .. row.path, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(ctrlW, 28),
			BackgroundColor3 = C.field, ZIndex = 3,
		})
		corner(btn, 8)
		stroke(btn)
		local value = label(btn, "", { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -38, 1, 0), ZIndex = 4, TextTruncate = Enum.TextTruncate.AtEnd })
		local chev = new("TextLabel", {
			BackgroundColor3 = C.accent, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(18, 18),
			Text = "v", TextColor3 = C.white, Font = FONT_BOLD, TextSize = 11, ZIndex = 4,
		}, btn)
		corner(chev, 5)
		local function paint()
			value.Text = tostring(getPath(state.cfg, row.path))
		end
		btn.Activated:Connect(function()
			openPopup(btn, function(frame)
				pad(frame, 4, 4)
				vlist(frame, 0)
				for _, option in ipairs(row.options) do
					local item = button(frame, option, { Name = "Option:" .. option, Size = UDim2.new(1, 0, 0, 26), ZIndex = 102 })
					corner(item, 6)
					popupItem(item, getPath(state.cfg, row.path) == option)
					item.Activated:Connect(function()
						commit(row.path, option)
						closePopup()
						paint()
					end)
				end
				return math.max(140, btn.AbsoluteSize.X), 26 * #row.options + 8
			end)
		end)
		refreshers[#refreshers + 1] = paint
		paint()
		return f
	end

	local function buildColor(parent, row, order)
		local f = makeRow(parent, order)
		rowLabel(f, row.label, 22, row.help)
		local sw = colorSwatch(f, row.path, row.op, row.label)
		sw.AnchorPoint = Vector2.new(1, 0.5)
		sw.Position = UDim2.new(1, -14, 0.5, 0)
		return f
	end

	local function buildBind(parent, row, order)
		local f = makeRow(parent, order)
		rowLabel(f, row.label, 126, row.help)
		local k = keyControl(f, row.path, true)
		k.AnchorPoint = Vector2.new(1, 0.5)
		k.Position = UDim2.new(1, -14, 0.5, 0)
		return f
	end

	local function buildKey(parent, row, order)
		local f = makeRow(parent, order)
		rowLabel(f, row.label, 76, row.help)
		local k = keyControl(f, row.path, false)
		k.AnchorPoint = Vector2.new(1, 0.5)
		k.Position = UDim2.new(1, -14, 0.5, 0)
		return f
	end

	local function buildNum(parent, row, order)
		local f = makeRow(parent, order)
		rowLabel(f, row.label, 84, row.help)
		local box = new("TextBox", {
			Name = "Row:" .. row.path, BackgroundColor3 = C.field, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0),
			Size = UDim2.fromOffset(84, 26), TextColor3 = C.text, Font = FONT, TextSize = TEXT_SIZE, ClearTextOnFocus = false, ZIndex = 3,
		}, f)
		corner(box, 8)
		stroke(box)
		local function paint()
			box.Text = tostring(getPath(state.cfg, row.path))
		end
		box.FocusLost:Connect(function()
			local n = tonumber(box.Text)
			if n and n == n and math.abs(n) < 1e6 then
				commit(row.path, n)
			end
			paint()
		end)
		refreshers[#refreshers + 1] = paint
		paint()
		return f
	end

	local BUILDERS = {
		check = buildCheck, slider = buildSlider, enum = buildEnum, color = buildColor, bind = buildBind, key = buildKey, num = buildNum,
	}

	-- Builds the rows of one list and registers them for the search box and the dividers.
	local function buildRows(parent, rows, pe, sub)
		local group = {}
		groups[#groups + 1] = group
		for i, row in ipairs(rows) do
			local builder = BUILDERS[row.k]
			if builder then
				local f = builder(parent, row, i)
				local entry = { frame = f, divider = f:FindFirstChild("Divider"), text = string.lower(tostring(row.label or "")), sub = sub }
				group[#group + 1] = entry
				pe.entries[#pe.entries + 1] = entry
			end
		end
	end

	local function refreshDividers()
		for _, group in ipairs(groups) do
			local first = true
			for _, e in ipairs(group) do
				if e.frame.Visible then
					if e.divider then
						e.divider.Visible = not first
					end
					first = false
				end
			end
		end
	end

	-- ------------------------------------------------------------ panels (a small caption, then a rounded card of rows)
	local function newSection(parent, title, order, tabIndex)
		local pe = { entries = {}, tab = tabIndex, title = string.lower(title) }
		local section = new("Frame", {
			Name = "Section:" .. title, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = order,
		}, parent)
		vlist(section, 6)
		local head = button(section, "", { Name = "Head", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = 1 })
		label(head, string.upper(title), { Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -40, 1, 0), Font = FONT_BOLD, TextSize = 12, TextColor3 = C.muted })
		local chev = label(head, "v", { Position = UDim2.new(1, -20, 0, 0), Size = UDim2.fromOffset(14, 20), TextColor3 = C.muted, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center })
		local card = new("Frame", {
			Name = "Panel:" .. title, BackgroundColor3 = C.panel, BackgroundTransparency = 0.45, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2,
		}, section)
		corner(card, 12)
		stroke(card)
		vlist(card, 0)
		head.Activated:Connect(function()
			card.Visible = not card.Visible
			if pe.caption then
				pe.caption.Visible = card.Visible
			end
			chev.Text = card.Visible and "v" or ">"
		end)
		pe.section = section
		pe.card = card
		panelEntries[#panelEntries + 1] = pe
		return pe, card
	end

	local function addCaption(pe, text)
		local l = label(pe.section, text, {
			Name = "Caption", TextColor3 = C.muted, TextSize = 12, TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 3,
		})
		pad(l, 6, 2)
		pe.caption = l
	end

	local function buildPanel(parent, spec, order, tabIndex)
		local pe, card = newSection(parent, spec.title, order, tabIndex)
		if spec.subtabs then
			local subs = {}
			for _, st in ipairs(spec.subtabs) do
				if #st.rows > 0 then
					subs[#subs + 1] = st
				end
			end
			local names, pages = {}, {}
			for i, st in ipairs(subs) do
				names[i] = st.name
			end
			local paintSeg
			local function pick(i)
				for j, page in ipairs(pages) do
					page.Visible = j == i
				end
				if paintSeg then
					paintSeg(names[i])
				end
			end
			if #subs > 1 then
				local barRow = new("Frame", { Name = "SubTabs", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 46), LayoutOrder = 1 }, card)
				local bar
				bar, paintSeg = makeSegmented(barRow, names, UDim2.new(1, -28, 0, 30), function(option)
					closePopup()
					for j, n in ipairs(names) do
						if n == option then
							pick(j)
						end
					end
				end)
				bar.Position = UDim2.fromOffset(14, 8)
			end
			for i, st in ipairs(subs) do
				local page = new("Frame", {
					Name = "Page:" .. st.name, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0),
					LayoutOrder = 10 + i, Visible = false,
				}, card)
				vlist(page, 0)
				if st.hint then
					local h = label(page, st.hint, {
						TextColor3 = C.muted, TextSize = 12, TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 0,
					})
					pad(h, 14, 8)
				end
				buildRows(page, st.rows, pe, i)
				pages[i] = page
			end
			pe.pickSub = pick
			if #subs > 0 then
				pick(1)
			end
		else
			buildRows(card, spec.rows, pe, nil)
		end
		if spec.hint then
			addCaption(pe, spec.hint)
		end
		return pe
	end

	-- A one-column panel with plain actions, for the Config page (not part of the UI spec).
	local function buildActionPanel(parent, title, order, tabIndex, items)
		local pe, card = newSection(parent, title, order, tabIndex)
		local group = {}
		groups[#groups + 1] = group
		for i, item in ipairs(items) do
			local f = makeRow(card, i)
			rowLabel(f, item.label, 96, nil)
			item.build(f)
			local entry = { frame = f, divider = f:FindFirstChild("Divider"), text = string.lower(item.label) }
			group[#group + 1] = entry
			pe.entries[#pe.entries + 1] = entry
		end
		return pe
	end

	-- ------------------------------------------------------------ window
	local WIN_W, WIN_H = 960, 600
	local SIDE_W = 200
	local MINI_W, MINI_H = 280, 52

	local win = new("Frame", {
		Name = "Window", BackgroundColor3 = C.white, BackgroundTransparency = 0.04, BorderSizePixel = 0, Size = UDim2.fromOffset(WIN_W, WIN_H),
	}, gui)
	corner(win, 18)
	stroke(win, C.white, 1, 0.8)
	new("UIGradient", {
		Rotation = 125,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 44, 110)),
			ColorSequenceKeypoint.new(0.45, Color3.fromRGB(14, 14, 24)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 44, 92)),
		}),
	}, win)

	-- The window shrinks to fit small screens and starts centered.
	local uiScale = new("UIScale", { Scale = 1 }, win)
	local function fitScale()
		local sz = gui.AbsoluteSize
		if sz.X > 0 and sz.Y > 0 then
			uiScale.Scale = math.max(0.5, math.min(1, (sz.X - 40) / WIN_W, (sz.Y - 40) / WIN_H))
		end
	end
	fitScale()
	do
		local sz = gui.AbsoluteSize
		if sz.X <= 0 or sz.Y <= 0 then
			sz = Vector2.new(1920, 1080)
		end
		win.Position = UDim2.fromOffset(math.floor((sz.X - WIN_W * uiScale.Scale) / 2), math.floor((sz.Y - WIN_H * uiScale.Scale) / 2))
	end
	connections[#connections + 1] = gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitScale)

	-- Drag strip over the title area.
	local dragStrip = new("Frame", { Name = "DragStrip", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 90) }, win)
	dragStrip.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			local m = UserInputService:GetMouseLocation()
			local grab = Vector2.new(m.X - win.AbsolutePosition.X, m.Y - win.AbsolutePosition.Y)
			activeDrag = function(x, y)
				win.Position = UDim2.fromOffset(x - grab.X, y - grab.Y)
			end
		end
	end)

	-- Sidebar: search, tabs, FPS and status.
	local side = new("Frame", { Name = "Sidebar", BackgroundTransparency = 1, Size = UDim2.new(0, SIDE_W, 1, 0) }, win)
	local sideLine = new("Frame", {
		Name = "SideLine", BackgroundColor3 = C.white, BackgroundTransparency = 0.88, BorderSizePixel = 0, Position = UDim2.new(0, SIDE_W, 0, 0), Size = UDim2.new(0, 1, 1, 0),
	}, win)
	local miniLabel = label(win, "panel", {
		Name = "MiniTitle", Position = UDim2.fromOffset(18, 0), Size = UDim2.new(1, -90, 1, 0), Font = FONT_BOLD, TextSize = 15, Visible = false,
	})

	local search = new("TextBox", {
		Name = "Search", BackgroundColor3 = C.white, BackgroundTransparency = 0.9, BorderSizePixel = 0, Position = UDim2.fromOffset(14, 22), Size = UDim2.new(1, -28, 0, 38),
		Text = "", PlaceholderText = "Search", PlaceholderColor3 = C.muted, TextColor3 = C.text, Font = FONT, TextSize = 15, ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 2,
	}, side)
	corner(search, 10)
	pad(search, 14, 0, 10, 0)

	local tabList = new("Frame", { Name = "Tabs", BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 74), Size = UDim2.new(1, -28, 1, -150) }, side)
	new("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, tabList)

	local fpsRow = new("Frame", { Name = "Fps", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 22, 1, -40), Size = UDim2.new(1, -44, 0, 20) }, side)
	local fpsDot = new("Frame", { BackgroundColor3 = C.green, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(9, 9) }, fpsRow)
	corner(fpsDot, 5)
	local fpsLabel = label(fpsRow, "-- FPS", { Position = UDim2.fromOffset(18, 0), Size = UDim2.new(1, -18, 1, 0), TextColor3 = C.muted, TextSize = 14 })
	local status = label(side, "", {
		Name = "Status", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 22, 1, -18), Size = UDim2.new(1, -44, 0, 16), TextColor3 = C.muted, TextSize = 11,
	})

	do
		local acc, frames = 0, 0
		connections[#connections + 1] = RunService.RenderStepped:Connect(function(dt)
			if not gui.Enabled or not side.Visible then
				return
			end
			acc = acc + dt
			frames = frames + 1
			if acc >= 0.5 then
				fpsLabel.Text = string.format("%d FPS", math.floor(frames / acc + 0.5))
				acc, frames = 0, 0
			end
		end)
	end

	-- Content: big title, subtitle, then the page of the selected tab.
	local content = new("Frame", { Name = "Content", BackgroundTransparency = 1, Position = UDim2.fromOffset(SIDE_W + 1, 0), Size = UDim2.new(1, -(SIDE_W + 1), 1, 0) }, win)
	local titleLbl = label(content, "", { Name = "Title", Position = UDim2.fromOffset(28, 24), Size = UDim2.new(1, -120, 0, 40), Font = FONT_BOLD, TextSize = 32 })
	local subLbl = label(content, "", { Name = "Subtitle", Position = UDim2.fromOffset(28, 66), Size = UDim2.new(1, -120, 0, 20), TextColor3 = C.muted, TextSize = 15 })

	-- Window buttons (red hides the menu, yellow folds it into a small bar).
	local function dot(color, name, glyph, offsetX)
		local d = button(win, glyph, {
			Name = name, BackgroundColor3 = color, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, offsetX, 0, 18), Size = UDim2.fromOffset(16, 16),
			ZIndex = 5, TextColor3 = Color3.fromRGB(70, 30, 20), Font = FONT_BOLD, TextSize = 12,
		})
		corner(d, 8)
		return d
	end
	local closeBtn = dot(C.bad, "Close", "x", -18)
	local minBtn = dot(C.yellow, "Minimize", "-", -42)

	local minimized = false
	local function setMinimized(v)
		minimized = v
		side.Visible = not v
		sideLine.Visible = not v
		content.Visible = not v
		miniLabel.Visible = v
		dragStrip.Size = v and UDim2.new(1, 0, 1, 0) or UDim2.new(1, 0, 0, 90)
		win.Size = v and UDim2.fromOffset(MINI_W, MINI_H) or UDim2.fromOffset(WIN_W, WIN_H)
		if v then
			closePopup()
		end
	end

	-- Tabs.
	local tabInfos = {}
	local currentTab = 1

	local function selectTab(i)
		closePopup()
		currentTab = i
		for j, info in ipairs(tabInfos) do
			local on = j == i
			info.page.Visible = on
			info.btn.BackgroundTransparency = on and 0 or 1
			info.name.TextColor3 = on and C.white or C.text
			info.name.Font = on and FONT_BOLD or FONT
		end
		titleLbl.Text = tabInfos[i].title
		subLbl.Text = tabInfos[i].sub
	end

	local function addTab(i, id, title, meta, page)
		local b = button(tabList, "", { Name = "Tab:" .. id, LayoutOrder = i, Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.accent, BackgroundTransparency = 1 })
		corner(b, 10)
		local name = label(b, title, { Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -28, 1, 0), TextSize = 14 })
		tabInfos[i] = { btn = b, name = name, page = page, title = title, sub = meta.sub or "" }
		b.Activated:Connect(function()
			selectTab(i)
		end)
	end

	local function newPage(id)
		return new("ScrollingFrame", {
			Name = "Page:" .. id, BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(28, 104), Size = UDim2.new(1, -52, 1, -120),
			Visible = false, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3,
			ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true,
		}, content)
	end

	local function newColumns(page, cols)
		local layout = new("Frame", { Name = "Columns", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, -12, 0, 0) }, page)
		new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 16) }, layout)
		local out = {}
		for ci = 1, cols do
			local col = new("Frame", {
				Name = "Col" .. ci, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
				Size = UDim2.new(1 / cols, -16 * (cols - 1) / cols, 0, 0), LayoutOrder = ci,
			}, layout)
			vlist(col, 18)
			out[ci] = col
		end
		return out
	end

	-- A tab with a single column of several panels is split in two columns of similar height, like the reference.
	local function splitColumns(tab)
		local panels = {}
		for _, col in ipairs(tab.columns) do
			for _, p in ipairs(col) do
				panels[#panels + 1] = p
			end
		end
		if #tab.columns ~= 1 or #panels < 2 then
			return tab.columns
		end
		local function weight(p)
			if p.rows then
				return #p.rows + 1
			end
			local m = 0
			for _, st in ipairs(p.subtabs) do
				if #st.rows > m then
					m = #st.rows
				end
			end
			return m + 2
		end
		local total = 0
		for _, p in ipairs(panels) do
			total = total + weight(p)
		end
		local a, b, cum = {}, {}, 0
		for _, p in ipairs(panels) do
			if #a == 0 or cum + weight(p) / 2 < total / 2 then
				a[#a + 1] = p
				cum = cum + weight(p)
			else
				b[#b + 1] = p
			end
		end
		if #b == 0 then
			b[1] = table.remove(a)
		end
		return { a, b }
	end

	for i, tab in ipairs(SPEC.tabs) do
		local meta = TAB_META[tab.id] or DEFAULT_META
		local page = newPage(tab.id)
		local columns = splitColumns(tab)
		local cols = newColumns(page, #columns)
		for ci, colPanels in ipairs(columns) do
			for pi, panelSpec in ipairs(colPanels) do
				buildPanel(cols[ci], panelSpec, pi, i)
			end
		end
		addTab(i, tab.id, tab.label, meta, page)
	end

	-- Config tab (not in the UI spec): settings file and script control.
	do
		local i = #SPEC.tabs + 1
		local page = newPage("config")
		local cols = newColumns(page, 1)
		buildActionPanel(cols[1], "Settings", 1, i, {
			{
				label = "Reset to defaults",
				build = function(f)
					local b = button(f, "Reset", { Name = "Reset", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(84, 26), ZIndex = 3 })
					corner(b, 8)
					stroke(b)
					b.Activated:Connect(function()
						closePopup()
						mergeInto(state.cfg, defaults)
						refreshAll()
						pendingAt = os.clock()
						status.Text = "defaults restored"
					end)
				end,
			},
			{
				label = "Legit preset (video)",
				build = function(f)
					local b = button(f, "Apply", { Name = "LegitPreset", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(84, 26), ZIndex = 3 })
					corner(b, 8)
					stroke(b)
					b.Activated:Connect(function()
						closePopup()
						mergeInto(state.cfg.combat.aimbot, defaults.combat.aimbot)
						mergeInto(state.cfg.visual, defaults.visual)
						mergeInto(state.cfg, LEGIT_PRESET)
						validate(state.cfg, defaults)
						refreshAll()
						pendingAt = os.clock()
						status.Text = "legit preset applied"
					end)
				end,
			},
			{
				label = "Unload script",
				build = function(f)
					local b = button(f, "Unload", { Name = "Unload", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(84, 26), ZIndex = 3, TextColor3 = C.bad })
					corner(b, 8)
					stroke(b)
					b.Activated:Connect(function()
						env.unload("menu")
					end)
				end,
			},
			{
				label = "Settings file",
				build = function(f)
					label(f, (type(writefile) == "function") and SAVE_FILE or "unavailable (no writefile)", {
						AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(190, 20), TextColor3 = C.muted,
						TextXAlignment = Enum.TextXAlignment.Right, TextSize = 12, ZIndex = 2,
					})
				end,
			},
			{
				label = "Menu key",
				build = function(f)
					label(f, "RightShift / Insert", {
						AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(190, 20), TextColor3 = C.muted,
						TextXAlignment = Enum.TextXAlignment.Right, TextSize = 12, ZIndex = 2,
					})
				end,
			},
		})
		addTab(i, "config", "Config", TAB_META.config, page)
	end

	-- Search: shows only matching rows (a panel title match shows the whole panel), jumps to the first tab that has a match.
	local function applyFilter()
		local q = string.match(string.lower(search.Text), "^%s*(.-)%s*$") or ""
		local hits = {}
		for _, pe in ipairs(panelEntries) do
			local titleHit = q ~= "" and string.find(pe.title, q, 1, true) ~= nil
			local any = false
			local firstSub = nil
			for _, e in ipairs(pe.entries) do
				local hit = q == "" or titleHit or string.find(e.text, q, 1, true) ~= nil
				e.frame.Visible = hit
				if hit then
					any = true
					if not firstSub and e.sub then
						firstSub = e.sub
					end
				end
			end
			pe.section.Visible = q == "" or any
			if q ~= "" and any then
				hits[pe.tab] = true
				if firstSub and pe.pickSub then
					pe.pickSub(firstSub)
				end
			end
		end
		if q ~= "" and not hits[currentTab] then
			for i = 1, #tabInfos do
				if hits[i] then
					selectTab(i)
					break
				end
			end
		end
		refreshDividers()
	end
	search:GetPropertyChangedSignal("Text"):Connect(applyFilter)

	refreshDividers()
	selectTab(1)

	-- ------------------------------------------------------------ window buttons
	closeBtn.Activated:Connect(function()
		closePopup()
		gui.Enabled = false
	end)

	minBtn.Activated:Connect(function()
		setMinimized(not minimized)
	end)

	-- Menu key and the debounce of applying changes.
	connections[#connections + 1] = UserInputService.InputBegan:Connect(function(input)
		if state.uiListening or UserInputService:GetFocusedTextBox() ~= nil then
			return
		end
		if input.UserInputType == Enum.UserInputType.Keyboard and TOGGLE_KEYS[input.KeyCode.Name] then
			closePopup()
			gui.Enabled = not gui.Enabled
		end
	end)

	connections[#connections + 1] = RunService.Heartbeat:Connect(function()
		if pendingAt and os.clock() - pendingAt >= APPLY_DELAY then
			applyNow()
			status.Text = "applied"
		end
	end)

	state.unloadHooks = state.unloadHooks or {}
	state.unloadHooks[#state.unloadHooks + 1] = function()
		stopListening()
		closePopup()
		gui:Destroy()
	end

	print("[panel] menu ready. Toggle it with RightShift or Insert. Settings are saved to "
		.. ((type(writefile) == "function") and SAVE_FILE or "(nowhere: this executor has no writefile)"))
	return { gui = gui, window = win, selectTab = selectTab, commit = commit, applyNow = applyNow, validate = validate, mergeInto = mergeInto }
end

			end)()
			createMenu({
				state = state,
				caps = caps,
				connections = connections,
				resetTransient = resetTransient,
				unload = unload,
				vkDown = vkDown,
				SIDE_BUTTON_VK = SIDE_BUTTON_VK,
				HttpService = HttpService,
				UserInputService = UserInputService,
				RunService = RunService,
				LocalPlayer = LocalPlayer,
				applyStreamproof = STREAMPROOF.set,
			})
		end)
	end
else
	task.spawn(function()
		local failures = 0
		local lastReport = os.clock()
		while state.live do
			if pollOnce() then
				failures = 0
			else
				failures = failures + 1
				if failures == 5 then
					warn("[panel] cannot reach " .. PANEL_URL .. " (5 failed polls in a row), still retrying")
				end
			end
			if os.clock() - lastReport > REPORT_SECONDS then
				lastReport = os.clock()
				sendReport()
			end
			task.wait(failures > 5 and 5 or POLL_SECONDS)
		end
	end)
end

print("[panel] started. HttpGet=" .. tostring(caps.httpGet) .. " request=" .. tostring(caps.request)
	.. " Drawing=" .. tostring(caps.drawing) .. " press=" .. tostring(caps.press))
