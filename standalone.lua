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
      "method": "Camera",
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
        "part": "Closest Point",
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
	return UserInputService:GetFocusedTextBox() ~= nil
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

local BODY_PARTS = { "Head", "UpperTorso", "Torso", "HumanoidRootPart" }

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

-- origin: the screen point distances are measured from (the cursor by default).
local function pickTarget(fov, requireVisible, origin)
	local m = origin or UserInputService:GetMouseLocation()
	local radius = fovRadius(fov)
	local best, bestD
	for _, ent in ipairs(playerEntities()) do
		local v, on = Camera:WorldToViewportPoint(ent.root.Position)
		if on then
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
local function targetFor(fov, origin)
	local sel = state.cfg.main.selection
	if sel.mode == "Manual" then
		if state.manualLock and not validEntity(state.manualLock) then
			state.manualLock = nil
		end
		return markTarget(state.manualLock)
	end
	return markTarget(pickTarget(fov or sel.fov, requireVisible(), origin))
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

local function aimPart(ent, hitLocation, origin)
	local want = hitLocation.part
	if want ~= "Closest Point" then
		local p = ent.model:FindFirstChild(want)
		if p and p:IsA("BasePart") then
			return p
		end
		return ent.root
	end
	local m = origin or UserInputService:GetMouseLocation()
	local best, bestD
	for _, name in ipairs(BODY_PARTS) do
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
	local ent = targetFor(a.fov)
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

-- Teammates by Player.Team. With no teams in the game LocalPlayer.Team is nil and nobody counts as a teammate.
local function sameTeam(ent)
	local mine = LocalPlayer.Team
	return mine ~= nil and ent.player.Team == mine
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

local R15_BONES = {
	{ "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
	{ "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
	{ "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
	{ "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
	{ "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
}
local R6_BONES = {
	{ "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" }, { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
}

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

local function drawSkeleton(o, ent, color)
	local bones = ent.model:FindFirstChild("UpperTorso") and R15_BONES or R6_BONES
	for i, pair in ipairs(bones) do
		local a = ent.model:FindFirstChild(pair[1])
		local b = ent.model:FindFirstChild(pair[2])
		if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
			local va = Camera:WorldToViewportPoint(a.Position)
			local vb = Camera:WorldToViewportPoint(b.Position)
			if va.Z > 0 and vb.Z > 0 then
				setLine(o, "bone" .. i, Vector2.new(va.X, va.Y), Vector2.new(vb.X, vb.Y), color, 4)
			end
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

	if ind.skeleton.enabled then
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
		or ind.distance.enabled or ind.equippedItem.enabled or ind.skeleton.enabled or ind.headDot.enabled or ind.profilePicture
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
				local shown = drawEntity(ent, color, p.maxDistance, p.box, function(dist)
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
	removeAllEsp()
	releaseTrigger()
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
	loadEmbedded()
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
