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
local EMBEDDED_CONFIG = [==[
{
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
      "method": "Mouse",
      "teamCheck": false,
      "stickyAim": true,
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
  "rage": {
    "silentAim": {
      "enabled": false,
      "wallbang": true,
      "teamCheck": false,
      "hitLocation": {
        "part": "Head"
      },
      "fov": {
        "enabled": true,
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
  }
}
]==]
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

-- The helpers live in a do-block: the main chunk is close to the 200-locals limit, so they must not take top-level local slots.
local stepAimbot
do
	-- Sticky Aim: once a target is locked it stays the target while the aimbot is active, even if somebody else gets closer to the cursor.
	-- It is released when the target dies or leaves, leaves the screen, fails Team / Visible Check, drifts further than STICKY_FOV_SLACK
	-- times the FOV radius from the cursor (FOV on), or when the aimbot stops (key released, feature off). Not used in Manual mode,
	-- which already keeps its own lock. STICKY_FOV_SLACK is my starting value, not tuned.
	local STICKY_FOV_SLACK = 1.5

	-- Mouse method: one mouse pixel does not move the target one screen pixel (camera sensitivity, shift lock), so the response is
	-- measured from frame to frame (gain = screen pixels the target moved per mouse pixel sent) and the command is divided by it.
	-- That way "close all of the distance" really lands on the target, and a smaller fraction closes exactly that part of it.
	-- Until the first measurement only MOUSE_PROBE_FRACTION of the distance is sent. All four values are uncalibrated starting points.
	local MOUSE_PROBE_FRACTION = 0.25
	local MOUSE_GAIN_MIN, MOUSE_GAIN_MAX = 0.05, 20
	local MOUSE_GAIN_BLEND = 0.3
	local MOUSE_STEP_MAX = 800
	local MOUSE_MEASURE_WINDOW = 0.1
	local MOUSE_MEASURE_MIN_SQ = 9

	local function releaseAim()
		state.aimLock = nil
		state.mouseAim = nil
		state.mouseRes = nil
	end

	local function stickyTarget(a, teamCheck)
		local ent = state.aimLock
		if ent == nil or not validEntity(ent) or (teamCheck and sameTeam(ent)) then
			return nil
		end
		local v, on = Camera:WorldToViewportPoint(ent.root.Position)
		if not on then
			return nil
		end
		if a.fov.enabled then
			local m = UserInputService:GetMouseLocation()
			if (Vector2.new(v.X, v.Y) - m).Magnitude > fovRadius(a.fov) * STICKY_FOV_SLACK then
				return nil
			end
		end
		if requireVisible() and not visibleFromCamera(ent.root) then
			return nil
		end
		return ent
	end

	-- fx / fy: the fraction of the remaining distance to close this frame, per axis (1 = lock on the target).
	local function stepMouseAim(ent, v, fx, fy)
		local m = UserInputService:GetMouseLocation()
		local ex, ey = v.X - m.X, v.Y - m.Y
		local now = os.clock()
		local ma = state.mouseAim
		if ma and ma.model == ent.model and now - ma.at <= MOUSE_MEASURE_WINDOW then
			local cc = ma.cx * ma.cx + ma.cy * ma.cy
			if cc >= MOUSE_MEASURE_MIN_SQ then
				local obs = ((ma.ex - ex) * ma.cx + (ma.ey - ey) * ma.cy) / cc
				if obs == obs and obs > MOUSE_GAIN_MIN and obs < MOUSE_GAIN_MAX then
					local g = state.mouseGain
					state.mouseGain = g and (g + (obs - g) * MOUSE_GAIN_BLEND) or obs
				end
			end
		end
		local gain = state.mouseGain
		if not gain then
			fx, fy = math.min(fx, MOUSE_PROBE_FRACTION), math.min(fy, MOUSE_PROBE_FRACTION)
			gain = 1
		end
		local res = state.mouseRes
		if not res then
			res = { x = 0, y = 0 }
			state.mouseRes = res
		end
		-- mousemoverel may truncate fractions: send whole pixels and carry the remainder to the next frame.
		local wx = math.clamp(ex * fx / gain + res.x, -MOUSE_STEP_MAX, MOUSE_STEP_MAX)
		local wy = math.clamp(ey * fy / gain + res.y, -MOUSE_STEP_MAX, MOUSE_STEP_MAX)
		local sx, sy = math.floor(wx + 0.5), math.floor(wy + 0.5)
		res.x, res.y = wx - sx, wy - sy
		state.mouseAim = { model = ent.model, at = now, ex = ex, ey = ey, cx = sx, cy = sy }
		if sx ~= 0 or sy ~= 0 then
			mousemoverel(sx, sy)
		end
	end

	function stepAimbot()
		local a = state.cfg.combat.aimbot
		if not a.enabled then
			releaseAim()
			return
		end
		if a.activation.enabled and not isActive("aimbot", a.activation.settings) then
			releaseAim()
			return
		end
		if not a.checks[cameraMode()] then
			releaseAim()
			return
		end
		local teamCheck = a.teamCheck == true
		local ent
		if a.stickyAim ~= false and state.cfg.main.selection.mode ~= "Manual" then
			ent = stickyTarget(a, teamCheck)
			if ent then
				markTarget(ent)
			else
				ent = targetFor(a.fov, nil, teamCheck)
			end
			state.aimLock = ent
		else
			state.aimLock = nil
			ent = targetFor(a.fov, nil, teamCheck)
		end
		if not ent then
			state.mouseAim = nil
			return
		end
		local pos = aimPosition(aimPart(ent, a.hitLocation), ent, a.prediction)
		local style = Enum.EasingStyle[a.easingStyle]
		local direction = Enum.EasingDirection[a.easingDirection]
		-- Smoothness off: total lock, the aim lands on the target at once. On: each axis closes 1 / value of the remaining way per step
		-- (value 1 is still a lock, a bigger value is softer), then the fraction goes through the easing curve.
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
				stepMouseAim(ent, v, ax, ay)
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
	local silent = cfg.rage and cfg.rage.silentAim
	if silent then
		entries[#entries + 1] = { id = "silent", on = silent.enabled, fov = silent.fov }
	end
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
-- Each one draws only while visual.esp.enabled is on, and its own switch is on too.
-- If visual.esp.activation is on, its key gates all of them as well. Players only (plus yourself with Self ESP).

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

-- Screen rectangle (x, y, w, h) from the extremes of a set of projected points; nil when no point was usable (the extremes are
-- still math.huge / -math.huge) or any extreme is not finite.
local function rectFromBounds(minX, minY, maxX, maxY)
	if not (isFinite(minX) and isFinite(minY) and isFinite(maxX) and isFinite(maxY)) or maxX < minX or maxY < minY then
		return nil
	end
	return minX, minY, maxX - minX, maxY - minY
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

-- ESP Team Check. While LocalPlayer.Team is set the game uses Roblox teams and Player.Team decides (sameTeam). While it is nil,
-- a team stored as an attribute or a value object on the player or its character is compared instead.
-- TEAM_FIELD_NAMES is a list of guesses, NOT verified for this game: the first name that exists with a non-empty value wins. Replace it with
-- the real field name once it is known (see the diagnostic recipe).
-- The lookup helpers live in a do-block: the main chunk is close to the 200-locals limit.
local customTeamOf
do
	local TEAM_FIELD_NAMES = { "Team", "team", "TeamName", "Crew", "crew", "Clan", "clan" }
	-- When none of those names exists, the player is searched for any attribute or value object whose name CONTAINS one of these
	-- fragments (also inside Folder / Configuration children, TEAM_SCAN_DEPTH levels down). Guesses too, NOT verified for this game.
	local TEAM_FRAGMENTS = { "team", "crew", "clan", "gang", "squad", "faction" }
	local TEAM_SCAN_DEPTH = 3
	local TEAM_CACHE_SECONDS = 1
	local teamCache = setmetatable({}, { __mode = "k" })

	-- 0 counts as "no team" (the usual default of a numeric team field).
	local function emptyTeamValue(v)
		return v == nil or v == "" or v == false or v == 0
	end

	-- Returns the team value and where it was found (for the console message), or nil.
	local function fieldTeam(inst)
		if not inst then
			return nil
		end
		for _, fieldName in ipairs(TEAM_FIELD_NAMES) do
			local a = inst:GetAttribute(fieldName)
			if not emptyTeamValue(a) then
				return a, inst:GetFullName() .. "@" .. fieldName
			end
			local child = inst:FindFirstChild(fieldName)
			if child and child:IsA("ValueBase") then
				local value = child.Value
				if not emptyTeamValue(value) then
					return value, child:GetFullName()
				end
			end
		end
		return nil
	end

	local function looksLikeTeamName(name)
		local lower = string.lower(name)
		for _, fragment in ipairs(TEAM_FRAGMENTS) do
			if string.find(lower, fragment, 1, true) then
				return true
			end
		end
		return false
	end

	local function scanTeam(root, depth)
		if not root then
			return nil
		end
		for name, value in pairs(root:GetAttributes()) do
			if looksLikeTeamName(name) and not emptyTeamValue(value) then
				return value, root:GetFullName() .. "@" .. name
			end
		end
		for _, child in ipairs(root:GetChildren()) do
			if child:IsA("ValueBase") then
				if looksLikeTeamName(child.Name) then
					local value = child.Value
					if not emptyTeamValue(value) then
						return value, child:GetFullName()
					end
				end
			elseif depth > 0 and (child:IsA("Folder") or child:IsA("Configuration")) then
				local value, label = scanTeam(child, depth - 1)
				if value ~= nil then
					return value, label
				end
			end
		end
		return nil
	end

	function customTeamOf(player)
		local now = os.clock()
		local c = teamCache[player]
		if not c or now - c.at >= TEAM_CACHE_SECONDS then
			local ch = player.Character
			local value, label = fieldTeam(player)
			if value == nil then
				value, label = fieldTeam(ch)
			end
			if value == nil then
				value, label = scanTeam(player, TEAM_SCAN_DEPTH)
			end
			if value == nil then
				value, label = scanTeam(ch, 1)
			end
			c = { at = now, value = value == nil and false or value, label = label }
			teamCache[player] = c
		end
		return c.value or nil, c.label
	end
end

-- The first time it finds no team field (for example while you are in a lobby), it prints every attribute and value object found on
-- LocalPlayer, its character and one other player (TEAM_DUMP_MAX lines each), then again every TEAM_DUMP_EVERY seconds up to
-- TEAM_DUMP_TIMES times, so a match that starts later still gets a dump. Read-only: it changes nothing.
local TEAM_DUMP_MAX, TEAM_DUMP_EVERY, TEAM_DUMP_TIMES = 80, 20, 4

local function espSameTeam(ent)
	if LocalPlayer.Team ~= nil then
		warnOnce("espTeamRoblox", "ESP Team Check compares Player.Team (yours: " .. tostring(LocalPlayer.Team.Name) .. ")")
		return sameTeam(ent)
	end
	local mine, label = customTeamOf(LocalPlayer)
	if mine == nil then
		warnOnce("espTeamNone", "ESP Team Check: no team field found on LocalPlayer (no Roblox team, and no attribute or value with team, crew, clan, gang, squad or faction in its name), so nobody counts as a teammate. Dumping the fields it can see, send me that log from inside a match.")
		local now = os.clock()
		state.teamDumps = state.teamDumps or 0
		if state.teamDumps < TEAM_DUMP_TIMES and now - (state.teamDumpAt or -math.huge) >= TEAM_DUMP_EVERY then
			state.teamDumpAt = now
			state.teamDumps = state.teamDumps + 1
			local function dump(root, depth, out)
				for name, value in pairs(root:GetAttributes()) do
					out[#out + 1] = root:GetFullName() .. "@" .. name .. " = " .. tostring(value)
				end
				for _, child in ipairs(root:GetChildren()) do
					if #out >= TEAM_DUMP_MAX then
						return
					end
					if child:IsA("ValueBase") then
						out[#out + 1] = child:GetFullName() .. " (" .. child.ClassName .. ") = " .. tostring(child.Value)
					elseif depth > 0 and (child:IsA("Folder") or child:IsA("Configuration")) then
						dump(child, depth - 1, out)
					end
				end
			end
			local roots = { { LocalPlayer, 3 }, { LocalPlayer.Character, 1 }, { ent.player, 3 }, { ent.player.Character, 1 } }
			local out = {}
			for _, r in ipairs(roots) do
				if r[1] then
					dump(r[1], r[2], out)
				end
			end
			print("[panel] team fields seen (dump " .. state.teamDumps .. "/" .. TEAM_DUMP_TIMES .. ", LocalPlayer.Team = nil):\n" .. (#out > 0 and table.concat(out, "\n") or "(none)"))
		end
		return false
	end
	warnOnce("espTeamSrc", "ESP Team Check compares " .. tostring(label) .. " (yours: " .. tostring(mine) .. ")")
	return customTeamOf(ent.player) == mine
end

-- Render Distance 0 means no limit. Team Check hides teammates (espSameTeam).
local function passesFilters(ent, esp, dist)
	if esp.renderDistance > 0 and dist > esp.renderDistance then
		return false
	end
	if esp.teamCheck and not ent.isSelf and espSameTeam(ent) then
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

-- Fallback when the model has no usable body part: height from bodyBounds (or the root), width BOX_ASPECT of the height.
-- Same return values as entityRect.
local function entityRectFromHeight(ent)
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

local BOX_CORNERS = {
	{ -1, -1, -1 }, { -1, -1, 1 }, { -1, 1, -1 }, { -1, 1, 1 },
	{ 1, -1, -1 }, { 1, -1, 1 }, { 1, 1, -1 }, { 1, 1, 1 },
}

-- Sizing Type "Bounding": the screen rectangle around the eight corners of every visible body part (direct BasePart children, not
-- HumanoidRootPart), so the box follows the pose: tall when standing, wide when lying down. Corners behind the camera are skipped.
-- Returns x, y, w, h, bodyStuds (box height in studs at the player's depth, for the head dot size), or nil (root behind the camera,
-- not finite, under 1 px).
local function entityRect(ent)
	local rootView = Camera:WorldToViewportPoint(ent.root.Position)
	if rootView.Z <= 0 then
		return nil
	end
	local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
	for _, part in ipairs(ent.model:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Transparency < 1 then
			local cf, half = part.CFrame, part.Size / 2
			for _, c in ipairs(BOX_CORNERS) do
				local v = Camera:WorldToViewportPoint(cf:PointToWorldSpace(Vector3.new(half.X * c[1], half.Y * c[2], half.Z * c[3])))
				if v.Z > 0 and isFinite(v.X) and isFinite(v.Y) then
					minX, minY = math.min(minX, v.X), math.min(minY, v.Y)
					maxX, maxY = math.max(maxX, v.X), math.max(maxY, v.Y)
				end
			end
		end
	end
	local x, y, w, h = rectFromBounds(minX, minY, maxX, maxY)
	if not x then
		return entityRectFromHeight(ent)
	end
	if w < 1 or h < 1 or w > 20000 or h > 20000 then
		return nil
	end
	local pixelsPerStud = Camera.ViewportSize.Y / (2 * math.tan(math.rad(Camera.FieldOfView) / 2) * rootView.Z)
	return x, y, w, h, h / pixelsPerStud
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
	-- Nothing of the ESP draws unless ESP "Enabled" is on (and its key, when "Use a key" is on).
	local espOn = esp.enabled and keyOk
	guard("chams", stepChams, cfg, espOn)
	if not caps.drawing then
		return
	end

	local seen = {}
	local color = colorFromHex(cfg.main.display.primaryColor)

	if espOn then
		local p = esp.urbanReload.players
		if p.enabled then
			for _, ent in ipairs(playerEntities()) do
				local shown = not (esp.teamCheck and espSameTeam(ent))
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

	guard("entityVisuals", stepEntityVisuals, cfg, espOn)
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
	local sa = cfg.rage and cfg.rage.silentAim
	if sa and sa.enabled then
		add("Silent Aim: hooks Workspace:Raycast (through hookmetamethod, or getrawmetatable + setreadonly, or hookfunction, whichever the executor has) and redirects long rays that start near your camera. It only works if this game fires its shots with Workspace:Raycast and the server accepts the result; neither is verified. The console prints a line the first time a ray is redirected")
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
	if entityOn and not v.esp.enabled then
		add("Visual (Box, Name, Indicators, Health, Tracer, Chams): nothing is drawn until ESP 'Enabled' is on")
	end
	if entityOn and v.esp.teamCheck then
		add("Visual Team Check: compares Player.Team; with no Roblox teams it compares an attribute or value found by name (TEAM_FIELD_NAMES, then names containing team / crew / clan / gang / squad / faction; guesses, unverified for this game). The console prints which field it uses")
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

-- ---------------------------------------------------------------- Silent Aim (Rage tab)
-- Hooks Workspace:Raycast. A ray that looks like a weapon shot (long, starting near the camera, not made by this script) is aimed at the
-- chosen target instead, so the camera never moves. With Wallbang the ray's filter is replaced by an Include filter holding only the
-- target's character, so walls cannot block it. Only Workspace:Raycast is covered: a game that shoots with another API (FindPartOnRay,
-- a remote that sends its own hit data) is not affected, and a server that re-checks the shot can still reject it. NOT verified for Rivals:
-- the console prints a line the first time a ray is redirected; no line after you shoot means the game does not use this path.
-- SILENT_MIN_RAY and SILENT_MAX_ORIGIN are my starting values to tell shots from other raycasts, uncalibrated.
-- The hook is installed once per executor session and stays in place after unload as a pass-through (genv.__PANEL_SILENT.handler = nil).
-- Its own function (not a do-block): the main chunk is at the 200-locals limit, a function has its own.
;(function()
	local SILENT_MIN_RAY = 30
	local SILENT_MAX_ORIGIN = 30
	local silentParams = RaycastParams.new()
	silentParams.FilterType = Enum.RaycastFilterType.Include

	local function silentConfig()
		local r = state.cfg and state.cfg.rage
		local s = r and r.silentAim
		if s and s.enabled then
			return s
		end
		return nil
	end

	local function pickSilent(s)
		local m = UserInputService:GetMouseLocation()
		local radius = fovRadius(s.fov)
		local needVisible = (not s.wallbang) and requireVisible()
		local best, bestD
		for _, ent in ipairs(playerEntities()) do
			if not (s.teamCheck and espSameTeam(ent)) then
				local v, on = Camera:WorldToViewportPoint(ent.root.Position)
				if on then
					local d = (Vector2.new(v.X, v.Y) - m).Magnitude
					if d <= radius and (bestD == nil or d < bestD) and ((not needVisible) or visibleFromCamera(ent.root)) then
						best, bestD = ent, d
					end
				end
			end
		end
		return best
	end

	-- Returns the replacement origin, direction and params, or nil to leave the ray alone.
	local function redirect(origin, direction, params)
		if not state.live then
			return nil
		end
		local s = silentConfig()
		local ent = state.silentTarget
		if params == rayParams then
			return nil -- this script's own rays (visibility, Click TP, Float) all use rayParams
		end
		if not s or not ent or not validEntity(ent) or not Camera then
			return nil
		end
		if direction.Magnitude < SILENT_MIN_RAY or (origin - Camera.CFrame.Position).Magnitude > SILENT_MAX_ORIGIN then
			return nil
		end
		local part = aimPart(ent, s.hitLocation)
		if not part then
			return nil
		end
		local to = part.Position - origin
		local dist = to.Magnitude
		if dist < 1e-3 then
			return nil
		end
		local newParams = params
		if s.wallbang then
			silentParams.FilterDescendantsInstances = { ent.model }
			newParams = silentParams
		end
		warnOnce("silentFirst", "Silent Aim: redirected a Raycast (length " .. string.format("%.0f", direction.Magnitude) .. ") to " .. ent.player.Name)
		return origin, to.Unit * math.max(direction.Magnitude, dist + 5), newParams
	end

	-- Which executor functions exist is read from the script's own environment, then the first usable hook path is taken:
	--   1. hookmetamethod on game.__namecall (needs getnamecallmethod)
	--   2. getrawmetatable(game) + setreadonly, replacing __namecall by hand (needs getnamecallmethod)
	--   3. hookfunction on Workspace.Raycast
	-- checkcaller is used when present; without it the script's own rays are skipped by their shared rayParams object.
	local envT = (pcall(getfenv) and getfenv()) or genv
	local have = {}
	local haveText = {}
	for _, name in ipairs({ "hookmetamethod", "getnamecallmethod", "setnamecallmethod", "checkcaller", "hookfunction", "getrawmetatable", "setreadonly", "newcclosure" }) do
		have[name] = isFn(envT[name])
		haveText[#haveText + 1] = name .. "=" .. tostring(have[name])
	end
	caps.silentHave = table.concat(haveText, ", ")

	local bridge = genv.__PANEL_SILENT
	if not bridge then
		local fresh = { handler = nil, hooked = false, how = nil }
		local wrap = have.newcclosure and newcclosure or function(f)
			return f
		end

		-- Returns the replacement origin, direction and params, or nil to leave the call alone.
		local function rewrite(origin, direction, params)
			local handler = fresh.handler
			if not handler or typeof(origin) ~= "Vector3" or typeof(direction) ~= "Vector3" then
				return nil
			end
			if have.checkcaller and checkcaller() then
				return nil
			end
			local okRedirect, o, d, p = pcall(handler, origin, direction, params)
			if okRedirect and o then
				return o, d, p
			end
			return nil
		end

		local function viaNamecall(install)
			local old
			old = install(wrap(function(self, ...)
				local method = getnamecallmethod()
				if method == "Raycast" and fresh.handler and self == Workspace then
					local o, d, p = rewrite(...)
					if have.setnamecallmethod then
						setnamecallmethod(method)
					end
					if o then
						return old(self, o, d, p)
					end
				end
				return old(self, ...)
			end))
			return old
		end

		local okHook, errHook = false, "no usable hook function"
		if have.hookmetamethod and have.getnamecallmethod then
			okHook, errHook = pcall(function()
				viaNamecall(function(f)
					return hookmetamethod(game, "__namecall", f)
				end)
			end)
			fresh.how = "hookmetamethod(__namecall)"
		end
		if not okHook and have.getrawmetatable and have.setreadonly and have.getnamecallmethod then
			okHook, errHook = pcall(function()
				local mt = getrawmetatable(game)
				viaNamecall(function(f)
					local orig = mt.__namecall
					setreadonly(mt, false)
					mt.__namecall = f
					setreadonly(mt, true)
					return orig
				end)
			end)
			fresh.how = "getrawmetatable(__namecall)"
		end
		if not okHook and have.hookfunction then
			okHook, errHook = pcall(function()
				local old
				old = hookfunction(Workspace.Raycast, wrap(function(self, ...)
					if self == Workspace and fresh.handler then
						local o, d, p = rewrite(...)
						if o then
							return old(self, o, d, p)
						end
					end
					return old(self, ...)
				end))
			end)
			fresh.how = "hookfunction(Workspace.Raycast)"
		end
		if okHook then
			fresh.hooked = true
			genv.__PANEL_SILENT = fresh
			bridge = fresh
			print("[panel] Silent Aim hook installed via " .. fresh.how)
		else
			warn("[panel] Silent Aim: no hook could be installed (" .. tostring(errHook) .. "). Executor functions seen: " .. caps.silentHave)
		end
	end
	if bridge then
		bridge.handler = redirect
		state.unloadHooks = state.unloadHooks or {}
		state.unloadHooks[#state.unloadHooks + 1] = function()
			bridge.handler = nil
		end
	end
	caps.silentHook = bridge ~= nil and bridge.hooked == true

	connections[#connections + 1] = RunService.RenderStepped:Connect(function()
		if not state.live then
			return
		end
		local s = silentConfig()
		if not s or not Camera then
			state.silentTarget = nil
			return
		end
		if not caps.silentHook then
			warnOnce("silentHook", "Silent Aim is on but no hook could be installed, so nothing is redirected. Executor functions seen: " .. tostring(caps.silentHave))
			return
		end
		guard("silentAim", function()
			state.silentTarget = pickSilent(s)
		end)
	end)
end)()

local function resetTransient()
	state.manualLock = nil
	state.aimLock, state.mouseAim, state.mouseRes = nil, nil, nil
	state.silentTarget = nil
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
-- In-game menu for the standalone build, drawn with the Sample UI library (embedded below as LIB_SOURCE and compiled with loadstring).
-- The menu is generated from the UI spec (same tabs, panels and controls as before). It edits state.cfg in place; the features read
-- state.cfg every frame, so changes are live. Everything outside the library is plain Lua 5.1 syntax; the library itself is Luau.

local SPEC_JSON = [==[{"tabs":[{"id":"combat","label":"Combat","columns":[[{"path":"combat.aimbot","title":"Aimbot","subtabs":[{"name":"Aimbot","rows":[{"k":"check","path":"combat.aimbot.enabled","label":"On","sw":[]},{"k":"enum","path":"combat.aimbot.method","label":"Method","options":["Camera","Mouse"]},{"k":"enum","path":"combat.aimbot.hitLocation.part","label":"Aim at","options":["Head","Body","Left Leg","Right Leg","Left Arm","Right Arm","Closest Part"],"help":"Closest Part picks, every time, the body part nearest to your cursor (head, torso, arms or legs)."},{"k":"check","path":"combat.aimbot.teamCheck","label":"Team Check","sw":[],"help":"Skips your teammates (Player.Team) when the aimbot picks a target. In a game without teams nobody counts as a teammate."},{"k":"check","path":"combat.aimbot.stickyAim","label":"Sticky Aim","sw":[],"help":"Keeps the target you locked while the key is held, even if someone else gets closer to the cursor or enters the FOV."},{"k":"check","path":"combat.aimbot.activation.enabled","label":"Use a key","sw":[]},{"k":"bind","path":"combat.aimbot.activation.settings","label":"Key"}],"hint":"Pulls your aim toward the target. Use a key off means always on."},{"name":"Prediction","rows":[{"k":"check","path":"combat.aimbot.prediction.enabled","label":"Enabled","sw":[],"help":"Aims ahead of a moving target: the target velocity divided by X (horizontal) and Y (vertical) is added to the aim point. A bigger number predicts less."},{"k":"slider","path":"combat.aimbot.prediction.settings.x","label":"X (Division)","min":1,"max":20,"step":0.01},{"k":"slider","path":"combat.aimbot.prediction.settings.y","label":"Y (Division)","min":1,"max":20,"step":0.01}]},{"name":"Smoothness","rows":[{"k":"check","path":"combat.aimbot.smoothness.enabled","label":"Enabled","sw":[]},{"k":"slider","path":"combat.aimbot.smoothness.x","label":"Smoothness X","min":1,"max":20,"step":0.1},{"k":"slider","path":"combat.aimbot.smoothness.y","label":"Smoothness Y","min":1,"max":20,"step":0.1}]},{"name":"FOV","rows":[{"k":"check","path":"combat.aimbot.fov.enabled","label":"Enabled","sw":[{"path":"combat.aimbot.fov.color","label":"Color"},{"path":"combat.aimbot.fov.fillColor","label":"Fill color","op":"combat.aimbot.fov.fillOpacity"}]},{"k":"check","path":"combat.aimbot.fov.glow","label":"Glow","sw":[]},{"k":"check","path":"combat.aimbot.fov.filled","label":"Filled","sw":[]},{"k":"slider","path":"combat.aimbot.fov.size.x","label":"Size","min":1,"max":1000,"step":1},{"k":"enum","path":"combat.aimbot.fov.style","label":"Style","options":["Smooth"]}]}]},{"path":"combat.triggerBot","title":"Trigger Bot","hint":"Clicks for you while an enemy is under the cursor. Hitbox Mul 1.00 is the real hitbox; higher makes enemies easier to hit.","rows":[{"k":"check","path":"combat.triggerBot.enabled","label":"Enabled","sw":[]},{"k":"check","path":"combat.triggerBot.visibleCheck","label":"Visible Check","sw":[]},{"k":"check","path":"combat.triggerBot.teamCheck","label":"Team Check","sw":[]},{"k":"slider","path":"combat.triggerBot.hitboxMul","label":"Hitbox Mul","min":1,"max":5,"step":0.01},{"k":"slider","path":"combat.triggerBot.delayMs","label":"Delay (ms)","min":0,"max":500,"step":1},{"k":"slider","path":"combat.triggerBot.releaseMs","label":"Release (ms)","min":0,"max":500,"step":1},{"k":"slider","path":"combat.triggerBot.clickCooldown","label":"Seconds between clicks","min":0,"max":1,"step":0.01},{"k":"check","path":"combat.triggerBot.activation.enabled","label":"Use a key","sw":[]},{"k":"bind","path":"combat.triggerBot.activation.settings","label":"Key"}]},{"path":"combat.hitboxExpander","title":"Hitbox Expander","hint":"Makes enemy hitboxes bigger.","rows":[{"k":"check","path":"combat.hitboxExpander.enabled","label":"On","sw":[]},{"k":"check","path":"combat.hitboxExpander.targetOnly","label":"Only my target","sw":[]},{"k":"enum","path":"combat.hitboxExpander.type","label":"Mode","options":["Multiply","Set"]},{"k":"slider","path":"combat.hitboxExpander.size.x","label":"Size X","min":1,"max":50,"step":0.5},{"k":"slider","path":"combat.hitboxExpander.size.y","label":"Size Y","min":1,"max":50,"step":0.5},{"k":"slider","path":"combat.hitboxExpander.size.z","label":"Size Z","min":1,"max":50,"step":0.5},{"k":"check","path":"combat.hitboxExpander.activation.enabled","label":"Use a key","sw":[]},{"k":"bind","path":"combat.hitboxExpander.activation.settings","label":"Key"}]}]]},{"id":"character","label":"Movement","columns":[[{"path":"character.movement","title":"Movement","hint":"Speed Amount and Fly Amount multiply your walk speed: 1 is normal, 2 is double. Height is studs above the floor. Right-click a key to pick Hold / Toggle / Always / Click.","rows":[{"k":"check","path":"character.movement.noClip.enabled","label":"No-Clip","sw":[],"bind":"character.movement.noClip.activation"},{"k":"check","path":"character.movement.infJump.enabled","label":"Inf Jump","sw":[],"help":"Lets you jump again while you are in the air."},{"k":"check","path":"character.movement.clickTp.enabled","label":"Click TP","sw":[],"bind":"character.movement.clickTp.activation"},{"k":"check","path":"character.movement.speed.enabled","label":"Speed","sw":[],"bind":"character.movement.speed.activation"},{"k":"enum","path":"character.movement.speed.method","label":"Speed Method","options":["Velocity"]},{"k":"slider","path":"character.movement.speed.amount","label":"Speed Amount","min":1,"max":10,"step":0.1},{"k":"check","path":"character.movement.flight.enabled","label":"Flight","sw":[],"bind":"character.movement.flight.activation"},{"k":"enum","path":"character.movement.flight.method","label":"Fly Method","options":["Velocity"]},{"k":"slider","path":"character.movement.flight.amount","label":"Fly Amount","min":1,"max":10,"step":0.1},{"k":"check","path":"character.movement.jump.enabled","label":"Jump","sw":[],"tone":"warn"},{"k":"slider","path":"character.movement.jump.power","label":"Jump Power","min":0,"max":500,"step":1},{"k":"check","path":"character.movement.float.enabled","label":"Float","sw":[],"tone":"warn"},{"k":"slider","path":"character.movement.float.height","label":"Height","min":1,"max":20,"step":0.5}]}]]},{"id":"rage","label":"Rage","columns":[[{"path":"rage.silentAim","title":"Silent Aim","hint":"Redirects the game's shot raycast to the target without moving your camera. Wallbang makes the shot hit through walls. Needs a hook function from the executor (hookmetamethod, getrawmetatable or hookfunction); whether the game accepts it is not verified.","rows":[{"k":"check","path":"rage.silentAim.enabled","label":"Enabled","sw":[]},{"k":"check","path":"rage.silentAim.wallbang","label":"Wallbang","sw":[],"help":"The redirected ray only collides with the target, so walls in between do not stop it."},{"k":"check","path":"rage.silentAim.teamCheck","label":"Team Check","sw":[]},{"k":"enum","path":"rage.silentAim.hitLocation.part","label":"Aim at","options":["Head","Body","Closest Part"]},{"k":"check","path":"rage.silentAim.fov.enabled","label":"FOV","sw":[{"path":"rage.silentAim.fov.color","label":"Color"}]},{"k":"slider","path":"rage.silentAim.fov.size.x","label":"FOV Size","min":1,"max":1000,"step":1}]}]]},{"id":"visual","label":"Visuals","columns":[[{"path":"visual.esp","title":"ESP","subtabs":[{"name":"ESP","rows":[{"k":"check","path":"visual.esp.enabled","label":"Enabled","sw":[]},{"k":"check","path":"visual.esp.activation.enabled","label":"Use a key","sw":[]},{"k":"bind","path":"visual.esp.activation.settings","label":"Key"},{"k":"check","path":"visual.esp.teamCheck","label":"Team Check","sw":[],"help":"Hides the ESP of your teammates (Player.Team): boxes, names, health, indicators, chams and player boxes. In a game without teams nobody counts as a teammate."},{"k":"check","path":"visual.esp.visibleCheck.enabled","label":"Visible Check","sw":[{"path":"visual.esp.visibleCheck.visibleColor","label":"Visible color"},{"path":"visual.esp.visibleCheck.hiddenColor","label":"Hidden color"}]},{"k":"check","path":"visual.esp.teamBasedColor","label":"Team Based Color","sw":[]},{"k":"check","path":"visual.esp.textGradient","label":"Text Gradient","sw":[]},{"k":"check","path":"visual.esp.textBackground","label":"Text Background","sw":[]},{"k":"check","path":"visual.esp.outline","label":"Outline","sw":[]},{"k":"check","path":"visual.esp.glow","label":"Glow","sw":[]},{"k":"check","path":"visual.esp.selfEsp","label":"Self ESP","sw":[]},{"k":"enum","path":"visual.esp.sizingType","label":"Sizing Type","options":["Bounding"]},{"k":"slider","path":"visual.esp.renderDistance","label":"Render Distance","min":0,"max":10000,"step":50},{"k":"check","path":"visual.esp.urbanReload.players.enabled","label":"Show players","sw":[]},{"k":"slider","path":"visual.esp.urbanReload.players.maxDistance","label":"Player max distance","min":50,"max":5000,"step":50}],"hint":"Draws boxes and names on players and NPCs."},{"name":"Crosshair","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."},{"name":"Misc","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."},{"name":"Flags","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."}]},{"path":"visual.box","title":"Box","rows":[{"k":"check","path":"visual.box.enabled","label":"Enabled","sw":[{"path":"visual.box.color","label":"Box color"},{"path":"visual.box.fillColor","label":"Fill color","op":"visual.box.fillOpacity"}]},{"k":"check","path":"visual.box.fill","label":"Fill Box","sw":[]},{"k":"enum","path":"visual.box.type","label":"Box Type","options":["2D"]}]},{"path":"visual.name","title":"Name","rows":[{"k":"check","path":"visual.name.enabled","label":"Enabled","sw":[{"path":"visual.name.color","label":"Name color"}]},{"k":"enum","path":"visual.name.type","label":"Type","options":["Name"]}]},{"path":"visual.fovCircle","title":"FOV Circle","hint":"Line thickness of every FOV circle. Each circle is turned on in the FOV tab of its feature.","rows":[{"k":"slider","path":"visual.fovCircle.thickness","label":"Line thickness","min":1,"max":10,"step":1}]},{"path":"visual.targetHighlight","title":"Target Highlight","hint":"Marks the target you are aiming at.","rows":[{"k":"check","path":"visual.targetHighlight.enabled","label":"On","sw":[{"path":"visual.targetHighlight.color","label":"Color","op":"visual.targetHighlight.opacity"}]},{"k":"check","path":"visual.targetHighlight.box","label":"Box","sw":[]},{"k":"check","path":"visual.targetHighlight.name","label":"Name","sw":[]}]}],[{"path":"visual.indicators","title":"Indicators","subtabs":[{"name":"Indicators","rows":[{"k":"check","path":"visual.indicators.distance.enabled","label":"Distance","sw":[{"path":"visual.indicators.distance.color","label":"Distance color"}]},{"k":"check","path":"visual.indicators.equippedItem.enabled","label":"Equipped Item","sw":[{"path":"visual.indicators.equippedItem.color","label":"Equipped item color"}]},{"k":"check","path":"visual.indicators.skeleton.enabled","label":"Skeleton","sw":[{"path":"visual.indicators.skeleton.color","label":"Skeleton color"}]},{"k":"check","path":"visual.indicators.headDot.enabled","label":"Head Dot","sw":[{"path":"visual.indicators.headDot.color","label":"Head dot color"}]},{"k":"check","path":"visual.indicators.headDotGlow","label":"Head Dot Glow","sw":[]},{"k":"check","path":"visual.indicators.profilePicture","label":"Profile Picture","sw":[]}]},{"name":"OOF Arrow","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."},{"name":"Radar","rows":[],"hint":"Empty on purpose: this tab was not in the reference screenshots. Send a capture of it to fill it."}]},{"path":"visual.health","title":"Health","rows":[{"k":"check","path":"visual.health.healthBar.enabled","label":"Health Bar","sw":[{"path":"visual.health.healthBar.color","label":"Health bar color"}]},{"k":"check","path":"visual.health.healthBased","label":"Health Based","sw":[]},{"k":"check","path":"visual.health.healthText","label":"Health Text","sw":[]},{"k":"enum","path":"visual.health.textPos","label":"Text Pos","options":["Above Name"]}]},{"path":"visual.chams","title":"Chams","rows":[{"k":"enum","path":"visual.chams.mode","label":"Mode","options":["Default"]},{"k":"check","path":"visual.chams.enabled","label":"Enabled","sw":[{"path":"visual.chams.fillColor","label":"Fill color","op":"visual.chams.fillOpacity"},{"path":"visual.chams.outlineColor","label":"Outline color"}]},{"k":"check","path":"visual.chams.filled","label":"Filled","sw":[]},{"k":"enum","path":"visual.chams.renderingType","label":"Rendering Type","options":["Static"]}]},{"path":"visual.tracer","title":"Tracer","rows":[{"k":"check","path":"visual.tracer.enabled","label":"Enabled","sw":[{"path":"visual.tracer.color","label":"Tracer color"}]},{"k":"enum","path":"visual.tracer.origin","label":"Origin","options":["Top"]}]}]]},{"id":"utilities","label":"Safety","columns":[[{"path":"utilities.panicGround","title":"Panic Key","hint":"Press the key to unload the script.","rows":[{"k":"check","path":"utilities.panicGround.enabled","label":"On","sw":[]},{"k":"key","path":"utilities.panicGround.key","label":"Key"}]},{"path":"utilities.streamproof","title":"Streamproof","hint":"Hides the menu and the overlay from screen capture. Needs the executor call set in STREAMPROOF.apply at the top of the script; until it is set, turning this on only prints candidate functions to the console.","rows":[{"k":"check","path":"utilities.streamproof.enabled","label":"Enabled","sw":[]}]}]]}]}]==]

local LIB_SOURCE = [==[
local uis = game:GetService("UserInputService")
local players = game:GetService("Players")
local ws = game:GetService("Workspace")
local http_service = game:GetService("HttpService")
local gui_service = game:GetService("GuiService")
local lighting = game:GetService("Lighting")
local run = game:GetService("RunService")
local stats = game:GetService("Stats")
local coregui = game:GetService("CoreGui")
local debris = game:GetService("Debris")
local tween_service = game:GetService("TweenService")
local rs = game:GetService("ReplicatedStorage")
local vec2 = Vector2.new
local vec3 = Vector3.new
local dim2 = UDim2.new
local dim = UDim.new
local rect = Rect.new
local cfr = CFrame.new
local color = Color3.new
local rgb = Color3.fromRGB
local hex = Color3.fromHex
local hsv = Color3.fromHSV
local rgbseq = ColorSequence.new
local rgbkey = ColorSequenceKeypoint.new
local camera = ws.CurrentCamera
local lp = players.LocalPlayer
local mouse = lp:GetMouse()
local gui_offset = gui_service:GetGuiInset().Y
local max = math.max
local floor = math.floor
local min = math.min
local abs = math.abs
if getgenv().library then
	getgenv().library:unload()
end
getgenv().library = {
	flags = {},
	config_flags = {},
	connections = {},
	notifications = {},
	instances = {},
	main_frame = {},
	config_holder,
	current_tab,
	current_element_open,
	dock_button_holder,
	gui,
	sin = 0,
	keybind_path,
	panel_open = false,
	directory = "sample_new",
	folders = {
		"/fonts",
		"/configs",
	},
	font,
}
local flags = library.flags
local config_flags = library.config_flags
local themes = {
	preset = {
		["outline"] = rgb(32, 32, 38), --
		["inline"] = rgb(60, 55, 75), --
		["accent"] = rgb(0, 128, 255), --
		["contrast"] = rgb(35, 35, 47),
		["text"] = rgb(170, 170, 170),
		["unselected_text"] = rgb(90, 90, 90),
		["text_outline"] = rgb(0, 0, 0),
		["glow"] = rgb(0, 128, 255),
	},
	utility = {
		["outline"] = {
			["BackgroundColor3"] = {},
			["Color"] = {},
		},
		["inline"] = {
			["BackgroundColor3"] = {},
		},
		["accent"] = {
			["BackgroundColor3"] = {},
			["TextColor3"] = {},
			["ImageColor3"] = {},
			["BorderColor3"] = {},
			["ScrollBarImageColor3"] = {},
		},
		["contrast"] = {
			["Color"] = {},
		},
		["text"] = {
			["TextColor3"] = {},
		},
		["text_outline"] = {
			["Color"] = {},
		},
		["glow"] = {
			["ImageColor3"] = {},
		},
	},
}
local keys = {
	[Enum.KeyCode.LeftShift] = "LS",
	[Enum.KeyCode.RightShift] = "RS",
	[Enum.KeyCode.LeftControl] = "LC",
	[Enum.KeyCode.RightControl] = "RC",
	[Enum.KeyCode.Insert] = "INS",
	[Enum.KeyCode.Backspace] = "BS",
	[Enum.KeyCode.Return] = "Ent",
	[Enum.KeyCode.LeftAlt] = "LA",
	[Enum.KeyCode.RightAlt] = "RA",
	[Enum.KeyCode.CapsLock] = "CAPS",
	[Enum.KeyCode.One] = "1",
	[Enum.KeyCode.Two] = "2",
	[Enum.KeyCode.Three] = "3",
	[Enum.KeyCode.Four] = "4",
	[Enum.KeyCode.Five] = "5",
	[Enum.KeyCode.Six] = "6",
	[Enum.KeyCode.Seven] = "7",
	[Enum.KeyCode.Eight] = "8",
	[Enum.KeyCode.Nine] = "9",
	[Enum.KeyCode.Zero] = "0",
	[Enum.KeyCode.KeypadOne] = "Num1",
	[Enum.KeyCode.KeypadTwo] = "Num2",
	[Enum.KeyCode.KeypadThree] = "Num3",
	[Enum.KeyCode.KeypadFour] = "Num4",
	[Enum.KeyCode.KeypadFive] = "Num5",
	[Enum.KeyCode.KeypadSix] = "Num6",
	[Enum.KeyCode.KeypadSeven] = "Num7",
	[Enum.KeyCode.KeypadEight] = "Num8",
	[Enum.KeyCode.KeypadNine] = "Num9",
	[Enum.KeyCode.KeypadZero] = "Num0",
	[Enum.KeyCode.Minus] = "-",
	[Enum.KeyCode.Equals] = "=",
	[Enum.KeyCode.Tilde] = "~",
	[Enum.KeyCode.LeftBracket] = "[",
	[Enum.KeyCode.RightBracket] = "]",
	[Enum.KeyCode.RightParenthesis] = ")",
	[Enum.KeyCode.LeftParenthesis] = "(",
	[Enum.KeyCode.Semicolon] = ",",
	[Enum.KeyCode.Quote] = "'",
	[Enum.KeyCode.BackSlash] = "\\",
	[Enum.KeyCode.Comma] = ",",
	[Enum.KeyCode.Period] = ".",
	[Enum.KeyCode.Slash] = "/",
	[Enum.KeyCode.Asterisk] = "*",
	[Enum.KeyCode.Plus] = "+",
	[Enum.KeyCode.Period] = ".",
	[Enum.KeyCode.Backquote] = "`",
	[Enum.UserInputType.MouseButton1] = "MB1",
	[Enum.UserInputType.MouseButton2] = "MB2",
	[Enum.UserInputType.MouseButton3] = "MB3",
	[Enum.KeyCode.Escape] = "ESC",
	[Enum.KeyCode.Space] = "SPC",
}
library.__index = library
for _, path in next, library.folders do
	makefolder(library.directory .. path)
end
if not isfile(library.directory .. "/fonts/main.ttf") then
	writefile(
		library.directory .. "/fonts/main.ttf",
		game:HttpGet("https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/fs-tahoma-8px.ttf")
	)
end
local tahoma = {
	name = "SmallestPixel7",
	faces = {
		{
			name = "Regular",
			weight = 400,
			style = "normal",
			assetId = getcustomasset(library.directory .. "/fonts/main.ttf"),
		},
	},
}
if not isfile(library.directory .. "/fonts/main_encoded.ttf") then
	writefile(library.directory .. "/fonts/main_encoded.ttf", http_service:JSONEncode(tahoma))
end
library.font = Font.new(getcustomasset(library.directory .. "/fonts/main_encoded.ttf"), Enum.FontWeight.Regular)
-- functions
-- misc functions
function library.to_screen_point(position)
	return camera:WorldToViewportPoint(position)
end
function library:unload()
	library.gui:Destroy()
	for _, connection in library.connections do
		connection:Disconnect()
	end
	for _, item in library.instances do
		item:Destroy()
	end
	getgenv().library = nil
end
function library:convert_string_rgb(str)
	local values = {}
	for value in string.gmatch(str, "[^,]+") do
		table.insert(values, tonumber(value))
	end
	if #values == 4 then
		local r, g, b, a = values[1], values[2], values[3], values[4]

		return r, g, b, a
	else
		library:notification({ text = "Input a correct RGBA value (in the format 255, 255, 255, 0.5)" })
	end
end
function library:connection(signal, callback)
	local connection = signal:Connect(callback)
	table.insert(library.connections, connection)
	return connection
end
function library:make_resizable(frame)
	local Frame = Instance.new("TextButton")
	Frame.Position = dim2(1, -10, 1, -10)
	Frame.BorderColor3 = rgb(0, 0, 0)
	Frame.Size = dim2(0, 10, 0, 10)
	Frame.BorderSizePixel = 0
	Frame.BackgroundColor3 = rgb(255, 255, 255)
	Frame.Parent = frame
	Frame.BackgroundTransparency = 1
	Frame.Text = ""
	local resizing = false
	local start_size
	local start
	local og_size = frame.Size
	Frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			resizing = true
			start = input.Position
			start_size = frame.Size
		end
	end)
	Frame.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			resizing = false
		end
	end)
	library:connection(uis.InputChanged, function(input, game_event)
		if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
			local mouse_pos = vec2(mouse.X, mouse.Y)
			local viewport_x = camera.ViewportSize.X
			local viewport_y = camera.ViewportSize.Y

			current_size = dim2(
				start_size.X.Scale,
				math.clamp(start_size.X.Offset + (input.Position.X - start.X), og_size.X.Offset, viewport_x),
				start_size.Y.Scale,
				math.clamp(start_size.Y.Offset + (input.Position.Y - start.Y), og_size.Y.Offset, viewport_y)
			)
			frame.Size = current_size
		end
	end)
end
function library:new_item(class, properties)
	local ins = Instance.new(class)
	for _, v in next, properties do
		ins[_] = v
	end
	table.insert(library.instances, ins)
	return ins
end
function library:animation(text)
	local pattern = {}
	for i = 1, tonumber(text:len()) do
		table.insert(pattern, string.sub(text, 1, i))
	end
	for i = tonumber(text:len()) - 1, 0, -1 do
		table.insert(pattern, string.sub(text, 1, i))
	end
	return pattern
end

function library:convert_enum(enum)
	local enum_parts = {}

	for part in string.gmatch(enum, "[%w_]+") do
		table.insert(enum_parts, part)
	end

	local enum_table = Enum
	for i = 2, #enum_parts do
		local enum_item = enum_table[enum_parts[i]]

		enum_table = enum_item
	end

	return enum_table
end

local http_service = game:GetService("HttpService")

function library:config_list_update()
    if not library.config_holder then
        return
    end

    local list = {}
    local config_path = library.directory .. "/configs"

    if not isfolder(config_path) then
        makefolder(config_path)
    end

    for _, file in next, listfiles(config_path) do
        local normalized = file:gsub("\\", "/")
        local parts = normalized:split("/")
        local filename = parts[#parts]
        
        if filename:sub(-4) == ".cfg" then
            local name = filename:sub(1, -5)
            table.insert(list, name)
        end
    end

    library.config_holder:refresh_options(list)
end

function library:get_config()
    local Config = {}

    for i, v in next, flags do
        if type(v) == "table" and v.key then
            Config[i] = { active = v.active, mode = v.mode, key = tostring(v.key) }
        elseif type(v) == "table" and v.Transparency and v.Color then
            local color_hex = "ffffff"
            if typeof(v.Color) == "Color3" then
                color_hex = v.Color:ToHex()
            end
            Config[i] = { Transparency = v.Transparency, Color = color_hex }
        else
            Config[i] = v
        end
    end

    return http_service:JSONEncode(Config)
end

function library:load_config(config_json)
    local success, config = pcall(function() 
        return http_service:JSONDecode(config_json) 
    end)
    
    if not success then return end

    for i, v in next, config do
        local function_set = library.config_flags[i]

        if function_set then
            if type(v) == "table" and v.Transparency and v.Color then
                function_set(Color3.fromHex(v.Color), v.Transparency)
            elseif type(v) == "table" and v.active ~= nil then
                function_set(v)
            else
                function_set(v)
            end
        end
    end
end

function library:round(number, float)
	local multiplier = 1 / (float or 1)
	return math.floor(number * multiplier + 0.5) / multiplier
end

function library:apply_theme(instance, theme, property)
	table.insert(themes.utility[theme][property], instance)
end

function library:update_theme(theme, color)
	for _, property in next, themes.utility[theme] do
		for m, object in next, property do
			if object[_] == themes.preset[theme] or object.ClassName == "UIGradient" then
				object[_] = color
			end
		end
	end

	themes.preset[theme] = color
end

function library:connection(signal, callback)
	local connection = signal:Connect(callback)

	table.insert(library.connections, connection)

	return connection
end

function library:create(instance, options)
	local ins = Instance.new(instance)

	for prop, value in next, options do
		ins[prop] = value
	end

	return ins
end
library.gui = library:create("ScreenGui", {
	Enabled = true,
	Parent = coregui,
	Name = "",
	DisplayOrder = 2,
	ZIndexBehavior = 1,
})
function library:window(properties)
	local cfg = {
		name = properties.Name or properties.name or properties.Title or properties.title or "sp4m.wtf",
		size = properties.Size or properties.size or dim2(0, 500, 0, 650),
		tab_count = math.max(1, math.floor(tonumber(properties.tab_count or properties.tabs) or 3)),
	}
	local watermark_text = tostring(properties.watermark or properties.Watermark or cfg.name)
	local watermark_user = (players.LocalPlayer and players.LocalPlayer.Name) or "unknown"
	local watermark_fps = 60
	local function watermark_line(fps_text)
		return watermark_text .. " | " .. fps_text .. " fps | " .. watermark_user
	end
	local __holder = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 20, 0, 20),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		ZIndex = 2,
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
	})

	local inline1 = library:create("Frame", {
		Parent = __holder,
		Name = "",
		Active = true,
		Draggable = true,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, (#watermark_line("999") * 7) + 58, 0, 40), -- first estimate; fitted to the real text width below
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
	})

	local accent_line = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BorderColor3 = Color3.fromRGB(34, 34, 34),
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		BackgroundColor3 = themes.preset.accent,
	})

	library:apply_theme(accent_line, "accent", "BackgroundColor3")

	local depth = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BackgroundTransparency = 0.5,
		Position = UDim2.new(0, 0, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	local inline2 = library:create("Frame", {
		Parent = inline1,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -4, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local main = library:create("Frame", {
		Parent = inline2,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(57, 57, 57),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local tab_inline = library:create("Frame", {
		Parent = main,
		Name = "",
		Position = UDim2.new(0, 6, 0, 6),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -12, 1, -12),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(19, 19, 19),
	})

	local tabs = library:create("Frame", {
		Parent = tab_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local name = library:create("TextLabel", {
		Parent = tabs,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(0, 0, 1, 0),
		Position = UDim2.new(0, 8, 0, 0),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local TEXT_ANIMATION_GRADIENT = library:create("UIGradient", {
		Parent = name,
		Name = "",
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.01, themes.preset.accent),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
		}),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = tabs,
		Name = "",
		PaddingRight = UDim.new(0, 21),
	})

	local glow = library:create("ImageLabel", {
		Parent = accent_line,
		Name = "",
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -20, 0, -20),
		Size = UDim2.new(1, 40, 0, 42),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})

	library:apply_theme(glow, "accent", "ImageColor3")

	-- FPS: frames counted over 0.5 s windows. The connection ends itself when the menu is destroyed.
	local fps_connection
	do
		local frames, elapsed = 0, 0
		fps_connection = run.Heartbeat:Connect(function(dt)
			if not __holder.Parent then
				fps_connection:Disconnect()
				return
			end
			frames = frames + 1
			elapsed = elapsed + dt
			if elapsed >= 0.5 then
				watermark_fps = math.min(999, math.floor(frames / elapsed + 0.5))
				frames, elapsed = 0, 0
			end
		end)
	end

	-- Watermark: the box is sized once to the longest line (fps shown with 3 digits) so it never resizes while typing.
	-- Then the line is typed, held fully visible for 4 s (fps keeps updating), erased, and typed again.
	task.spawn(function()
		name.Text = watermark_line("999")
		for _ = 1, 40 do
			local bounds = name.TextBounds.X
			if bounds > 0 then
				inline1.Size = UDim2.new(0, math.ceil(bounds) + 57, 0, 40)
				break
			end
			task.wait(0.05)
		end
		name.Text = ""

		local length, typing, holdUntil = 0, true, 0
		while __holder.Parent do
			local pause = 0.06
			if __holder.Visible then
				local line = watermark_line(tostring(watermark_fps))
				if typing then
					length = math.min(length + 1, #line)
					if length >= #line then
						typing = false
						holdUntil = os.clock() + 4
					end
				elseif os.clock() < holdUntil then
					length = #line
					pause = 0.25
				else
					length = length - 1
					if length <= 0 then
						length, typing, pause = 0, true, 0.4
					end
				end
				name.Text = string.sub(line, 1, length)
			end
			task.wait(pause)
		end
	end)
	--

	-- window
	local inline1 = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		Active = true,
		Draggable = true,
		Position = UDim2.new(0.5, -cfg.size.X.Offset / 2, 0.5, -cfg.size.Y.Offset / 2),
		BorderColor3 = Color3.fromRGB(8, 8, 8),
		ZIndex = 2,
		Size = cfg.size,
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
	})
	table.insert(library.main_frame, inline1)
	local WINDOW_PATH = inline1
	library:make_resizable(inline1)

	local inline2 = library:create("Frame", {
		Parent = inline1,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -4, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local main = library:create("Frame", {
		Parent = inline2,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(57, 57, 57),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local tab_buttons = library:create("Frame", {
		Parent = main,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 16, 0, 4),
		Size = UDim2.new(1, -32, 0, 0),
		ZIndex = 2,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	cfg["tab_holder"] = tab_buttons

	local list = library:create("UIListLayout", {
		Parent = tab_buttons,
		Name = "",
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		HorizontalFlex = Enum.UIFlexAlignment.Fill,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local tab_inline = library:create("Frame", {
		Parent = main,
		Name = "",
		Position = UDim2.new(0, 15, 0, 33),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -30, 1, -48),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(19, 19, 19),
	})

	local tabs = library:create("Frame", {
		Parent = tab_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	cfg["tab_instance_holder"] = tabs

	local accent_line = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BorderColor3 = Color3.fromRGB(34, 34, 34),
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		BackgroundColor3 = themes.preset.accent,
	})

	library:apply_theme(accent_line, "accent", "BackgroundColor3")

	local name = library:create("TextLabel", {
		Parent = inline1,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = cfg.name,
		TextStrokeTransparency = 0.5,
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, -1),
		Size = UDim2.new(0, 0, 0, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		ZIndex = 2,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	-- RGB wave: a stretch of the hue wheel laid across the title. TITLE_WAVE_SPEED is cycles per second (0.4 = one cycle every 2.5 s; it was 0.05).
	local TITLE_WAVE = library:create("UIGradient", {
		Parent = name,
		Name = "",
	})
	task.spawn(function()
		local STOPS = 10
		local TITLE_WAVE_SPEED = 0.4
		while name.Parent do
			local shift = os.clock() * TITLE_WAVE_SPEED
			local keys = {}
			for i = 0, STOPS - 1 do
				local at = i / (STOPS - 1)
				keys[#keys + 1] = ColorSequenceKeypoint.new(at, Color3.fromHSV((shift + at * 0.6) % 1, 0.75, 1))
			end
			TITLE_WAVE.Color = ColorSequence.new(keys)
			task.wait()
		end
	end)

	local glow = library:create("ImageLabel", {
		Parent = inline1,
		Name = "",
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -20, 0, -20),
		Size = UDim2.new(1, 40, 0, 42),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})
	library:apply_theme(glow, "accent", "ImageColor3")

	local depth = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BackgroundTransparency = 0.5,
		Position = UDim2.new(0, 0, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	local holder = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(1, 20, 0, 0),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		ZIndex = 2,
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
	})

	task.spawn(function()
		while __holder.Parent do
			if flags["color_picker_anim_speed"] then
				library.sin = math.abs(math.sin(tick() * flags["color_picker_anim_speed"]))
			end
			-- a blue band that slides back and forth over white text
			local at = 0.05 + 0.9 * (0.5 + 0.5 * math.sin(tick()))
			TEXT_ANIMATION_GRADIENT.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(math.max(0.01, at - 0.2), Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(at, themes.preset.accent),
				ColorSequenceKeypoint.new(math.min(0.99, at + 0.2), Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
			})
			task.wait()
		end
	end)
	--

	-- esp preview
	local esp_preview = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		Visible = false,
		Active = true,
		Draggable = true,
		Position = UDim2.new(
			0,
			inline1.AbsolutePosition.X + inline1.AbsoluteSize.X + 8,
			0,
			inline1.AbsolutePosition.Y + 1
		),
		BorderColor3 = Color3.fromRGB(8, 8, 8),
		Size = UDim2.new(0, 328, 0, 376),
		BackgroundColor3 = Color3.fromRGB(56, 56, 56),
	})
	library:make_resizable(esp_preview)

	local name = library:create("TextLabel", {
		Parent = esp_preview,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "esp preview",
		TextStrokeTransparency = 0.5,
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, -1),
		Size = UDim2.new(1, 0, 0, 1),
		ZIndex = 2,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = name,
		Name = "",
	})

	local main = library:create("Frame", {
		Parent = esp_preview,
		Name = "",
		Position = UDim2.new(0, 4, 0, 4),
		BorderColor3 = Color3.fromRGB(26, 26, 26),
		Size = UDim2.new(1, -8, 1, -8),
		BorderSizePixel = 2,
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	library:create("UIStroke", {
		Parent = main,
		Name = "",
		Color = Color3.fromRGB(57, 57, 57),
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local tabs = library:create("Frame", {
		Parent = main,
		Name = "",
		Position = UDim2.new(0, 8, 0, 8),
		BorderColor3 = Color3.fromRGB(8, 8, 8),
		Size = UDim2.new(1, -16, 1, -16),
		BorderSizePixel = 2,
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	library:create("UIStroke", {
		Parent = tabs,
		Name = "",
		Color = Color3.fromRGB(57, 57, 57),
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local hitpart = library:create("Frame", {
		Parent = tabs,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 2, 0, 20),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local head = library:create("Frame", {
		Parent = hitpart,
		Name = "",
		Position = UDim2.new(0.5, -25, 0, 16),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, 50, 0, 44),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local torso = library:create("Frame", {
		Parent = hitpart,
		Name = "",
		Position = UDim2.new(0.5, -42, 0, 64),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, 84, 0, 90),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local l_arm = library:create("Frame", {
		Parent = hitpart,
		Name = "",
		Position = UDim2.new(0.5, -86, 0, 64),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, 40, 0, 90),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local r_arm = library:create("Frame", {
		Parent = hitpart,
		Name = "",
		Position = UDim2.new(0.5, 46, 0, 64),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, 40, 0, 90),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local r_leg = library:create("Frame", {
		Parent = hitpart,
		Name = "",
		Position = UDim2.new(0.5, 2, 0, 158),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, 40, 0, 90),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local l_leg = library:create("Frame", {
		Parent = hitpart,
		Name = "",
		Position = UDim2.new(0.5, -42, 0, 158),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, 40, 0, 90),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local hrp = library:create("Frame", {
		Parent = hrp_out,
		Name = "",
		Position = UDim2.new(0, 4, 0, 4),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -8, 1, -8),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local glow_patterns = {}

	for _, v in next, hitpart:GetChildren() do
		local glow = library:create("ImageLabel", {
			Parent = v,
			Name = "",
			Visible = false,
			ImageColor3 = themes.preset.accent,
			ScaleType = Enum.ScaleType.Slice,
			ImageTransparency = 0.8999999761581421,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			Image = "http://www.roblox.com/asset/?id=18245826428",
			BackgroundTransparency = 1,
			Position = UDim2.new(0, -20, 0, -20),
			Size = UDim2.new(1, 40, 1, 40),
			ZIndex = 2,
			BorderSizePixel = 0,
			SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
		})

		library:apply_theme(glow, "accent", "ImageColor3")

		table.insert(glow_patterns, glow)
	end

	function cfg.preview_chams(bool)
		for _, glow in next, glow_patterns do
			glow.Visible = bool
		end

		for _, part in next, hitpart:GetChildren() do
			part.BackgroundColor3 = bool and themes.preset.accent or Color3.fromRGB(38, 38, 38)
		end
	end

	local player = library:create("Frame", {
		Parent = tabs,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 43, 0, 28),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -86, 1, -106),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local line_holder = library:create("Frame", {
		Parent = player,
		Name = "",
		Size = UDim2.new(1, 0, 1, 0),
		ZIndex = 50,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local box_outline = library:create("Frame", {
		Parent = line_holder,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -1, 0, -1),
		ZIndex = 50,
		Size = UDim2.new(1, 2, 1, 2),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local BoxLine2 = library:create("UIStroke", {
		Parent = box_outline,
		Name = "",
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local box_color = library:create("UIStroke", {
		Parent = line_holder,
		Name = "",
		Color = Color3.fromRGB(255, 255, 255),
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local corner_box = library:create("Frame", {
		Parent = line_holder,
		Name = "",
		Visible = false,
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local top_left = library:create("Frame", {
		Parent = corner_box,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 50,
		Size = UDim2.new(0, 1, 0.30000001192092896, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local top_right = library:create("Frame", {
		Parent = corner_box,
		Name = "",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -1, 0, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 50,
		Size = UDim2.new(0, 1, 0.30000001192092896, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local bottom_left = library:create("Frame", {
		Parent = corner_box,
		Name = "",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 50,
		Size = UDim2.new(0.4000000059604645, 0, 0, 1),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local bottom_right = library:create("Frame", {
		Parent = corner_box,
		Name = "",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -1, 1, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 50,
		Size = UDim2.new(0.4000000059604645, 0, 0, 1),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local bottom_left2 = library:create("Frame", {
		Parent = corner_box,
		Name = "",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 50,
		Size = UDim2.new(0, 1, 0.30000001192092896, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local bottom_right2 = library:create("Frame", {
		Parent = corner_box,
		Name = "",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, 0, 1, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 50,
		Size = UDim2.new(0, 1, 0.30000001192092896, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local top_left2 = library:create("Frame", {
		Parent = corner_box,
		Name = "",
		AnchorPoint = Vector2.new(0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 50,
		Size = UDim2.new(0.4000000059604645, 0, 0, 1),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local top_right2 = library:create("Frame", {
		Parent = corner_box,
		Name = "",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -1, 0, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 50,
		Size = UDim2.new(0.4000000059604645, 0, 0, 1),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	function cfg.preview_corner_boxes(bool)
		corner_box.Visible = bool == "Corner" and true or false
		BoxLine2.Enabled = bool == "Corner" and false or true
		box_outline.Visible = bool == "Corner" and false or true
		box_color.Enabled = bool == "Corner" and false or true
	end

	function cfg.preview_bounding_box(bool)
		BoxLine2.Enabled = bool
		box_outline.Visible = bool
		box_color.Enabled = bool
	end

	local bottom_holder = library:create("Frame", {
		Parent = line_holder,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -1, 1, 3),
		Size = UDim2.new(1, 2, 0, 0),
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = bottom_holder,
		Name = "",
		Padding = UDim.new(0, 2),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local UIPadding = library:create("UIPadding", {
		Parent = bottom_holder,
		Name = "",
		PaddingTop = UDim.new(0, 1),
	})

	local bar_holder = library:create("Frame", {
		Parent = bottom_holder,
		Name = "",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 4),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local reload_bar = library:create("Frame", {
		Parent = bar_holder,
		Name = "",
		Size = UDim2.new(1, 0, 0, 4),
		ZIndex = 50,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	function cfg.preview_reload_bar(bool)
		bar_holder.Visible = bool
	end

	local reload_slider = library:create("Frame", {
		Parent = reload_bar,
		Name = "",
		Size = UDim2.new(0.5, -2, 0, 2),
		Position = UDim2.new(0, 1, 0, 1),
		ZIndex = 50,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(28, 145, 255),
	})

	local gradient = library:create("UIGradient", {
		Parent = reload_slider,
		Name = "",
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 238)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 238)),
		}),
	})

	local UIStroke = library:create("UIStroke", {
		Parent = distance,
		Name = "",
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local weapon = library:create("TextLabel", {
		Parent = bottom_holder,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		Text = "double barrel",
		TextStrokeTransparency = 0,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0.031031031161546707, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 50,
		TextSize = 12,
		Size = UDim2.new(1, 0, 0, 4),
	})

	function cfg.preview_weapon(bool)
		weapon.Visible = bool
	end

	local UIStroke = library:create("UIStroke", {
		Parent = weapon,
		Name = "",
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local UIStroke = library:create("UIStroke", {
		Parent = distance,
		Name = "",
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local image_holder = library:create("Frame", {
		Parent = bottom_holder,
		Name = "",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	function cfg.preview_icons(bool)
		image_holder.Visible = bool
	end

	local ImageLabel = library:create("ImageLabel", {
		Parent = image_holder,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		AnchorPoint = Vector2.new(0.5, 0),
		Image = "rbxassetid://130516018594923",
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.new(0, 64, 0, 27),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local armor = library:create("Frame", {
		Parent = line_holder,
		Name = "",
		Position = UDim2.new(0, -14, 0, -2),
		Size = UDim2.new(0, 4, 1, 4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	function cfg.preview_armor(bool)
		armor.Visible = bool
	end

	local armor_slider = library:create("Frame", {
		Parent = armor,
		Name = "",
		Position = UDim2.new(0, 1, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0.5, 0, 1, -2),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 13, 255),
	})

	local armor_gradient = library:create("UIGradient", {
		Parent = armor_slider,
		Name = "",
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 242, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 17, 255)),
		}),
		Enabled = false,
	})

	local armor_text = library:create("TextLabel", {
		Parent = armor_slider,
		Name = "",
		ZIndex = 99,
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(0, 13, 255),
		Text = "100",
		Position = UDim2.new(0, -2, 0.75, -2),
		TextStrokeTransparency = 0,
		AnchorPoint = Vector2.new(1, 0),
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Right,
		Active = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(26, 255, 0),
	})

	library:create("UIStroke", {
		Parent = armor_text,
		Name = "",
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local health = library:create("Frame", {
		Parent = line_holder,
		Name = "",
		Position = UDim2.new(0, -8, 0, -2),
		Size = UDim2.new(0, 4, 1, 4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	function cfg.preview_health(bool)
		health.Visible = bool
	end

	local health_slider = library:create("Frame", {
		Parent = health,
		Name = "",
		Position = UDim2.new(0, 1, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0.5, 0, 1, -2),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 255, 42),
	})

	local health_text = library:create("TextLabel", {
		Parent = health_slider,
		Name = "",
		Visible = false,
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(0, 255, 0),
		Text = "100",
		ZIndex = 99,
		TextStrokeTransparency = 0,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, -4, 0.5, -2),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Right,
		Active = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(26, 255, 0),
	})

	local UIStroke = library:create("UIStroke", {
		Parent = health_text,
		Name = "",
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local box_inline = library:create("Frame", {
		Parent = line_holder,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 1, 0, 1),
		ZIndex = 50,
		Size = UDim2.new(1, -2, 1, -2),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local BoxLine3 = library:create("UIStroke", {
		Parent = box_inline,
		Name = "",
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local gradient = library:create("UIGradient", {
		Parent = line_holder,
		Name = "",
		Rotation = -180,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.5),
			NumberSequenceKeypoint.new(1, 0.5),
		}),
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
		}),
	})

	function cfg.preview_filler(bool)
		line_holder.BackgroundTransparency = bool and 0 or 1
		gradient.Enabled = bool
	end

	local top_holder = library:create("Frame", {
		Parent = line_holder,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		AnchorPoint = Vector2.new(0, 1),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -2, 0, -4),
		Size = UDim2.new(1, 4, 0, 0),
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	library:create("UIListLayout", {
		Parent = top_holder,
		Name = "",
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	library:create("UIPadding", {
		Parent = top_holder,
		Name = "",
		PaddingTop = UDim.new(0, 1),
	})

	local player_name = library:create("TextLabel", {
		Parent = top_holder,
		Name = "",
		RichText = true,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		Text = "hello there",
		FontFace = library.font,
		AnchorPoint = Vector2.new(0, 1),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, -2),
		BorderSizePixel = 0,
		ZIndex = 50,
		TextSize = 12,
		Size = UDim2.new(1, 0, 0, 0),
	})

	function cfg.preview_names(bool)
		player_name.Visible = bool
	end

	local UIStroke = library:create("UIStroke", {
		Parent = player_name,
		Name = "",
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local accent_line = library:create("Frame", {
		Parent = esp_preview,
		Name = "",
		BorderColor3 = Color3.fromRGB(34, 34, 34),
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		BackgroundColor3 = themes.preset.accent,
	})

	library:apply_theme(accent_line, "accent", "BackgroundColor3")

	local depth = library:create("Frame", {
		Parent = esp_preview,
		Name = "",
		BackgroundTransparency = 0.5,
		Position = UDim2.new(0, 0, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	local glow = library:create("ImageLabel", {
		Parent = esp_preview,
		Name = "",
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -20, 0, -20),
		Size = UDim2.new(1, 40, 0, 42),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})

	library:apply_theme(glow, "accent", "ImageColor3")
	--

	-- playerlist
	local selected_button
	local selected_player
	local player_buttons = {}
	function library.get_priority(player)
		return player_buttons[player.Name].priority.Text
	end
	local playerlist = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		Active = true,
		Draggable = true,
		AnchorPoint = Vector2.new(0, 0),
		Position = UDim2.new(0, inline1.AbsolutePosition.X - 358 - 8, 0, inline1.AbsolutePosition.Y + 1),
		BorderColor3 = Color3.fromRGB(8, 8, 8),
		Size = UDim2.new(0, 358, 0, 328),
		BackgroundColor3 = Color3.fromRGB(56, 56, 56),
	})
	library:make_resizable(playerlist)
	table.insert(library.main_frame, playerlist)
	local name = library:create("TextLabel", {
		Parent = playerlist,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "ragebot list",
		TextStrokeTransparency = 0.5,
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, -1),
		Size = UDim2.new(1, 0, 0, 1),
		ZIndex = 2,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})
	local UIPadding = library:create("UIPadding", {
		Parent = name,
		Name = "",
	})
	local main = library:create("Frame", {
		Parent = playerlist,
		Name = "",
		Position = UDim2.new(0, 4, 0, 4),
		BorderColor3 = Color3.fromRGB(26, 26, 26),
		Size = UDim2.new(1, -8, 1, -8),
		BorderSizePixel = 2,
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	library:create("UIStroke", {
		Parent = main,
		Name = "",
		Color = Color3.fromRGB(57, 57, 57),
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local tabs = library:create("Frame", {
		Parent = main,
		Name = "",
		Position = UDim2.new(0, 8, 0, 8),
		BorderColor3 = Color3.fromRGB(8, 8, 8),
		Size = UDim2.new(1, -16, 1, -16),
		BorderSizePixel = 2,
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	library:create("UIStroke", {
		Parent = tabs,
		Name = "",
		Color = Color3.fromRGB(57, 57, 57),
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local list = library:create("Frame", {
		Parent = tabs,
		Name = "",
		Position = UDim2.new(0, 14, 0, 14),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -28, 0.75, -28),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local inline = library:create("Frame", {
		Parent = list,
		Name = "",
		Position = UDim2.new(0, 1, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -2, 1, -2),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(57, 57, 57),
	})

	local background = library:create("Frame", {
		Parent = inline,
		Name = "",
		Position = UDim2.new(0, 1, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -2, 1, -2),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local UIGradient = library:create("UIGradient", {
		Parent = background,
		Name = "",
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(167, 167, 167)),
		}),
	})

	local contrast = library:create("Frame", {
		Parent = background,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local __ScrollingFrame = library:create("ScrollingFrame", {
		Parent = contrast,
		Name = "",
		ScrollBarImageColor3 = themes.preset.accent,
		MidImage = "rbxassetid://18406573371",
		Active = true,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		TopImage = "rbxassetid://18406573371",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 1.0099999904632568,
		BottomImage = "rbxassetid://18406573371",
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
	})

	library:apply_theme(__ScrollingFrame, "accent", "ScrollBarImageColor3")

	local UIPadding = library:create("UIPadding", {
		Parent = __ScrollingFrame,
		Name = "",
		PaddingTop = UDim.new(0, 4),
		PaddingBottom = UDim.new(0, 4),
		PaddingRight = UDim.new(0, 4),
		PaddingLeft = UDim.new(0, 4),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = __ScrollingFrame,
		Name = "",
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local info = library:create("Frame", {
		Parent = tabs,
		Name = "",
		Position = UDim2.new(0, 14, 0.75, -5),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -28, 0.30000001192092896, -23),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local inline = library:create("Frame", {
		Parent = info,
		Name = "",
		Position = UDim2.new(0, 1, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -2, 1, -2),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(57, 57, 57),
	})

	local background = library:create("Frame", {
		Parent = inline,
		Name = "",
		Position = UDim2.new(0, 1, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -2, 1, -2),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local UIGradient = library:create("UIGradient", {
		Parent = background,
		Name = "",
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(167, 167, 167)),
		}),
	})

	local contrast = library:create("Frame", {
		Parent = background,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local ScrollingFrame = library:create("ScrollingFrame", {
		Parent = contrast,
		Name = "",
		ScrollBarImageColor3 = Color3.fromRGB(155, 125, 175),
		Active = true,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 3,
		BackgroundTransparency = 1.0099999904632568,
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = ScrollingFrame,
		Name = "",
		PaddingTop = UDim.new(0, 7),
		PaddingBottom = UDim.new(0, 4),
		PaddingRight = UDim.new(0, 4),
		PaddingLeft = UDim.new(0, 10),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = ScrollingFrame,
		Name = "",
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local display_name_label = library:create("TextLabel", {
		Parent = ScrollingFrame,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(180, 180, 180),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "display name: ...",
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		AutomaticSize = Enum.AutomaticSize.XY,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	library:create("UIStroke", {
		Parent = display_name_label,
		Name = "",
	})

	local name_label = library:create("TextLabel", {
		Parent = ScrollingFrame,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(180, 180, 180),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "name: ...",
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		AutomaticSize = Enum.AutomaticSize.XY,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	library:create("UIStroke", {
		Parent = name_label,
		Name = "",
	})

	local priority_label = library:create("TextLabel", {
		Parent = ScrollingFrame,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(180, 180, 180),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "priority: Friendly",
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		AutomaticSize = Enum.AutomaticSize.XY,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	library:create("UIStroke", {
		Parent = priority_label,
		Name = "",
	})

	local Frame = library:create("Frame", {
		Parent = contrast,
		Name = "",
		AnchorPoint = Vector2.new(1, 0),
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -10, 0, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -200, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local button_inline = library:create("Frame", {
		Parent = Frame,
		Name = "",
		Position = UDim2.new(0, -15, 0, 2),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -26, 0, 16),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local button = library:create("TextButton", {
		Parent = button_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "Neutral",
		TextStrokeTransparency = 0.5,
		Position = UDim2.new(0, 2, 0, 2),
		Size = UDim2.new(1, -4, 1, -4),
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	button.MouseButton1Click:Connect(function()
		player_buttons[selected_player.Name].priority.Text = "Neutral"
		player_buttons[selected_player.Name].priority.TextColor3 = rgb(180, 180, 180)
	end)

	local button_inline = library:create("Frame", {
		Parent = Frame,
		Name = "",
		Position = UDim2.new(0, -15, 0, 2),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -26, 0, 16),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local button = library:create("TextButton", {
		Parent = button_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "Friendly",
		TextStrokeTransparency = 0.5,
		Position = UDim2.new(0, 2, 0, 2),
		Size = UDim2.new(1, -4, 1, -4),
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	button.MouseButton1Click:Connect(function()
		player_buttons[selected_player.Name].priority.Text = "Friendly"
		player_buttons[selected_player.Name].priority.TextColor3 = rgb(15, 179, 255)
	end)

	local button_inline = library:create("Frame", {
		Parent = Frame,
		Name = "",
		Position = UDim2.new(0, -15, 0, 2),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -26, 0, 16),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local button = library:create("TextButton", {
		Parent = button_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "Enemy",
		TextStrokeTransparency = 0.5,
		Position = UDim2.new(0, 2, 0, 2),
		Size = UDim2.new(1, -4, 1, -4),
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	button.MouseButton1Click:Connect(function()
		player_buttons[selected_player.Name].priority.Text = "Enemy"
		player_buttons[selected_player.Name].priority.TextColor3 = rgb(255, 44, 44)
	end)

	local UIListLayout = library:create("UIListLayout", {
		Parent = Frame,
		Name = "",
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		HorizontalFlex = Enum.UIFlexAlignment.Fill,
		Padding = UDim.new(0, 4),
	})

	local accent_line = library:create("Frame", {
		Parent = playerlist,
		Name = "",
		BorderColor3 = Color3.fromRGB(34, 34, 34),
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		BackgroundColor3 = themes.preset.accent,
	})

	library:apply_theme(accent_line, "accent", "BackgroundColor3")

	local depth = library:create("Frame", {
		Parent = playerlist,
		Name = "",
		BackgroundTransparency = 0.5,
		Position = UDim2.new(0, 0, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	local glow = library:create("ImageLabel", {
		Parent = playerlist,
		Name = "",
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -20, 0, -20),
		Size = UDim2.new(1, 40, 0, 42),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})

	library:apply_theme(glow, "accent", "ImageColor3")

	local function create_player(player)
		local TextButton = library:create("TextButton", {
			Parent = __ScrollingFrame,
			Name = "",
			FontFace = library.font,
			TextColor3 = Color3.fromRGB(180, 180, 180),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Text = "",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			TextSize = 12,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		player_buttons[player.Name] = {}
		player_buttons[player.Name].instance = TextButton

		local TextLabel = library:create("TextLabel", {
			Parent = TextButton,
			Name = "",
			FontFace = library.font,
			TextColor3 = Color3.fromRGB(180, 180, 180),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Text = player.Name,
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			AutomaticSize = Enum.AutomaticSize.Y,
			TextSize = 12,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		library:create("UIStroke", {
			Parent = TextLabel,
			Name = "",
		})

		local TextLabel = library:create("TextLabel", {
			Parent = TextButton,
			Name = "",
			FontFace = library.font,
			TextColor3 = Color3.fromRGB(180, 180, 180),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Text = player.Team and tostring(player.Team) or "None",
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			TextSize = 12,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		library:create("UIStroke", {
			Parent = TextLabel,
			Name = "",
		})

		local Frame = library:create("Frame", {
			Parent = TextLabel,
			Name = "",
			Position = UDim2.new(0, -10, 0, 0),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 1, 0, 12),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(32, 32, 38),
		})

		local TextLabel = library:create("TextLabel", {
			Parent = TextButton,
			Name = "",
			FontFace = library.font,
			TextColor3 = Color3.fromRGB(180, 180, 180),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Text = "Neutral",
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			TextSize = 12,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		player_buttons[player.Name].priority = TextLabel

		library:create("UIStroke", {
			Parent = TextLabel,
			Name = "",
		})

		local Frame = library:create("Frame", {
			Parent = TextLabel,
			Name = "",
			Position = UDim2.new(0, -10, 0, 0),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 1, 0, 12),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(32, 32, 38),
		})

		local UIListLayout = library:create("UIListLayout", {
			Parent = TextButton,
			Name = "",
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalFlex = Enum.UIFlexAlignment.Fill,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalFlex = Enum.UIFlexAlignment.Fill,
		})

		local UIPadding = library:create("UIPadding", {
			Parent = TextButton,
			Name = "",
			PaddingRight = UDim.new(0, 2),
			PaddingLeft = UDim.new(0, 2),
		})

		local line = library:create("Frame", {
			Parent = tabs,
			Name = "",
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(1, 0, 0, 1),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(32, 32, 38),
		})

		TextButton.MouseButton1Click:Connect(function()
			if selected_button then
				selected_button.BackgroundTransparency = 1
			end

			selected_button = TextButton
			selected_player = player
			TextButton.BackgroundTransparency = 0.85

			priority_label.Text = "Priority: " .. library.get_priority(player)
			name_label.Text = "Name: " .. player.Name
			display_name_label.Text = "Display: " .. player.DisplayName
		end)
	end

	for _, player in next, players:GetPlayers() do
		create_player(player)
	end

	library:connection(players.PlayerAdded, function(player)
		create_player(player)
	end)

	library:connection(players.PlayerRemoving, function(player)
		player_buttons[player.Name].instance:Destroy()
	end)
	--

	-- keybind list
	local old_kblist = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 20, 0.5, 0),
		ZIndex = 2,
		Active = true,
		Draggable = true,
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
	})

	local glow = library:create("ImageLabel", {
		Parent = old_kblist,
		Name = "",
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -20, 0, -20),
		Size = UDim2.new(1, 40, 0, 42),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})

	library:apply_theme(glow, "accent", "ImageColor3")

	local inline1 = library:create("Frame", {
		Parent = old_kblist,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
	})

	local accent_line = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BorderColor3 = Color3.fromRGB(34, 34, 34),
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		BackgroundColor3 = themes.preset.accent,
	})

	library:apply_theme(accent_line, "accent", "BackgroundColor3")

	local name = library:create("TextLabel", {
		Parent = inline1,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "keybinds",
		TextStrokeTransparency = 0.5,
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, -1),
		Size = UDim2.new(1, 0, 0, 1),
		ZIndex = 2,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local inline2 = library:create("Frame", {
		Parent = inline1,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -4, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local main = library:create("Frame", {
		Parent = inline2,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(57, 57, 57),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local tab_inline = library:create("Frame", {
		Parent = main,
		Name = "",
		Position = UDim2.new(0, 6, 0, 6),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -12, 1, -12),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(19, 19, 19),
	})

	local tabs = library:create("Frame", {
		Parent = tab_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = tabs,
		Name = "",
		PaddingBottom = UDim.new(0, 22),
		PaddingRight = UDim.new(0, 20),
		PaddingLeft = UDim.new(0, 20),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = tabs,
		Name = "",
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 3),
	})

	local UIStroke = library:create("UIStroke", {
		Parent = tabs,
		Name = "",
		Color = Color3.fromRGB(57, 57, 57),
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local depth = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.5,
		Position = UDim2.new(0, 0, 0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		ZIndex = 2,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	library.keybind_path = tabs
	--

	function cfg.toggle_list(bool)
		old_kblist.Visible = bool
	end

	function cfg.toggle_playerlist(bool)
		playerlist.Visible = bool
	end

	function cfg.toggle_watermark(bool)
		__holder.Visible = bool
	end

	function cfg.set_menu_visibility(bool, pl)
		WINDOW_PATH.Visible = bool

		playerlist.Visible = flags["player_list"] and bool or false
	end

	return setmetatable(cfg, library)
end

function library:new_keybind(properties)
	local cfg = {
		text = properties.name or properties.text or "aimbot",
		key = properties.key or nil,
		mode = properties.mode or "hold",
	}

	local keybind_text = library:create("TextLabel", {
		Parent = library.keybind_path,
		Name = "",
		FontFace = library.font,
		LineHeight = 1.2000000476837158,
		TextStrokeTransparency = 0.5,
		AnchorPoint = Vector2.new(0.5, 0),
		TextSize = 12,
		Size = UDim2.new(0, 0, 0, 11),
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0, 8),
		BorderSizePixel = 0,
		Visible = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = keybind_text,
		Name = "",
		PaddingTop = UDim.new(0, 6),
	})

	function cfg.set_visible(bool)
		keybind_text.Visible = bool
	end

	function cfg.change_text(text)
		keybind_text.Text = text
	end

	function keyName(key)
		local text = tostring(key) ~= "Enums" and (keys[key] or tostring(key):gsub("Enum.", "")) or nil
		local __text = text and (tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", ""))

		return __text or "..."
	end

	-- Shit ass function
	function cfg.update(n_properties)
		cfg.change_text(
			"["
				.. tostring(keyName(n_properties.key))
				.. "] "
				.. tostring(n_properties.text)
				.. " ("
				.. tostring(n_properties.mode)
				.. ")"
		)
	end

	cfg.change_text(
		"[" .. tostring(keyName(cfg.key)) .. "] " .. tostring(cfg.text) .. " (" .. tostring(cfg.mode) .. ")"
	)

	return cfg
end

function library:notification(properties)
	local cfg = {
		time = properties.time or 5,
		text = properties.text or properties.name,
	}

	-- 28 offset

	function cfg:refresh_notifications()
		for _, notif in next, library.notifications do
			tween_service
				:Create(
					notif,
					TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut),
					{ Position = dim2(0, 20, 0, 72 + (_ * 28)) }
				)
				:Play()
		end
	end

	-- Instances
	local holder = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 20, 0, 72 + (#library.notifications * 28)),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		ZIndex = 2,
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
		AnchorPoint = Vector2.new(1, 0),
	})

	local inline1 = library:create("Frame", {
		Parent = holder,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, 0, 0, 24),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
	})

	local inline2 = library:create("Frame", {
		Parent = inline1,
		Name = "",
		Position = UDim2.new(0, 0, 0, 2),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -4, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local main = library:create("Frame", {
		Parent = inline2,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(57, 57, 57),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local tab_inline = library:create("Frame", {
		Parent = main,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -4, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(19, 19, 19),
	})

	local name = library:create("TextLabel", {
		Parent = tab_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = cfg.text,
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(0, 0, 1, 0),
		Position = UDim2.new(0, 8, 0, 0),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = tab_inline,
		Name = "",
		PaddingRight = UDim.new(0, 14),
	})

	local depth = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.5,
		Position = UDim2.new(0, 1, 0, 0),
		Size = UDim2.new(0, 1, 1, 0),
		ZIndex = 2,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	local accent_line = library:create("Frame", {
		Parent = inline1,
		Name = "",
		BorderColor3 = Color3.fromRGB(34, 34, 34),
		Size = UDim2.new(0, 2, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = themes.preset.accent,
	})

	library:apply_theme(accent_line, "accent", "BackgroundColor3")

	local glow = library:create("ImageLabel", {
		Parent = holder,
		Name = "",
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -20, 0, 0),
		Size = UDim2.new(0, 42, 1, 40),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})

	library:apply_theme(glow, "accent", "ImageColor3")
	--

	task.spawn(function()
		tween_service
			:Create(
				holder,
				TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
				{ AnchorPoint = Vector2.new(0, 0) }
			)
			:Play()

		task.wait(cfg.time)

		tween_service
			:Create(
				holder,
				TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
				{ AnchorPoint = Vector2.new(1, 0) }
			)
			:Play()
		for _, v in next, holder:GetDescendants() do
			if v:IsA("TextLabel") then
				tween_service
					:Create(
						v,
						TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
						{ TextTransparency = 1 }
					)
					:Play()
			elseif v:IsA("Frame") then
				tween_service
					:Create(
						v,
						TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
						{ BackgroundTransparency = 1 }
					)
					:Play()
			elseif v:IsA("ImageLabel") then
				tween_service
					:Create(
						v,
						TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
						{ ImageTransparency = 1 }
					)
					:Play()
			end
		end
	end)

	task.delay(cfg.time + 0.1, function()
		table.remove(library.notifications, table.find(library.notifications, holder))
		cfg:refresh_notifications()
		task.wait(0.5)
		holder:Destroy()
	end)

	table.insert(library.notifications, holder)
end

function library:tab(properties)
	local cfg = {
		name = properties.name or "tab",
		enabled = false,
	}

	-- Button
	local TAB_BUTTON = library:create("TextButton", {
		Parent = self.tab_holder,
		Name = "",
		FontFace = library.font,
		TextColor3 = themes.preset.unselected_text,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = cfg.name,
		TextStrokeTransparency = 0.5,
		BackgroundTransparency = 1,
		-- n buttons + (n - 1) gaps of 6 px fill the row exactly: n * (1/n, -6(n-1)/n) + 6(n-1) = full width
		Size = UDim2.new(1 / (self.tab_count or 3), -(6 * ((self.tab_count or 3) - 1) / (self.tab_count or 3)), 0, 22),
		BorderSizePixel = 0,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local line = library:create("Frame", {
		Parent = TAB_BUTTON,
		Name = "",
		Position = UDim2.new(0, 0, 1, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 0, 2),
		BorderSizePixel = 0,
		BackgroundColor3 = rgb(57, 57, 57),
	})

	library:apply_theme(line, "accent", "BackgroundColor3")

	local glow = library:create("ImageLabel", {
		Parent = line,
		Name = "",
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -20, 0, -20),
		Size = UDim2.new(1, 40, 1, 40),
		ZIndex = 2,
		Visible = false,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})

	library:apply_theme(glow, "accent", "ImageColor3")

	local depth = library:create("Frame", {
		Parent = line,
		Name = "",
		BackgroundTransparency = 0.5,
		Position = UDim2.new(0, 0, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})
	--

	-- Tab Instances
	local TAB = library:create("Frame", {
		Parent = self.tab_instance_holder,
		Name = "",
		Visible = false,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local scrolling_columns = library:create("Frame", {
		Parent = TAB,
		Name = "",
		ClipsDescendants = true,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 6, 0, 6),
		Size = UDim2.new(1, -12, 1, -12),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	cfg["column_holder"] = scrolling_columns

	local UIListLayout = library:create("UIListLayout", {
		Parent = scrolling_columns,
		Name = "",
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalFlex = Enum.UIFlexAlignment.Fill,
		Padding = UDim.new(0, 5),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local left = library:create("ScrollingFrame", {
		Parent = scrolling_columns,
		Name = "",
		ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
		Active = true,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 0,
		Size = UDim2.new(0.5, -64, 1, 0),
		ClipsDescendants = false,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 4, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
	})

	left:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if library.current_element_open then
			library.current_element_open.set_visible(false)
			library.current_element_open.open = false
			library.current_element_open = nil
		end
	end)

	cfg["left"] = left

	local UIListLayout = library:create("UIListLayout", {
		Parent = left,
		Name = "",
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local UIPadding = library:create("UIPadding", {
		Parent = left,
		Name = "",
		PaddingBottom = UDim.new(0, 15),
	})

	local right = library:create("ScrollingFrame", {
		Parent = scrolling_columns,
		Name = "",
		ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
		Active = true,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 0,
		Size = UDim2.new(0.5, -64, 1, 0),
		ClipsDescendants = false,
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, -50, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
	})

	right:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		if library.current_element_open then
			library.current_element_open.set_visible(false)
			library.current_element_open.open = false
			library.current_element_open = nil
		end
	end)

	cfg["right"] = right

	local UIListLayout = library:create("UIListLayout", {
		Parent = right,
		Name = "",
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local UIPadding = library:create("UIPadding", {
		Parent = right,
		Name = "",
		PaddingBottom = UDim.new(0, 15),
	})
	--

	function cfg.open_tab()
		if library.current_tab and library.current_tab[1] ~= TAB_BUTTON then
			local button = library.current_tab[1]
			button.TextColor3 = themes.preset.unselected_text

			local parent = button:FindFirstChildOfClass("Frame")
			parent.BackgroundColor3 = rgb(57, 57, 57)
			parent:FindFirstChildOfClass("ImageLabel").Visible = false

			library.current_tab[2].Visible = false
		end

		library.current_tab = {
			TAB_BUTTON,
			TAB,
		}

		line.BackgroundColor3 = themes.preset.accent
		glow.Visible = true
		TAB_BUTTON.TextColor3 = themes.preset.text
		TAB.Visible = true

		if library.current_element_open and library.current_element_open ~= cfg then
			library.current_element_open.set_visible(false)
			library.current_element_open.open = false
			library.current_element_open = nil
		end
	end

	TAB_BUTTON.MouseButton1Click:Connect(cfg.open_tab)

	return setmetatable(cfg, library)
end

function library:section(properties)
	local cfg = {
		name = properties.name or properties.Name or "Section",
		side = properties.side or properties.Side or "left",
	}

	-- Instances
	local section = library:create("Frame", {
		Parent = self[cfg.side],
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 0),
		ZIndex = 2,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local section_inline = library:create("Frame", {
		Parent = section,
		Name = "",
		Position = UDim2.new(0, 0, 0, 4),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, 0, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local name = library:create("TextLabel", {
		Parent = section_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = cfg.name,
		TextStrokeTransparency = 0.5,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 8, 0, 0),
		ZIndex = 2,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local section = library:create("Frame", {
		Parent = section_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local elements = library:create("Frame", {
		Parent = section,
		Name = "",
		Position = UDim2.new(0, 12, 0, 12),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -24, 0, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = elements,
		Name = "",
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 3),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = section,
		Name = "",
		PaddingBottom = UDim.new(0, 13),
	})
	--

	cfg["holder"] = elements

	return setmetatable(cfg, library)
end

function library:hitpart_picker(properties)
	local cfg = {
		name = properties.name or properties.Name or "Hitpart",
		side = properties.side or properties.Side or "left",
		flag = properties.flag or "Hitpart",
		default = properties.default or { "Head" },
		type_char = properties.type or "R6",
		multi = properties.multi or false,
		callback = properties.callback or function() end,
		previous_holder = self,
	}

	flags[cfg.flag] = {}

	local bodyparts = {}
	local bools = {}

	local r15_hitpart_holder = library:create("Frame", {
		Parent = self[cfg.side],
		Name = "",
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 0, 272),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local hitpart_inline = library:create("Frame", {
		Parent = r15_hitpart_holder,
		Name = "",
		Position = UDim2.new(0, 0, 0, 4),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, 0, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local hitpart = library:create("Frame", {
		Parent = hitpart_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	if cfg.type_char == "R15" then
		bodyparts.Head = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -25, 0, 16),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 50, 0, 44),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.UpperTorso = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -42, 0, 64),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 84, 0, 76),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LeftUpperArm = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -86, 0, 64),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 34),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.RightUpperArm = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, 46, 0, 64),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 34),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LeftUpperLeg = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -42, 0, 158),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 34),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LeftLowerLeg = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -42, 0, 196),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 42),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.RightFoot = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, 2, 0, 242),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 6),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LeftFoot = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -42, 0, 242),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 6),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.RightLowerLeg = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, 2, 0, 196),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 42),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.RightUpperLeg = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, 2, 0, 158),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 34),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LeftHand = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -86, 0, 148),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 6),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.RightHand = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, 46, 0, 148),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 6),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LowerTorso = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -42, 0, 144),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 84, 0, 10),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.RightLowerArm = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, 46, 0, 102),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 42),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LeftLowerArm = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -86, 0, 102),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 42),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		local outline = library:create("TextButton", {
			Text = "",
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -10, 0, 96),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 20, 0, 20),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(22, 22, 22),
		})

		bodyparts.HumanoidRootPart = library:create("TextButton", {
			Text = "",
			Parent = outline,
			Name = "",
			Position = UDim2.new(0, 4, 0, 4),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(1, -8, 1, -8),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})
	else
		bodyparts.Head = library:create("TextButton", {
			Parent = hitpart,
			Name = "",
			Text = "",
			Position = UDim2.new(0.5, -25, 0, 16),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 50, 0, 44),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.Torso = library:create("TextButton", {
			Parent = hitpart,
			Name = "",
			Text = "",
			Position = UDim2.new(0.5, -42, 0, 64),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 84, 0, 90),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LeftArm = library:create("TextButton", {
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -86, 0, 64),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 90),
			BorderSizePixel = 0,
			Text = "",
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.RightArm = library:create("TextButton", {
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, 46, 0, 64),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 90),
			Text = "",
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.RightLeg = library:create("TextButton", {
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, 2, 0, 158),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 90),
			BorderSizePixel = 0,
			Text = "",
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		bodyparts.LeftLeg = library:create("TextButton", {
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -42, 0, 158),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 40, 0, 90),
			BorderSizePixel = 0,
			Text = "",
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})

		local hrp_out = library:create("TextButton", {
			Parent = hitpart,
			Name = "",
			Position = UDim2.new(0.5, -10, 0, 99),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 20, 0, 20),
			BorderSizePixel = 0,
			Text = "",
			BackgroundColor3 = Color3.fromRGB(22, 22, 22),
		})

		bodyparts.HumanoidRootPart = library:create("TextButton", {
			Parent = hrp_out,
			Name = "",
			Position = UDim2.new(0, 4, 0, 4),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(1, -8, 1, -8),
			BorderSizePixel = 0,
			Text = "",
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})
	end

	local name = library:create("TextLabel", {
		Parent = hitpart_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = cfg.name,
		TextStrokeTransparency = 0.5,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 8, 0, 0),
		ZIndex = 2,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	function cfg.set(parts)
		flags[cfg.flag] = {}
		for name, button in pairs(bodyparts) do
			bools[name] = false
			local glow = button:FindFirstChildOfClass("ImageLabel")
			if glow then
				glow.Visible = false
			end
			button.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
		end

		for _, part in pairs(parts) do
			if bodyparts[part] then
				bools[part] = true
				table.insert(flags[cfg.flag], part)
				local glow = bodyparts[part]:FindFirstChildOfClass("ImageLabel")
				if glow then
					glow.Visible = true
				end
				bodyparts[part].BackgroundColor3 = themes.preset.accent
			end
		end

		cfg.callback(flags[cfg.flag])
	end

	for name, button in next, bodyparts do
		bools[name] = false

		library:apply_theme(button, "accent", "BackgroundColor3")

		local glow = library:create("ImageLabel", {
			Parent = button,
			Name = "",
			Visible = false,
			ImageColor3 = themes.preset.accent,
			ScaleType = Enum.ScaleType.Slice,
			ImageTransparency = 0.8999999761581421,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			Image = "http://www.roblox.com/asset/?id=18245826428",
			BackgroundTransparency = 1,
			Position = UDim2.new(0, -20, 0, -20),
			Size = UDim2.new(1, 40, 1, 40),
			ZIndex = 2,
			BorderSizePixel = 0,
			SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
		})

		library:apply_theme(glow, "accent", "ImageColor3")

		library:connection(button.MouseButton1Click, function()
			if not cfg.multi then
				cfg.set({ name })
			else
				bools[name] = not bools[name]

				if bools[name] then
					table.insert(flags[cfg.flag], name)
				else
					local index = table.find(flags[cfg.flag], name)
					table.remove(flags[cfg.flag], index)
				end

				glow.Visible = bools[name]
				button.BackgroundColor3 = bools[name] and themes.preset.accent or Color3.fromRGB(38, 38, 38)

				cfg.callback(flags[cfg.flag])
			end
		end)
	end

	if #cfg.default > 1 and not cfg.multi then
		cfg.default = { cfg.default[1] }
	end

	cfg.set(cfg.default)
	config_flags[cfg.flag] = cfg.set
	return setmetatable(cfg, library)
end

function library:toggle(properties)
	local cfg = {
		enabled = properties.enabled or nil,
		name = properties.name or "Toggle",
		flag = properties.flag or tostring(math.random(1, 9999999)),
		callback = properties.callback or function() end,
		default = properties.default or false,
		previous_holder = self,
	}

	-- Instances
	local object = library:create("TextButton", {
		Parent = self.holder,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = cfg.name,
		TextStrokeTransparency = 0.5,
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Size = UDim2.new(1, -26, 0, 12),
		ZIndex = 1,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local right_components = library:create("Frame", {
		Parent = object,
		Name = "",
		Position = UDim2.new(1, 15, 0, 1),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(0, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local list = library:create("UIListLayout", {
		Parent = right_components,
		Name = "",
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 3),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local icon_inline = library:create("TextButton", {
		Parent = object,
		Name = "",
		Position = UDim2.new(0, -15, 0, 1),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(0, 10, 0, 10),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local icon = library:create("Frame", {
		Parent = icon_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local icon_2 = library:create("Frame", {
		Parent = icon,
		Name = "",
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = themes.preset.accent,
	})
	library:apply_theme(icon_2, "accent", "BackgroundColor3")

	local glow = library:create("ImageLabel", {
		Parent = icon_inline,
		Name = "",
		Visible = false,
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.75,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -12, 0, -12),
		Size = UDim2.new(1, 24, 1, 24),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})

	library:apply_theme(glow, "accent", "ImageColor3")

	local bottom_components = library:create("Frame", {
		Parent = object,
		Name = "",
		Visible = true,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Position = UDim2.new(0, 0, 0, 13),
		Size = UDim2.new(1, 26, 0, 0),
		ZIndex = 2,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local list = library:create("UIListLayout", {
		Parent = bottom_components,
		Name = "",
		Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
	--

	function cfg.set(bool)
		icon_2.Visible = bool
		glow.Visible = bool

		flags[cfg.flag] = bool

		cfg.callback(bool)
	end

	library:connection(object.MouseButton1Click, function()
		cfg.enabled = not cfg.enabled

		cfg.set(cfg.enabled)
	end)

	library:connection(icon_inline.MouseButton1Click, function()
		cfg.enabled = not cfg.enabled

		cfg.set(cfg.enabled)
	end)

	cfg.set(cfg.default)

	self.previous_holder = left_components
	self.bottom_holder = bottom_components
	self.right_holder = right_components

	config_flags[cfg.flag] = cfg.set

	return setmetatable(cfg, library)
end

function library:slider(properties)
	local cfg = {
		name = properties.name or nil,
		suffix = properties.suffix or "",
		flag = properties.flag or tostring(2 ^ 789),
		callback = properties.callback or function() end,

		min = properties.min or properties.minimum or 0,
		max = properties.max or properties.maximum or 100,
		intervals = properties.interval or properties.decimal or 1,
		default = properties.default or 10,

		dragging = false,
		value = properties.default or 10,

		previous_holder = self,
	}

	local bottom_components
	if cfg.name then
		object = library:create("TextLabel", {
			Parent = self.holder,
			Name = "",
			FontFace = library.font,
			TextColor3 = Color3.fromRGB(170, 170, 170),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Text = cfg.name,
			TextStrokeTransparency = 0.5,
			Size = UDim2.new(1, -26, 0, 12),
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextSize = 12,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		bottom_components = library:create("Frame", {
			Parent = object,
			Name = "",
			Visible = true,
			Position = UDim2.new(0, 0, 0, 13),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(1, 26, 0, 0),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		local list = library:create("UIListLayout", {
			Parent = bottom_components,
			Name = "",
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
	else
		self.bottom_holder.Parent.AutomaticSize = Enum.AutomaticSize.Y
		self.bottom_holder.Parent.TextYAlignment = Enum.TextYAlignment.Top
	end

	local slider_holder = library:create("Frame", {
		Parent = cfg.name and bottom_components or self.bottom_holder,
		Name = "",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local slider_inline = library:create("TextButton", {
		Parent = slider_holder,
		Name = "",
		Position = UDim2.new(0, 0, 0, 1),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -26, 0, 8),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local fill_inline = library:create("Frame", {
		Parent = slider_inline,
		Name = "",
		Size = UDim2.new(0.5, 0, 1, 0),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		ZIndex = 2,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(19, 19, 19),
	})

	local fill = library:create("Frame", {
		Parent = fill_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		Size = UDim2.new(1, 0, 1, -4),
		BackgroundColor3 = themes.preset.accent,
	})

	library:apply_theme(fill, "accent", "BackgroundColor3")
	library:apply_theme(fill, "accent", "BorderColor3")

	local VALUE_TEXT = library:create("TextLabel", {
		Parent = fill_inline,
		Name = "",
		RichText = true,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(0, 1, 0, 11),
		BackgroundTransparency = 1,
		Position = UDim2.new(1, 0, 0, 1),
		BorderSizePixel = 0,
		FontFace = library.font,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local glow = library:create("ImageLabel", {
		Parent = fill_inline,
		Name = "",
		ImageColor3 = themes.preset.accent,
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -18, 0, -18),
		Size = UDim2.new(1, 36, 1, 36),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})

	library:apply_theme(glow, "accent", "ImageColor3")

	local add = library:create("TextButton", {
		Parent = slider_inline,
		Name = "",
		TextWrapped = true,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "+",
		TextStrokeTransparency = 0.5,
		BackgroundTransparency = 1,
		Position = UDim2.new(1, 5, 0, -1),
		Size = UDim2.new(0, 8, 0, 8),
		FontFace = library.font,
		TextSize = 8,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local sub = library:create("TextButton", {
		Parent = slider_inline,
		Name = "",
		TextWrapped = true,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "-",
		TextStrokeTransparency = 0.5,
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -15, 0, -1),
		Size = UDim2.new(0, 8, 0, 8),
		FontFace = library.font,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local slider = library:create("Frame", {
		Parent = slider_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local pad = library:create("UIPadding", {
		Parent = slider_holder,
		Name = "",
		PaddingBottom = UDim.new(0, -17),
	})

	function cfg.set(value)
		if type(value) ~= "number" then
			return
		end

		cfg.value = math.clamp(library:round(value, cfg.intervals), cfg.min, cfg.max)

		fill_inline.Size = dim2((cfg.value - cfg.min) / (cfg.max - cfg.min), 0, 1, 0)
		VALUE_TEXT.Text = tostring(cfg.value) .. cfg.suffix
		flags[cfg.flag] = cfg.value

		cfg.callback(flags[cfg.flag])
	end

	library:connection(uis.InputChanged, function(input)
		if cfg.dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			local size_x = (input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X
			local value = ((cfg.max - cfg.min) * size_x) + cfg.min
			cfg.set(value)
		end
	end)

	library:connection(uis.InputEnded, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			cfg.dragging = false
		end
	end)

	slider_inline.MouseButton1Down:Connect(function()
		cfg.dragging = true
	end)

	add.MouseButton1Down:Connect(function()
		cfg.value += cfg.intervals
		cfg.set(cfg.value)
	end)

	sub.MouseButton1Down:Connect(function()
		cfg.value -= cfg.intervals
		cfg.set(cfg.value)
	end)

	cfg.set(cfg.default)

	config_flags[cfg.flag] = cfg.set

	library.config_flags[cfg.flag] = cfg.set

	return setmetatable(cfg, library)
end

function library:dropdown(properties)
    local cfg = {
        name = properties.name or nil,
        flag = properties.flag or tostring(math.random(1, 9999999)),
        items = properties.items or { "1", "2", "3" },
        callback = properties.callback or function() end,
        multi = properties.multi or false,
        open = false,
        option_instances = {},
        multi_items = {},
        previous_holder = self,
    }
    cfg.default = properties.default or (cfg.multi and { cfg.items[1] }) or cfg.items[1] or nil

    local bottom_components
    local object
    if cfg.name then
        object = library:create("TextLabel", {
            Parent = self.holder,
            Name = "",
            FontFace = library.font,
            TextColor3 = Color3.fromRGB(170, 170, 170),
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            Text = cfg.name,
            TextStrokeTransparency = 0.5,
            Size = UDim2.new(1, -26, 0, 12),
            BorderSizePixel = 0,
            ZIndex = 2,
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutomaticSize = Enum.AutomaticSize.Y,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextSize = 12,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        })

        bottom_components = library:create("Frame", {
            Parent = object,
            Name = "",
            Visible = true,
            Position = UDim2.new(0, 0, 0, 13),
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            Size = UDim2.new(1, 26, 0, 0),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        })

        local list = library:create("UIListLayout", {
            Parent = bottom_components,
            Name = "",
            Padding = UDim.new(0, 4),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })
    else
        self.bottom_holder.Parent.AutomaticSize = Enum.AutomaticSize.Y
        self.bottom_holder.Parent.TextYAlignment = Enum.TextYAlignment.Top
    end

    local dropdown_inline = library:create("Frame", {
        Parent = cfg.name and bottom_components or self.bottom_holder,
        Name = "",
        Position = UDim2.new(0, -15, 0, 2),
        BorderColor3 = Color3.fromRGB(19, 19, 19),
        Size = UDim2.new(1, -26, 0, 16),
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(8, 8, 8),
    })

    local dropdown = library:create("TextButton", {
        Parent = dropdown_inline,
        Name = "",
        FontFace = library.font,
        TextColor3 = Color3.fromRGB(170, 170, 170),
        BorderColor3 = Color3.fromRGB(56, 56, 56),
        Text = "",
        TextStrokeTransparency = 0.5,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, -4, 1, -4),
        Position = UDim2.new(0, 2, 0, 2),
        TextSize = 12,
        BackgroundColor3 = Color3.fromRGB(38, 38, 38),
    })

    local UIPadding = library:create("UIPadding", {
        Parent = dropdown,
        Name = "",
        PaddingLeft = UDim.new(0, 5),
    })

    local icon = library:create("TextLabel", {
        Parent = dropdown,
        Name = "",
        FontFace = library.font,
        TextColor3 = Color3.fromRGB(170, 170, 170),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        Text = "+",
        TextStrokeTransparency = 0.5,
        Size = UDim2.new(0, 1, 1, 0),
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Right,
        Position = UDim2.new(1, -6, 0, -1),
        BorderSizePixel = 0,
        TextSize = 8,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    })

    local content_inline = library:create("Frame", {
        Parent = library.gui,
        Name = "",
        BorderColor3 = Color3.fromRGB(19, 19, 19),
        Size = UDim2.new(0, dropdown_inline.AbsoluteSize.X, 0, 0),
        Position = UDim2.new(
            0,
            dropdown_inline.AbsolutePosition.X,
            0,
            dropdown_inline.AbsolutePosition.Y + dropdown_inline.AbsoluteSize.Y + 2
        ),
        BorderSizePixel = 0,
        ZIndex = 5,
        Visible = false,
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.fromRGB(8, 8, 8),
    })

    dropdown_inline:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
        content_inline.Position = UDim2.new(
            0,
            dropdown_inline.AbsolutePosition.X,
            0,
            dropdown_inline.AbsolutePosition.Y + dropdown_inline.AbsoluteSize.Y + 2
        )
    end)

    dropdown_inline:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        content_inline.Size = UDim2.new(0, dropdown_inline.AbsoluteSize.X, 0, 0)
    end)

    local content = library:create("Frame", {
        Parent = content_inline,
        Name = "",
        Position = UDim2.new(0, 2, 0, 2),
        BorderColor3 = Color3.fromRGB(56, 56, 56),
        Size = UDim2.new(1, -4, 1, -4),
        BackgroundColor3 = Color3.fromRGB(38, 38, 38),
    })

    local options = library:create("Frame", {
        Parent = content,
        Name = "",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 2, 0, 2),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        Size = UDim2.new(1, -4, 1, -4),
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(50, 50, 50),
    })

    local UIListLayout = library:create("UIListLayout", {
        Parent = options,
        Name = "",
        Padding = UDim.new(0, 2),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })

    local UIPadding = library:create("UIPadding", {
        Parent = options,
        Name = "",
        PaddingBottom = UDim.new(0, 4),
    })

    function cfg.set_visible(bool)
        content_inline.Visible = bool
        icon.Text = bool and "-" or "+"
        icon.TextSize = bool and 12 or 8

        if cfg.name then
            object.ZIndex = bool and 9999 or 3
        end

        if bool then
            if library.current_element_open and library.current_element_open ~= cfg then
                library.current_element_open.set_visible(false)
                library.current_element_open.open = false
            end
            library.current_element_open = cfg
        end
    end

    function cfg.set(value)
        local selected = {}
        local is_table = type(value) == "table"

        for _, v in next, cfg.option_instances do
            local match = false
            if is_table then
                for _, val in next, value do
                    if v.Text == tostring(val) then
                        match = true
                        break
                    end
                end
            elseif v.Text == tostring(value) then
                match = true
            end

            if match then
                table.insert(selected, v.Text)
                v.BackgroundTransparency = 0
            else
                v.BackgroundTransparency = 1
            end
        end

        cfg.multi_items = selected
        dropdown.Text = table.concat(selected, ", ")
        flags[cfg.flag] = cfg.multi and selected or selected[1]
        cfg.callback(flags[cfg.flag])
    end

    function cfg:refresh_options(refreshed_list)
        for _, v in next, cfg.option_instances do
            v:Destroy()
        end
        cfg.option_instances = {}
        cfg.items = refreshed_list

        for i, v in next, refreshed_list do
            local op = library:create("TextButton", {
                Parent = options,
                Name = "",
                FontFace = library.font,
                TextColor3 = Color3.fromRGB(170, 170, 170),
                BorderColor3 = Color3.fromRGB(56, 56, 56),
                Text = tostring(v),
                BackgroundTransparency = 1,
                TextStrokeTransparency = 0.5,
                Size = UDim2.new(1, 0, 0, 14),
                TextXAlignment = Enum.TextXAlignment.Left,
                Position = UDim2.new(0, 2, 0, 2),
                BorderSizePixel = 0,
                TextSize = 12,
                BackgroundColor3 = Color3.fromRGB(65, 65, 65),
            })

            library:create("UIPadding", {
                Parent = op,
                Name = "",
                PaddingLeft = UDim.new(0, 5),
            })

            table.insert(cfg.option_instances, op)

            op.MouseButton1Down:Connect(function()
                if cfg.multi then
                    local selected_index = table.find(cfg.multi_items, op.Text)
                    if selected_index then
                        table.remove(cfg.multi_items, selected_index)
                    else
                        table.insert(cfg.multi_items, op.Text)
                    end
                    cfg.set(cfg.multi_items)
                else
                    cfg.set(op.Text)
                    cfg.set_visible(false)
                    cfg.open = false
                end
            end)
        end
    end

    function cfg:list(new_list)
        cfg:refresh_options(new_list)
        local current = flags[cfg.flag]
        if current then
            cfg.set(current)
        end
    end

    dropdown.MouseButton1Click:Connect(function()
        cfg.open = not cfg.open
        cfg.set_visible(cfg.open)
    end)

    cfg:refresh_options(cfg.items)
    cfg.set(cfg.default)
    library.config_flags[cfg.flag] = cfg.set

    return setmetatable(cfg, library)
end

function library:colorpicker(properties)
	local cfg = {
		name = properties.name or nil,
		flag = properties.flag or tostring(2 ^ 789),
		color = properties.color or properties.default or Color3.new(1, 1, 1), -- Default to white color if not provided
		alpha = properties.alpha or 1,
		callback = properties.callback or function() end,
		animation = "normal",
		saved_color,
		right_holder = self.right_holder or nil,
		holder = self.holder or nil,
	}

	flags[cfg.flag] = {}

	local dragging_sat = false
	local dragging_hue = false
	local dragging_alpha = false

	local h, s, v = cfg.color:ToHSV()
	local a = cfg.alpha

	-- Button Instances
	local right_components
	if cfg.name then
		local object = library:create("TextLabel", {
			Parent = self.holder,
			Name = "",
			FontFace = library.font,
			TextColor3 = Color3.fromRGB(170, 170, 170),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Text = cfg.name,
			TextStrokeTransparency = 0.5,
			Size = UDim2.new(1, -26, 0, 12),
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextSize = 12,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		right_components = library:create("Frame", {
			Parent = object,
			Name = "",
			Position = UDim2.new(1, 15, 0, 1),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 0, 1, 0),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		local list = library:create("UIListLayout", {
			Parent = right_components,
			Name = "",
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, 3),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
	end

	local icon_inline = library:create("TextButton", {
		Parent = cfg.name and right_components or self.right_holder,
		Name = "",
		Text = "",
		Size = UDim2.new(0, 16, 0, 10),
		Position = UDim2.new(0, -15, 0, 1),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		ZIndex = 3,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(9, 9, 44),
	})

	local icon = library:create("Frame", {
		Parent = icon_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(22, 22, 108),
		ZIndex = 2,
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(41, 41, 204),
	})

	local glow = library:create("ImageLabel", {
		Parent = icon_inline,
		Name = "",
		ImageColor3 = Color3.fromRGB(41, 41, 204),
		ScaleType = Enum.ScaleType.Slice,
		ImageTransparency = 0.8999999761581421,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Image = "http://www.roblox.com/asset/?id=18245826428",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, -20, 0, -20),
		Size = UDim2.new(1, 40, 1, 40),
		ZIndex = 2,
		BorderSizePixel = 0,
		SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
	})
	--

	-- Colorpicker Instances
	local picker_inline = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		Size = UDim2.new(0, 142, 0, 146),
		Position = dim2(0, icon_inline.AbsolutePosition.X + 1, 0, icon_inline.AbsolutePosition.Y + 17),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		ZIndex = 9999,
		BorderSizePixel = 0,
		Visible = false,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local picker = library:create("Frame", {
		Parent = picker_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local sat_inline = library:create("TextButton", {
		Parent = picker,
		Name = "",
		Text = "",
		Position = UDim2.new(0, 4, 0, 4),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -8, 1, -50),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local sat = library:create("Frame", {
		Parent = sat_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(255, 0, 0),
	})

	local sat_white = library:create("Frame", {
		Parent = sat,
		Name = "",
		Size = UDim2.new(1, 0, 1, 0),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		ZIndex = 2,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIGradient = library:create("UIGradient", {
		Parent = sat_white,
		Name = "",
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
	})

	local sat_black = library:create("Frame", {
		Parent = sat_white,
		Name = "",
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIGradient = library:create("UIGradient", {
		Parent = sat_black,
		Name = "",
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0),
		}),
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
		}),
	})

	local sat_black_cursor = library:create("Frame", {
		Parent = sat_black,
		Name = "",
		Position = UDim2.new(0.800000011920929, 0, 0.20000000298023224, 0),
		BorderColor3 = Color3.fromRGB(108, 22, 22),
		Size = UDim2.new(0, 1, 0, 1),
		BackgroundColor3 = Color3.fromRGB(204, 41, 41),
	})

	local preview_inline = library:create("Frame", {
		Parent = picker,
		Name = "",
		Position = UDim2.new(1, -20, 1, -20),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(0, 16, 0, 16),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(35, 35, 35),
	})

	local preview = library:create("Frame", {
		Parent = preview_inline,
		Name = "",
		BackgroundTransparency = 0,
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 2,
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(204, 41, 41),
	})

	local preview_image = library:create("ImageLabel", {
		Parent = preview_inline,
		Name = "",
		ScaleType = Enum.ScaleType.Tile,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Image = "http://www.roblox.com/asset/?id=18274452449",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 2, 0, 2),
		Size = UDim2.new(1, -4, 1, -4),
		TileSize = UDim2.new(0, 6, 0, 6),
		BorderSizePixel = 0,
		ZIndex = 3,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local hue_inline = library:create("TextButton", {
		Parent = picker,
		Text = "",
		Name = "",
		Position = UDim2.new(0, 4, 1, -44),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -8, 0, 10),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local hue_border = library:create("Frame", {
		Parent = hue_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local hue = library:create("Frame", {
		Parent = hue_border,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIGradient = library:create("UIGradient", {
		Parent = hue,
		Name = "",
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
			ColorSequenceKeypoint.new(0.16699999570846558, Color3.fromRGB(255, 255, 0)),
			ColorSequenceKeypoint.new(0.3330000042915344, Color3.fromRGB(0, 255, 0)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
			ColorSequenceKeypoint.new(0.6669999957084656, Color3.fromRGB(0, 0, 255)),
			ColorSequenceKeypoint.new(0.8330000042915344, Color3.fromRGB(255, 0, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
		}),
	})

	local hue_cursor = library:create("Frame", {
		Parent = hue,
		Name = "",
		BorderColor3 = Color3.fromRGB(108, 22, 22),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = Color3.fromRGB(204, 41, 41),
	})

	local input_inline = library:create("Frame", {
		Parent = picker,
		Name = "",
		Position = UDim2.new(0, 4, 1, -20),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -26, 0, 16),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local __input = library:create("TextBox", {
		Parent = input_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "204, 41, 41, 0.5",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(1, -4, 1, -4),
		PlaceholderColor3 = Color3.fromRGB(90, 90, 90),
		Position = UDim2.new(0, 2, 0, 2),
		PlaceholderText = "r, g, b, a",
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local alpha_inline = library:create("TextButton", {
		Parent = picker,
		Name = "",
		Text = "",
		Position = UDim2.new(0, 4, 1, -32),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -8, 0, 10),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local alpha = library:create("Frame", {
		Parent = alpha_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(204, 41, 41),
	})

	local alpha_image = library:create("ImageLabel", {
		Parent = alpha,
		Name = "",
		ScaleType = Enum.ScaleType.Tile,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Image = "http://www.roblox.com/asset/?id=18343135386",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		TileSize = UDim2.new(0, 6, 0, 6),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIGradient = library:create("UIGradient", {
		Parent = alpha_image,
		Name = "",
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0),
		}),
	})

	local alpha_cursor = library:create("Frame", {
		Parent = alpha_image,
		Name = "",
		Position = UDim2.new(0.5, 0, 0, 0),
		BorderColor3 = Color3.fromRGB(108, 22, 22),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = Color3.fromRGB(204, 41, 41),
	})

	--

	-- Animation Handling
	local content_inline = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(0, 73, 0, 0),
		Position = dim2(0, icon_inline.AbsolutePosition.X + 20, 0, icon_inline.AbsolutePosition.Y),
		BorderSizePixel = 0,
		ZIndex = 2,
		Visible = false,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local content = library:create("Frame", {
		Parent = content_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local options = library:create("Frame", {
		Parent = content,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -4, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(50, 50, 50),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = options,
		Name = "",
		Padding = UDim.new(0, 2),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local normal = library:create("TextButton", {
		Parent = options,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "normal",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(1, 0, 0, 12),
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 2, 0, 2),
		BorderSizePixel = 0,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(65, 65, 65),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = normal,
		Name = "",
		PaddingBottom = UDim.new(0, 1),
		PaddingLeft = UDim.new(0, 5),
	})

	local rainbow = library:create("TextButton", {
		Parent = options,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "rainbow",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(1, 0, 0, 12),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 2, 0, 2),
		BorderSizePixel = 0,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(65, 65, 65),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = rainbow,
		Name = "",
		PaddingBottom = UDim.new(0, 1),
		PaddingLeft = UDim.new(0, 5),
	})

	local fade = library:create("TextButton", {
		Parent = options,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "fade",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(1, 0, 0, 12),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 2, 0, 2),
		BorderSizePixel = 0,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(65, 65, 65),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = fade,
		Name = "",
		PaddingBottom = UDim.new(0, 1),
		PaddingLeft = UDim.new(0, 5),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = options,
		Name = "",
		PaddingBottom = UDim.new(0, 4),
	})

	local fade_alpha = library:create("TextButton", {
		Parent = options,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "fade alpha",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(1, 0, 0, 12),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 2, 0, 2),
		BorderSizePixel = 0,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(65, 65, 65),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = fade_alpha,
		Name = "",
		PaddingBottom = UDim.new(0, 1),
		PaddingLeft = UDim.new(0, 5),
	})
	--

	function cfg.set_visible(bool)
		picker_inline.Visible = bool
		content_inline.Visible = false

		if bool then
			if library.current_element_open and library.current_element_open ~= cfg then
				library.current_element_open.set_visible(false)
				library.current_element_open.open = false
			end

			library.current_element_open = cfg
		end

		picker_inline.Position = dim2(0, icon_inline.AbsolutePosition.X + 1, 0, icon_inline.AbsolutePosition.Y + 17)
		content_inline.Position = dim2(0, icon_inline.AbsolutePosition.X + 20, 0, icon_inline.AbsolutePosition.Y)
	end

	icon_inline.MouseButton1Click:Connect(function()
		cfg.open = not cfg.open

		cfg.set_visible(cfg.open)
	end)

	icon_inline.MouseButton2Click:Connect(function()
		if cfg.open then
			cfg.open = false
			cfg.set_visible(false)
		end

		content_inline.Visible = not content_inline.Visible

		picker_inline.Position = dim2(0, icon_inline.AbsolutePosition.X + 1, 0, icon_inline.AbsolutePosition.Y + 17)
		content_inline.Position = dim2(0, icon_inline.AbsolutePosition.X + 20, 0, icon_inline.AbsolutePosition.Y)
	end)

	function cfg.set(color, alpha)
		if color then
			h, s, v = color:ToHSV()
		else
			cfg.saved_color = hsv(s, s, v)
		end

		if alpha then
			a = alpha
		end

		local visual = alpha_inline:FindFirstChildOfClass("Frame")

		if not visual then
			return
		end

		local hsv_position = Color3.fromHSV(h, s, v)
		local Color = Color3.fromHSV(h, s, v)

		local value = h
		local offset = (value < 1) and 0 or -4
		hue_cursor.Position = dim2(value, offset, 0, 0)

		local offset = (a < 1) and 0 or -4
		alpha_cursor.Position = dim2(a, offset, 0, 0)

		visual.BackgroundColor3 = Color
		glow.ImageColor3 = Color

		local RGB_Format = visual.BackgroundColor3

		icon_inline.BackgroundColor3 = Color3.fromRGB(RGB_Format.R / 4, RGB_Format.G / 4, RGB_Format.B / 4)
		icon.BorderColor3 = Color3.fromRGB(
			math.floor((Color.R * 255) + 0.5) / 2,
			math.floor((Color.G * 255) + 0.5) / 2,
			math.floor((Color.B * 255) + 0.5) / 2
		)
		icon.BackgroundColor3 = Color

		__input.Text = math.floor(RGB_Format.R * 255)
			.. ", "
			.. math.floor(RGB_Format.G * 255)
			.. ", "
			.. math.floor(RGB_Format.B * 255)
			.. ", "
			.. library:round(a, 0.01)
		preview.BackgroundColor3 = Color
		preview_image.ImageTransparency = 1 - a

		sat.BackgroundColor3 = Color3.fromHSV(h, 1, 1)

		local s_offset = (s < 1) and 0 or -3
		local v_offset = (1 - v < 1) and 0 or -3
		sat_black_cursor.Position = dim2(s, s_offset, 1 - v, v_offset)

		cfg.color = Color
		cfg.alpha = a

		flags[cfg.flag] = {
			Color = Color,
			Transparency = a,
		}
		cfg.saved_color = hsv(s, s, v)

		cfg.callback(Color, a)
	end

	__input.FocusLost:Connect(function()
		local text = __input.Text
		local r, g, b, a = library:convert_string_rgb(text)

		if r and g and b and a then
			cfg.set(rgb(r, g, b), a)
		end
	end)

	function cfg.update_color()
		local mouse = uis:GetMouseLocation()

		if dragging_sat then
			s = math.clamp(
				(vec2(mouse.X, mouse.Y - gui_offset) - sat_white.AbsolutePosition).X / sat_white.AbsoluteSize.X,
				0,
				1
			)
			v = 1
				- math.clamp(
					(vec2(mouse.X, mouse.Y - gui_offset) - sat_black.AbsolutePosition).Y / sat_black.AbsoluteSize.Y,
					0,
					1
				)
		elseif dragging_hue then
			h = 1
				- math.clamp(
					1
						- (vec2(mouse.X, mouse.Y - gui_offset) - hue_inline.AbsolutePosition).X
							/ hue_inline.AbsoluteSize.X,
					0,
					1
				)
		elseif dragging_alpha then
			a = math.clamp(
				(vec2(mouse.X, mouse.Y - gui_offset) - alpha_inline.AbsolutePosition).X / alpha_inline.AbsoluteSize.X,
				0,
				1
			)
		end

		cfg.set(nil, nil)
	end

	alpha_inline.MouseButton1Down:Connect(function()
		dragging_alpha = true
	end)

	hue_inline.MouseButton1Down:Connect(function()
		dragging_hue = true
	end)

	sat_inline.MouseButton1Down:Connect(function()
		dragging_sat = true
	end)

	cfg.saved_color = hsv(h, s, v)
	local selected = normal
	flags[cfg.flag]["animation"] = "normal"

	rainbow.MouseButton1Down:Connect(function()
		selected.BackgroundTransparency = 1
		selected = "rainbow"
		rainbow.BackgroundTransparency = 0

		flags[cfg.flag]["animation"] = "rainbow"
		cfg.saved_color = hsv(s, s, v)
	end)

	fade_alpha.MouseButton1Down:Connect(function()
		selected.BackgroundTransparency = 1
		selected = "fade_alpha"
		fade_alpha.BackgroundTransparency = 0

		flags[cfg.flag]["animation"] = "fade_alpha"
		cfg.saved_color = hsv(s, s, v)
	end)

	fade.MouseButton1Down:Connect(function()
		selected.BackgroundTransparency = 1
		selected = "fade"
		fade.BackgroundTransparency = 0

		flags[cfg.flag]["animation"] = "fade"
		cfg.saved_color = hsv(s, s, v)
	end)

	normal.MouseButton1Down:Connect(function()
		selected.BackgroundTransparency = 1
		selected = "normal"
		normal.BackgroundTransparency = 0

		flags[cfg.flag]["animation"] = "normal"
		cfg.set(cfg.saved_color)
	end)

	uis.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging_sat = false
			dragging_hue = false
			dragging_alpha = false
		end
	end)

	uis.InputChanged:Connect(function(input)
		if
			(dragging_sat or dragging_hue or dragging_alpha)
			and input.UserInputType == Enum.UserInputType.MouseMovement
		then
			cfg.update_color()
		end
	end)

	cfg.set(cfg.color, cfg.alpha)

	self.previous_holder = parent

	library.config_flags[cfg.flag] = cfg.set

	task.spawn(function()
		while true do
			if selected ~= "normal" then
				cfg.set(
					hsv(
						selected == "rainbow" and library.sin or h,
						selected == "rainbow" and 1 or s,
						selected == "fade" and library.sin or v
					),
					selected == "fade_alpha" and library.sin
				)
			end
			task.wait()
		end
	end)

	return setmetatable(cfg, library)
end

function library:keybind(properties)
	local cfg = {
		flag = properties.flag or tostring(2 ^ math.random(1, 30) * 3),
		keybind_name = properties.keybind_name or nil,
		callback = properties.callback or function() end,
		open = false,
		binding = nil,
		name = properties.name or nil,
		key = properties.default or properties.key or nil,
		mode = properties.mode or "toggle",
		active = properties.default or false,
		display = properties.displayName or properties.display or properties.name or nil,
		hold_instances = {},
	}

	flags[cfg.flag] = {}

	local key = library:new_keybind({
		text = cfg.display,
		key = cfg.key,
		mode = cfg.mode,
	})

	-- Instances
	local right_components
	if cfg.name then
		local object = library:create("TextLabel", {
			Parent = self.holder,
			Name = "",
			FontFace = library.font,
			TextColor3 = Color3.fromRGB(170, 170, 170),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Text = cfg.name,
			TextStrokeTransparency = 0.5,
			Size = UDim2.new(1, -26, 0, 12),
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextSize = 12,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		right_components = library:create("Frame", {
			Parent = object,
			Name = "",
			Position = UDim2.new(1, 15, 0, 1),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			Size = UDim2.new(0, 0, 1, 0),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		})

		local list = library:create("UIListLayout", {
			Parent = right_components,
			Name = "",
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, 3),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
	end

	local keybind = library:create("TextButton", {
		Parent = cfg.name and right_components or self.right_holder,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = "ERROR",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(0, 16, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local content_inline = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(0, 57, 0, 0),
		Position = dim2(0, keybind.AbsolutePosition.X, 0, keybind.AbsolutePosition.Y - 5),
		BorderSizePixel = 0,
		ZIndex = 2,
		AutomaticSize = Enum.AutomaticSize.Y,
		Visible = false,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	keybind:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
		content_inline.Position = UDim2.new(0, keybind.AbsolutePosition.X, 0, keybind.AbsolutePosition.Y + 15)
	end)

	local content = library:create("Frame", {
		Parent = content_inline,
		Name = "",
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Size = UDim2.new(1, -4, 1, -4),
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	local options = library:create("Frame", {
		Parent = content,
		Name = "",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 2, 0, 2),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.new(1, -4, 1, -4),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(50, 50, 50),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = options,
		Name = "",
		Padding = UDim.new(0, 2),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local press = library:create("TextButton", {
		Parent = options,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "press",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(1, 0, 0, 12),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 2, 0, 2),
		BorderSizePixel = 0,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(65, 65, 65),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = press,
		Name = "",
		PaddingBottom = UDim.new(0, 1),
		PaddingLeft = UDim.new(0, 5),
	})

	local hold = library:create("TextButton", {
		Parent = options,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "hold",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(1, 0, 0, 12),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 2, 0, 2),
		BorderSizePixel = 0,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(65, 65, 65),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = hold,
		Name = "",
		PaddingBottom = UDim.new(0, 1),
		PaddingLeft = UDim.new(0, 5),
	})

	local always = library:create("TextButton", {
		Parent = options,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "always",
		TextStrokeTransparency = 0.5,
		Size = UDim2.new(1, 0, 0, 12),
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.new(0, 2, 0, 2),
		BorderSizePixel = 0,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(65, 65, 65),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = always,
		Name = "",
		PaddingBottom = UDim.new(0, 1),
		PaddingLeft = UDim.new(0, 5),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = options,
		Name = "",
		PaddingBottom = UDim.new(0, 4),
	})
	--

	function cfg.set_visible(bool)
		content_inline.Visible = bool

		if bool then
			if library.current_element_open and library.current_element_open ~= cfg then
				library.current_element_open.set_visible(false)
				library.current_element_open.open = false
			end

			library.current_element_open = cfg
		end
	end

	function cfg.set_mode(mode)
		cfg.mode = mode

		if mode == "always" then
			cfg.set(true)
		elseif mode == "hold" then
			cfg.set(false)
		end

		flags[cfg.flag] = {
			mode = cfg.mode,
			key = cfg.key,
			active = cfg.active,
		}

		flags[cfg.flag]["mode"] = mode
	end

	function cfg.set(input)
		if type(input) == "boolean" then
			local __cached = input

			if cfg.mode == "always" then
				__cached = true
			end

			cfg.active = __cached
			flags[cfg.flag]["active"] = __cached
			cfg.callback(__cached)

			flags[cfg.flag] = {
				mode = cfg.mode,
				key = cfg.key,
				active = cfg.active,
			}
		elseif tostring(input):find("Enum") then
			input = input.Name == "Escape" and "..." or input

			cfg.key = input or "..."

			local _text = keys[cfg.key] or tostring(cfg.key):gsub("Enum.", "")
			local _text2 = (tostring(_text):gsub("KeyCode.", ""):gsub("UserInputType.", "")) or "..."
			cfg.key_name = _text2

			flags[cfg.flag]["mode"] = cfg.mode
			flags[cfg.flag]["key"] = cfg.key

			keybind.Text = "[" .. string.lower(_text2) .. "]"

			cfg.callback(cfg.active or false)

			flags[cfg.flag] = {
				mode = cfg.mode,
				key = cfg.key,
				active = cfg.active,
			}
		elseif table.find({ "toggle", "hold", "always" }, input) then
			cfg.set_mode(input)

			if input == "always" then
				cfg.active = true
			end

			cfg.callback(cfg.active or false)

			flags[cfg.flag] = {
				mode = cfg.mode,
				key = cfg.key,
				active = cfg.active,
			}
		elseif type(input) == "table" then
			input.key = type(input.key) == "string" and input.key ~= "..." and library:convert_enum(input.key)
				or input.key

			input.key = input.key == Enum.KeyCode.Escape and "..." or input.key
			cfg.key = input.key or "..."

			cfg.mode = input.mode or "toggle"

			if input.active then
				cfg.active = input.active
			end

			flags[cfg.flag] = {
				mode = cfg.mode,
				key = cfg.key,
				active = cfg.active,
			}

			local text = tostring(cfg.key) ~= "Enums" and (keys[cfg.key] or tostring(cfg.key):gsub("Enum.", "")) or nil
			local __text = text and (tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", ""))

			keybind.Text = "[" .. string.lower(__text) .. "]" or "..."
			cfg.key_name = __text
		end

		if cfg.keybind_name then
			key.change_text(keybind.Text .. " " .. cfg.keybind_name .. " (" .. flags[cfg.flag].mode .. ")")
			key.set_visible(cfg.active)
		end
	end

	local selected

	hold.MouseButton1Click:Connect(function()
		if selected then
			selected.BackgroundTransparency = 1
		end
		selected = hold
		hold.BackgroundTransparency = 0

		cfg.set_mode("hold")
		cfg.set_visible(false)
		cfg.open = false

		key.update({
			text = cfg.display,
			key = cfg.key,
			mode = cfg.mode,
		})
	end)

	press.MouseButton1Click:Connect(function()
		if selected then
			selected.BackgroundTransparency = 1
		end
		selected = press
		press.BackgroundTransparency = 0

		cfg.set_mode("toggle")
		cfg.set_visible(false)
		cfg.open = false

		key.update({
			text = cfg.display,
			key = cfg.key,
			mode = cfg.mode,
		})
	end)

	always.MouseButton1Click:Connect(function()
		if selected then
			selected.BackgroundTransparency = 1
		end
		selected = always

		always.BackgroundTransparency = 0
		cfg.set_mode("always")
		cfg.set_visible(false)
		cfg.open = false

		key.update({
			text = cfg.display,
			key = cfg.key,
			mode = cfg.mode,
		})
	end)

	keybind.MouseButton2Click:Connect(function()
		cfg.open = not cfg.open

		cfg.set_visible(cfg.open)
	end)

	keybind.MouseButton1Down:Connect(function()
		task.wait()
		keybind.Text = "..."

		cfg.binding = library:connection(uis.InputBegan, function(input, game_event)
			if input.UserInputType == Enum.UserInputType.Keyboard then
				cfg.set(input.KeyCode)
			elseif
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.MouseButton2
				or input.UserInputType == Enum.UserInputType.MouseButton3
			then
				-- I put this giant elseif to avoid having "mousemovement" as a keybind

				cfg.set(input.UserInputType)
			end

			key.update({
				text = cfg.display,
				key = cfg.key,
				mode = cfg.mode,
			})
			cfg.binding:Disconnect()
			cfg.binding = nil
		end)
	end)

	library:connection(uis.InputBegan, function(input, game_event)
		if not game_event then
			if input.UserInputType == Enum.UserInputType.Keyboard then
				if input.KeyCode == cfg.key then
					if cfg.mode == "toggle" then
						toggled = not toggled
						cfg.set(toggled)
					elseif cfg.mode == "hold" then
						cfg.set(true)
					end
				end
			else
				if input.UserInputType == cfg.key then
					if cfg.mode == "toggle" then
						toggled = not toggled
						cfg.set(toggled)
					elseif cfg.mode == "hold" then
						cfg.set(true)
					end
				end
			end
		end
	end)

	library:connection(uis.InputEnded, function(input, game_event)
		if game_event then
			return
		end

		local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType

		if selected_key == cfg.key then
			if cfg.mode == "hold" then
				cfg.set(false)
			end
		end
	end)

	cfg.set({ mode = cfg.mode, active = cfg.active, key = cfg.key })
	key.update({
		text = cfg.display,
		key = cfg.key,
		mode = cfg.mode,
	})

	library.config_flags[cfg.flag] = cfg.set

	return setmetatable(cfg, library)
end

function library:button(properties)
	local cfg = {
		callback = properties.callback or function() end,
		name = properties.text or properties.name or "Button",
	}

	local button_inline = library:create("Frame", {
		Parent = self.holder,
		Name = "",
		Position = UDim2.new(0, -15, 0, 2),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -26, 0, 16),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local button = library:create("TextButton", {
		Parent = button_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = cfg.name,
		TextStrokeTransparency = 0.5,
		Position = UDim2.new(0, 2, 0, 2),
		Size = UDim2.new(1, -4, 1, -4),
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	button.MouseButton1Click:Connect(function()
		cfg.callback()
	end)

	return setmetatable(cfg, library)
end

function library:textbox(properties)
	local cfg = {
		placeholder = properties.placeholder
			or properties.placeholdertext
			or properties.holder
			or properties.holdertext
			or "type here...",
		default = properties.default,
		clear_on_focus = properties.clearonfocus or false,
		flag = properties.flag or "...",
		callback = properties.callback or function() end,
	}

	local textbox_inline = library:create("Frame", {
		Parent = self.holder,
		Name = "",
		Position = UDim2.new(0, -15, 0, 2),
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		Size = UDim2.new(1, -26, 0, 16),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(8, 8, 8),
	})

	local textbox = library:create("TextBox", {
		Parent = textbox_inline,
		Name = "",
		FontFace = library.font,
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(56, 56, 56),
		Text = "",
		TextStrokeTransparency = 0.5,
		Position = UDim2.new(0, 2, 0, 2),
		Size = UDim2.new(1, -4, 1, -4),
		ClearTextOnFocus = cfg.clear_on_focus,
		PlaceholderColor3 = Color3.fromRGB(90, 90, 90),
		CursorPosition = -1,
		PlaceholderText = cfg.placeholder,
		TextSize = 12,
		BackgroundColor3 = Color3.fromRGB(38, 38, 38),
	})

	textbox:GetPropertyChangedSignal("Text"):Connect(function()
		flags[cfg.flag] = textbox.text
		cfg.callback(textbox.text)
	end)

	function cfg.set(text)
		flags[cfg.flag] = text
		textbox.Text = text
		cfg.callback(text)
	end

	if cfg.default then
		cfg.set(cfg.default)
	end

	library.config_flags[cfg.flag] = cfg.set

	return setmetatable(cfg, library)
end

function library:panel(properties)
	if library.__panel == true then
		return
	end

	library.__panel = true

	local cfg = {
		name = properties.name or "Are you sure?",
		options = properties.options or { "Confirm", "Discard" },
		callback = properties.callback or function() end,
	}

	local panel_main_frame = library:create("Frame", {
		Parent = library.gui,
		Name = "",
		BackgroundTransparency = 0.4000000059604645,
		Size = UDim2.new(1, 0, 1, 0),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		ZIndex = 3,
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	})

	local holder = library:create("Frame", {
		Parent = panel_main_frame,
		Name = "",
		BorderColor3 = Color3.fromRGB(19, 19, 19),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		ZIndex = 4,
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundColor3 = Color3.fromRGB(40, 40, 40),
	})

	local inline1 = library:create("Frame", {
		Parent = holder,
		Name = "",
		BorderColor3 = Color3.fromRGB(8, 8, 8),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundColor3 = Color3.fromRGB(56, 56, 56),
	})

	local main = library:create("Frame", {
		Parent = inline1,
		Name = "",
		Position = UDim2.new(0, 4, 0, 4),
		BorderColor3 = Color3.fromRGB(26, 26, 26),
		Size = UDim2.new(1, -8, 1, -8),
		BorderSizePixel = 2,
		BackgroundColor3 = Color3.fromRGB(26, 26, 26),
	})

	local UIStroke = library:create("UIStroke", {
		Parent = main,
		Name = "",
		Color = Color3.fromRGB(57, 57, 57),
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local tabs = library:create("Frame", {
		Parent = main,
		Name = "",
		Position = UDim2.new(0, 8, 0, 8),
		BorderColor3 = Color3.fromRGB(8, 8, 8),
		Size = UDim2.new(1, -16, 1, -16),
		BorderSizePixel = 2,
		BackgroundColor3 = Color3.fromRGB(22, 22, 22),
	})

	local UIStroke = library:create("UIStroke", {
		Parent = tabs,
		Name = "",
		Color = Color3.fromRGB(57, 57, 57),
		LineJoinMode = Enum.LineJoinMode.Miter,
	})

	local UIPadding = library:create("UIPadding", {
		Parent = tabs,
		Name = "",
		PaddingTop = UDim.new(0, 5),
		PaddingBottom = UDim.new(0, 22),
		PaddingRight = UDim.new(0, 20),
		PaddingLeft = UDim.new(0, 20),
	})

	local aimbot = library:create("TextLabel", {
		Parent = tabs,
		Name = "",
		FontFace = library.font,
		LineHeight = 1.2000000476837158,
		TextStrokeTransparency = 0.5,
		AnchorPoint = Vector2.new(0.5, 0),
		TextSize = 12,
		Size = UDim2.new(0, 0, 0, 11),
		TextColor3 = Color3.fromRGB(170, 170, 170),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		Text = cfg.name,
		BackgroundTransparency = 1,
		Position = UDim2.new(0.5, 0, 0, 8),
		BorderSizePixel = 0,
		TextYAlignment = Enum.TextYAlignment.Top,
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = aimbot,
		Name = "",
		PaddingTop = UDim.new(0, 6),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = tabs,
		Name = "",
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 4),
	})

	local Frame = library:create("Frame", {
		Parent = tabs,
		Name = "",
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	})

	local UIListLayout = library:create("UIListLayout", {
		Parent = Frame,
		Name = "",
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 3),
	})

	local UIPadding = library:create("UIPadding", {
		Parent = Frame,
		Name = "",
	})

	-- local textbox_inline = library:create("Frame", {
	--     Parent = Frame,
	--     Name = "",
	--     Position = UDim2.new(0, -15, 0, 2),
	--     BorderColor3 = Color3.fromRGB(19, 19, 19),
	--     Size = UDim2.new(0, 130, 0, 16),
	--     BorderSizePixel = 0,
	--     BackgroundColor3 = Color3.fromRGB(8, 8, 8)
	-- })

	-- local textbox = library:create("TextBox", {
	--     Parent = textbox_inline,
	--     Name = "",
	--     FontFace = library.font,
	--     TextColor3 = Color3.fromRGB(170, 170, 170),
	--     BorderColor3 = Color3.fromRGB(56, 56, 56),
	--     Text = "",
	--     TextStrokeTransparency = 0.5,
	--     Size = UDim2.new(1, -4, 1, -4),
	--     PlaceholderColor3 = Color3.fromRGB(90, 90, 90),
	--     Position = UDim2.new(0, 2, 0, 2),
	--     PlaceholderText = "name",
	--     TextSize = 12,
	--     BackgroundColor3 = Color3.fromRGB(38, 38, 38)
	-- })
	for _, v in next, cfg.options do
		local button_inline = library:create("Frame", {
			Parent = Frame,
			Name = "",
			Position = UDim2.new(0, 0, 0, 4),
			BorderColor3 = Color3.fromRGB(19, 19, 19),
			Size = UDim2.new(0, 130, 0, 16),
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.fromRGB(8, 8, 8),
		})
		local button = library:create("TextButton", {
			Parent = button_inline,
			Name = "",
			FontFace = library.font,
			TextColor3 = Color3.fromRGB(170, 170, 170),
			BorderColor3 = Color3.fromRGB(56, 56, 56),
			Text = v,
			TextStrokeTransparency = 0.5,
			Position = UDim2.new(0, 2, 0, 2),
			Size = UDim2.new(1, -4, 1, -4),
			TextSize = 12,
			BackgroundColor3 = Color3.fromRGB(38, 38, 38),
		})
		button.MouseButton1Click:Connect(function()
			cfg.callback(v)
			panel_main_frame:Destroy()
			library.__panel = false
		end)
	end
end
return library
]==]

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

	-- ------------------------------------------------------------ Sample UI library
	-- Executor functions the library itself needs: loadstring (here), makefolder, isfile, writefile, getcustomasset and game:HttpGet.
	-- HttpGet is used only on the first run, to download the library font into the "sample_new" folder. If one is missing the library
	-- fails inside pcall below and no menu is created (the features keep running with the embedded config).
	if type(loadstring) ~= "function" then
		warn("[panel] menu: this executor has no loadstring, so Sample UI cannot be compiled")
		return nil
	end
	local chunk, compileErr = loadstring(LIB_SOURCE)
	if not chunk then
		warn("[panel] menu: Sample UI failed to compile: " .. tostring(compileErr))
		return nil
	end
	local okLib, libErr = pcall(chunk)
	local library = genv.library
	if not okLib or type(library) ~= "table" or type(library.window) ~= "function" then
		-- A half-started library has no unload(), and the next load would call it: drop it.
		if not okLib then
			genv.library = nil
		end
		warn("[panel] menu: Sample UI failed to start: " .. tostring(libErr))
		return nil
	end
	local flags = library.flags

	-- ------------------------------------------------------------ applying changes
	-- The library calls every callback while it creates or refreshes an element: those calls are not user edits.
	local building = true
	local pendingAt = nil
	local pendingReset = false
	local refreshers = {}
	local binds = {}

	-- isColor: a color or opacity edit changes nothing the features hold state for, so it skips resetTransient.
	local function commit(path, value, isColor)
		if building then
			return
		end
		if getPath(state.cfg, path) == value then
			return
		end
		if setPath(state.cfg, path, value) then
			pendingAt = os.clock()
			if not isColor then
				pendingReset = true
			end
		end
	end

	local window = nil

	local function applyNow()
		pendingAt = nil
		state.version = state.version + 1
		if pendingReset then
			pendingReset = false
			env.resetTransient()
		end
		writeSaved()
		local sp = state.cfg.utilities and state.cfg.utilities.streamproof
		env.applyStreamproof(sp ~= nil and sp.enabled == true, library.gui)
	end

	local function refreshAll()
		building = true
		for _, fn in ipairs(refreshers) do
			local ok, err = pcall(fn)
			if not ok then
				warnOnce("menuRefresh", "menu: refreshing a control failed: " .. tostring(err))
			end
		end
		for _, b in ipairs(binds) do
			b.snapshot()
		end
		building = false
	end

	-- ------------------------------------------------------------ key binds
	-- The library keybind stores an Enum item and a mode ("toggle" / "hold" / "always"); the config stores a key name and
	-- "Hold" / "Toggle" / "Always" / "Click". The features read only state.cfg, so the library keybind is used as the key picker:
	-- syncBinds copies what the user picked there back into state.cfg.
	-- Not available in this picker: mouse side buttons 4 / 5 and the Click mode. A value already in the config keeps working and
	-- stays until the user rebinds that control (Click is shown as toggle).
	local MODE_TO_LIB = { Hold = "hold", Toggle = "toggle", Always = "always", Click = "toggle" }
	local LIB_TO_MODE = { hold = "Hold", toggle = "Toggle", always = "Always" }

	local function enumFor(name)
		if type(name) ~= "string" then
			return nil
		end
		if string.match(name, "^MouseButton[123]$") then
			return Enum.UserInputType[name]
		end
		local ok, code = pcall(function()
			return Enum.KeyCode[name]
		end)
		if ok then
			return code
		end
		return nil
	end

	-- Config key name for what the library holds, or nil for anything the script cannot read (Escape's "...", mouse movement).
	local function nameOf(k)
		if typeof(k) ~= "EnumItem" then
			return nil
		end
		if k.EnumType == Enum.KeyCode and k ~= Enum.KeyCode.Unknown then
			return k.Name
		end
		if k.EnumType == Enum.UserInputType and string.match(k.Name, "^MouseButton[123]$") then
			return k.Name
		end
		return nil
	end

	-- path points at a { type, key } node, or at a plain key string when `plain`. `named` puts a label on the row of its own;
	-- otherwise the key chip sits on the right of the toggle created just before.
	local function addBind(section, path, labelText, plain, named)
		local node = getPath(state.cfg, path)
		local keyName = plain and node or node.key
		local libMode = plain and "toggle" or (MODE_TO_LIB[node.type] or "toggle")
		section:keybind({
			name = named and labelText or nil,
			flag = path,
			key = enumFor(keyName),
			mode = libMode,
			display = labelText,
			keybind_name = labelText,
		})
		local b = { flag = path, path = path, plain = plain }
		function b.snapshot()
			local f = flags[path]
			if type(f) == "table" then
				b.lastKey, b.lastMode = tostring(f.key), tostring(f.mode)
			end
		end
		b.snapshot()
		binds[#binds + 1] = b
		refreshers[#refreshers + 1] = function()
			local cur = getPath(state.cfg, path)
			local kn = plain and cur or cur.key
			local lm = plain and "toggle" or (MODE_TO_LIB[cur.type] or "toggle")
			local setter = library.config_flags[path]
			if setter then
				setter({ mode = lm, key = enumFor(kn), active = false })
			end
		end
	end

	local function syncBinds()
		for _, b in ipairs(binds) do
			local f = flags[b.flag]
			if type(f) == "table" then
				local k, m = tostring(f.key), tostring(f.mode)
				if k ~= b.lastKey or m ~= b.lastMode then
					local keyChanged, modeChanged = k ~= b.lastKey, m ~= b.lastMode
					b.lastKey, b.lastMode = k, m
					if keyChanged then
						local name = nameOf(f.key)
						if name then
							commit(b.plain and b.path or (b.path .. ".key"), name)
						end
					end
					if modeChanged and not b.plain and LIB_TO_MODE[f.mode] then
						commit(b.path .. ".type", LIB_TO_MODE[f.mode])
					end
				end
			end
		end
	end

	-- ------------------------------------------------------------ controls (one builder per spec row kind)
	local function addColor(section, path, opPath, name)
		local function read()
			local a = 1
			if opPath then
				a = getPath(state.cfg, opPath)
			end
			return hexToColor3(getPath(state.cfg, path)), a
		end
		local c0, a0 = read()
		local cp = section:colorpicker({
			name = name,
			flag = path,
			color = c0,
			alpha = a0,
			callback = function(c, a)
				commit(path, "#" .. string.lower(c:ToHex()), true)
				if opPath and type(a) == "number" then
					commit(opPath, tonumber(string.format("%.2f", a)), true)
				end
			end,
		})
		refreshers[#refreshers + 1] = function()
			local c, a = read()
			cp.set(c, a)
		end
	end

	local function addSlider(section, row)
		local value = getPath(state.cfg, row.path)
		local lo = math.min(row.min or value, value)
		local hi = math.max(row.max or value, value)
		local s = section:slider({
			name = row.label,
			flag = row.path,
			min = lo,
			max = hi,
			interval = row.step or 1,
			default = value,
			callback = function(x)
				commit(row.path, tonumber(string.format("%.4f", x)))
			end,
		})
		refreshers[#refreshers + 1] = function()
			s.set(getPath(state.cfg, row.path))
		end
	end

	local function addEnum(section, row)
		local d = section:dropdown({
			name = row.label,
			flag = row.path,
			items = row.options,
			default = getPath(state.cfg, row.path),
			callback = function(v)
				if type(v) == "string" then
					commit(row.path, v)
				end
			end,
		})
		refreshers[#refreshers + 1] = function()
			d.set(getPath(state.cfg, row.path))
		end
	end

	local function addCheck(section, row)
		local value = getPath(state.cfg, row.path) == true
		local t = section:toggle({
			name = row.label,
			flag = row.path,
			default = value,
			enabled = value,
			callback = function(v)
				commit(row.path, v == true)
			end,
		})
		refreshers[#refreshers + 1] = function()
			local v = getPath(state.cfg, row.path) == true
			t.enabled = v
			t.set(v)
		end
		-- Swatches and the key chip attach to the right of the toggle that was just created.
		for _, sw in ipairs(row.sw or {}) do
			addColor(section, sw.path, sw.op, nil)
		end
		if row.bind then
			addBind(section, row.bind, row.label, false, false)
		end
	end

	local function addRow(section, row)
		local ok, err = pcall(function()
			if row.k == "check" then
				addCheck(section, row)
			elseif row.k == "slider" or row.k == "num" then
				addSlider(section, row)
			elseif row.k == "enum" then
				addEnum(section, row)
			elseif row.k == "color" then
				addColor(section, row.path, row.op, row.label)
			elseif row.k == "bind" then
				addBind(section, row.path, row.label, false, true)
			elseif row.k == "key" then
				addBind(section, row.path, row.label, true, true)
			end
		end)
		if not ok then
			warn("[panel] menu: control '" .. tostring(row.path or row.label) .. "' was skipped: " .. tostring(err))
		end
	end

	-- ------------------------------------------------------------ layout
	-- The spec tabs are grouped into the window tabs Combat, Movement, Visuals, Rage and Misc
	-- (every other spec tab: Safety, plus the Config panel, goes to Misc). The library has no sub-tabs: each spec sub-tab that has rows
	-- becomes its own section ("Aimbot", "Aimbot - Prediction", ...). Spec hints and help texts are not shown (no tooltips here).
	local TAB_OF = { combat = "Combat", character = "Movement", visual = "Visuals", rage = "Rage" }
	local TAB_ORDER = { "Combat", "Movement", "Visuals", "Rage", "Misc" }
	-- Tabs listed here are always shown, even with no panels in them yet (Rage has no features assigned).
	local ALWAYS_SHOW = { Rage = true }

	local function sectionsOf(panel)
		local out = {}
		if panel.rows then
			out[1] = { title = panel.title, rows = panel.rows }
		else
			local first = true
			for _, st in ipairs(panel.subtabs) do
				if #st.rows > 0 then
					out[#out + 1] = { title = first and panel.title or (panel.title .. " - " .. st.name), rows = st.rows }
					first = false
				end
			end
		end
		return out
	end

	-- One entry per spec panel: build(tab, side) creates its sections in that column; weight balances the two columns.
	local entriesOf = { Combat = {}, Movement = {}, Visuals = {}, Rage = {}, Misc = {} }
	for _, tabSpec in ipairs(SPEC.tabs) do
		local target = entriesOf[TAB_OF[tabSpec.id] or "Misc"]
		local twoColumns = #tabSpec.columns >= 2
		for ci, col in ipairs(tabSpec.columns) do
			for _, panel in ipairs(col) do
				local sections = sectionsOf(panel)
				local weight = 0
				for _, s in ipairs(sections) do
					weight = weight + #s.rows + 2
				end
				target[#target + 1] = {
					side = twoColumns and ((ci == 1) and "left" or "right") or nil,
					weight = weight,
					build = function(tab, side)
						for _, s in ipairs(sections) do
							local sec = tab:section({ name = s.title, side = side })
							for _, row in ipairs(s.rows) do
								addRow(sec, row)
							end
						end
					end,
				}
			end
		end
	end

	-- Config panel (not in the UI spec): reset, the legit preset and unload.
	entriesOf.Misc[#entriesOf.Misc + 1] = {
		weight = 5,
		build = function(tab, side)
			local sec = tab:section({ name = "Config", side = side })
			sec:button({
				name = "Reset to defaults",
				callback = function()
					mergeInto(state.cfg, defaults)
					refreshAll()
					pendingAt = os.clock()
					pendingReset = true
					library:notification({ text = "defaults restored", time = 3 })
				end,
			})
			sec:button({
				name = "Legit preset (video)",
				callback = function()
					mergeInto(state.cfg.combat.aimbot, defaults.combat.aimbot)
					mergeInto(state.cfg.visual, defaults.visual)
					mergeInto(state.cfg, LEGIT_PRESET)
					validate(state.cfg, defaults)
					refreshAll()
					pendingAt = os.clock()
					pendingReset = true
					library:notification({ text = "legit preset applied", time = 3 })
				end,
			})
			sec:button({
				name = "Unload script",
				callback = function()
					env.unload("menu")
				end,
			})
		end,
	}

	-- ------------------------------------------------------------ window
	window = library:window({
		name = ";( | by joju",
		watermark = "made by joju | discord.gg/SrKfV3BNQS",
		tab_count = #TAB_ORDER,
	})
	window.toggle_list(false) -- the library's keybind list follows its own key state, not the script's, so it is kept hidden
	window.toggle_playerlist(false)

	local firstTab = nil
	for _, tabName in ipairs(TAB_ORDER) do
		local entries = entriesOf[tabName]
		if #entries > 0 or ALWAYS_SHOW[tabName] then
			local tab = window:tab({ name = tabName })
			firstTab = firstTab or tab
			local wl, wr = 0, 0
			for _, entry in ipairs(entries) do
				local side = entry.side or ((wl <= wr) and "left" or "right")
				local ok, err = pcall(entry.build, tab, side)
				if not ok then
					warn("[panel] menu: a panel of tab " .. tabName .. " failed: " .. tostring(err))
				end
				if side == "left" then
					wl = wl + entry.weight
				else
					wr = wr + entry.weight
				end
			end
		end
	end
	if firstTab then
		firstTab.open_tab()
	end

	-- Everything created above was initial state, not a user edit.
	for _, b in ipairs(binds) do
		b.snapshot()
	end
	building = false

	do
		local sp = state.cfg.utilities and state.cfg.utilities.streamproof
		env.applyStreamproof(sp ~= nil and sp.enabled == true, library.gui)
	end

	-- ------------------------------------------------------------ menu key, bind sync, debounce
	local menuVisible = true
	connections[#connections + 1] = UserInputService.InputBegan:Connect(function(input)
		if UserInputService:GetFocusedTextBox() ~= nil then
			return
		end
		if input.UserInputType == Enum.UserInputType.Keyboard and TOGGLE_KEYS[input.KeyCode.Name] then
			menuVisible = not menuVisible
			-- Open pickers and drop-downs live outside the window frame: close them with it.
			local open = library.current_element_open
			if open then
				pcall(function()
					open.set_visible(false)
					open.open = false
				end)
				library.current_element_open = nil
			end
			window.set_menu_visibility(menuVisible)
			window.toggle_watermark(menuVisible)
		end
	end)

	connections[#connections + 1] = RunService.Heartbeat:Connect(function()
		syncBinds()
		if pendingAt and os.clock() - pendingAt >= APPLY_DELAY then
			applyNow()
		end
	end)

	state.unloadHooks = state.unloadHooks or {}
	state.unloadHooks[#state.unloadHooks + 1] = function()
		pcall(library.unload, library)
	end

	print("[panel] menu ready (Sample UI). Toggle it with RightShift or Insert. Settings are saved to "
		.. ((type(writefile) == "function") and SAVE_FILE or "(nowhere: this executor has no writefile)"))
	return { library = library, window = window, commit = commit, applyNow = applyNow, validate = validate, mergeInto = mergeInto }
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
