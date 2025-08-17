TFAVOX_Models = TFAVOX_Models or {}
local model = "models/Kotachi_SL/aether_gazer/rstar/Kotachi_SL/Kotachi_SL.mdl" --<< REPLACE THIS WITH YOUR TARGET MODEL, USE FORWARD SLASHES

--[[CONVENIENCE FUNCTIONS, DO NOT EDIT FROM THIS POINT UNTIL CLEAR ]]--

local tmptbl = string.Split(model,"/")
local mdlprefix = tmptbl[#tmptbl] or model
mdlprefix = string.Replace(mdlprefix,".mdl","")
if model == "models/player/player.mdl" then return end

--[[CLEAR]]--

--[[
--To give VOX sound paths, I recommend TFAVOX_GenerateSound.
--TFAVOX_GenerateSound( mdlprefix, "sound_event_here", { "path/to/sound1.wav", "path/to/sound2.wav", "path/to/sound3.wav" }
--You may have as many sounds as you want in the GenerateSound table ^^
--Please have at least one.

--If you insist on doing things manually, ['sound'] can be a TABLE | { "sound1.wav", "sound2.wav", "sound3.wav" } | or a STRING  | "snd" |
--Manual sounds require soundscripts.

--TFA VOX will now automatically calculate delays.
--If you need to manually override, feed ['delay'] with a TABLE | {min,max} | or a NUMBER | 999 |
]]--

TFAVOX_Models[model] = {
	['main'] = {--subtable id
		['crithit'] = {
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "crithit", { "kotachi/heavyhit1.ogg", "kotachi/heavyhit2.ogg" } )
		},
		['death'] = {
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "death", { "Kotachi/death.ogg" } )
		},
		['spawn'] = {
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "spawn", { "Kotachi/ready1.ogg", "Kotachi/ready2.ogg", "Kotachi/ready3.ogg", "Kotachi/ready4.ogg" } )
		},
		['pickup'] = {
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "pickup", { "Kotachi/newweapon.ogg" } )
		},
	},
	['murder'] = {
		['generic'] = {
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "murdgener", { "Kotachi/enemydown1.ogg", "Kotachi/enemydown2.ogg", "Kotachi/enemydown3.ogg" } )
		}
	},
	['damage'] = {
		[HITGROUP_GENERIC] = {
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "HITGROUP_GENERIC", { "Kotachi/pain1.ogg", "Kotachi/pain2.ogg", "Kotachi/pain3.ogg", "Kotachi/pain4.ogg" } )
		}
	},
	['callouts'] = {
	    ['chat'] = { -- callout classname in these quotes
			['name'] = "Chat",--Callout friendly name ( what you see in the wheel )
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "chat", { "Kotachi/chat1.ogg", "Kotachi/chat2.ogg", "Kotachi/chat3.ogg", "Kotachi/chat4.ogg", "Kotachi/chat5.ogg", "Kotachi/chat6.ogg" } )
		},
		['taunt'] = { -- callout classname in these quotes
			['name'] = "Taunt",--Callout friendly name ( what you see in the wheel )
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "taunt", { "Kotachi/taunt1.ogg", "Kotachi/taunt2.ogg", "Kotachi/taunt3.ogg", "Kotachi/taunt4.ogg" } )
		},
		['Introduce'] = { -- callout classname in these quotes
			['name'] = "Introduce",--Callout friendly name ( what you see in the wheel )
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "Introduce", { "Kotachi/introduce.ogg" } )
		},
		['intimidate'] = { -- callout classname in these quotes
			['name'] = "Intimidate",--Callout friendly name ( what you see in the wheel )
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "intimidate", { "Kotachi/insult1.ogg", "Kotachi/insult2.ogg", "Kotachi/insult3.ogg" } )
		},
		['move forward'] = { -- callout classname in these quotes
			['name'] = "Move forward",--Callout friendly name ( what you see in the wheel )
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "move forward", { "Kotachi/go.ogg" } )
		},
		['Idle'] = { -- callout classname in these quotes
			['name'] = "Idle",--Callout friendly name ( what you see in the wheel )
			['delay']= nil,
			['sound'] = TFAVOX_GenerateSound( mdlprefix, "Idle", { "kotachi/idle.ogg" } )
		}
	}
}