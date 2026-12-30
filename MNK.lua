-------------------------------------------------------------------------------------------------------------------
-- Setup functions for this job.  Generally should not be modified.
-------------------------------------------------------------------------------------------------------------------

-- Initialization function for this job file.
function get_sets()
    mote_include_version = 2
    
    -- Load and initialize the include file.
    include('Mote-Include.lua')
	include('Sef-Utility.lua')
end


-- Setup vars that are user-independent.  state.Buff vars initialized here will automatically be tracked.
function job_setup()
    state.Buff.Footwork = buffactive.Footwork or false
    state.Buff.Impetus = buffactive.Impetus or false

    state.FootworkWS = M(false, 'Footwork on WS')

    info.impetus_hit_count = 0
    windower.raw_register_event('action', on_action_for_impetus)
end


-------------------------------------------------------------------------------------------------------------------
-- User setup functions for this job.  Recommend that these be overridden in a sidecar file.
-------------------------------------------------------------------------------------------------------------------

-- Setup vars that are user-dependent.  Can override this function in a sidecar file.
function user_setup()
    state.OffenseMode:options('SB', 'Hybrid', 'Normal', 'Acc', 'Defense')
    state.WeaponskillMode:options('Normal', 'SB', 'Acc', 'Def')
    state.HybridMode:options('Normal', 'PDT', 'Counter')
    state.PhysicalDefenseMode:options('PDT', 'HP')
	state.IdleMode:options('Normal', 'MDB')
	state.Hoxne = M('Off', 'On')
	state.ResistDeath = M('Off', 'On')

    update_combat_form()
    update_melee_groups()
	
	send_command('bind !p input /item Panacea <me>')  --Alt + P
	send_command('bind f10 gs c cycle WeaponSkillMode') --'F10'
	send_command('bind ^f10 gs c cycle Hoxne') --Ctrl + 'F10'
	
	gear.CapeSTP = {name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Store TP"+10','Phys. dmg. taken-10%'}}
	gear.CapeWSD = {name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%'}}
	gear.CapeDA = {name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','"Dbl.Atk."+10'}}
	
    select_default_macro_book()
end

-- Define sets and vars used by this job file.
function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------
    
    -- Precast Sets
    include('Sef-Utility.lua')
	include('Sef-Gear.lua')
    
	sets.enmity = {head="Halitus helm", neck="Moonlight necklace", ear2="Cryptic earring", 
		body="Emet harness +1", hands="Kurys gloves", ring1="Eihwaz ring", ring2="Supershear ring",
		waist="Goading belt",feet="Ahosi leggings"}
	
    -- Precast sets to enhance JAs on use
    sets.precast.JA['Hundred Fists'] = {legs="Hesychast's Hose +3"}
    sets.precast.JA['Boost'] = {hands="Anchorite's Gloves +2",waist="Ask Sash"}
    sets.precast.JA['Dodge'] = {feet="Anchorite's Gaiters +4"}
    sets.precast.JA['Focus'] = {head="Anchorite's Crown +2"}
    sets.precast.JA['Counterstance'] = {feet="Hesychast's Gaiters +3"}
    sets.precast.JA['Footwork'] = {feet="Bhikku Gaiters +3"}
    sets.precast.JA['Formless Strikes'] = {body="Hesychast's Cyclas +3"}
    sets.precast.JA['Mantra'] = {feet="Hesychast's Gaiters +3"}
	
	sets.precast.JA['Vallation'] = sets.enmity
    sets.precast.JA['Valiance'] = sets.enmity
    sets.precast.JA['Pflug'] = sets.enmity
	sets.precast.JA['Swordplay'] = sets.enmity


    sets.precast.JA['Chi Blast'] = {
        head="Hesychast's Crown +3",
        hands="Hesychast's Gloves +3",
        legs="Hesychast's Hose +3",feet="Anchorite's Gaiters +4"}

    sets.precast.JA['Chakra'] = {--ammo="Iron Gobbet",
        head="Null Masque",neck="Unmoving Collar +1",ear1="Tuisto earring",
        body="Anchorite's Cyclas +2",hands="Hesychast's Gloves +3",ring1="Niqmaddu Ring",ring2="Gelatinous Ring +1",
        back="Moonlight Cape",waist="Caudata Belt",legs="Kendatsuba Hakama +1",feet="Bhikku Gaiters +3"}

    -- Waltz set (chr and vit)
    sets.precast.Waltz = {																									--0
        head="Mummu Bonnet +2",neck="Unmoving collar +1",ear1="Tuisto earring",ear2="Odnowa earring +1",					--9r, 0, 0, 0
        body="Passion jacket",hands=gear.HercWaltzHands,ring1="Gelatinous Ring +1",ring2="Metamorph Ring +1",				--13, 11, 0, 0
        back="Moonlight Cape",waist="Platinum moogle Belt",legs="Dashing subligar",feet=gear.HercWaltzFeet}					--0, 0, 10, 11
		-- 45%  
        
    -- Don't need any special gear for Healing Waltz.
    sets.precast.Waltz['Healing Waltz'] = {}

    sets.precast.Step = {waist="Chaac Belt"}
    sets.precast.Flourish1 = {waist="Chaac Belt"}


    -- Fast cast sets for spells
    
    sets.precast.FC = {ammo="Sapience Orb",																		--2
		head=gear.HercHatFC, neck="Voltsurge Torque", ear1="Etiolation Earring", ear2="Loquacious Earring",		--13, 4, 1, 2
		body=gear.AdhemarFC, hands="Leyline Gloves", ring2="Prolix Ring",										--10, 8, 2
		legs="Rawhide trousers", feet=gear.HercFeetFC}															--4, 5
		--51 FC

    sets.precast.FC.Utsusemi = set_combine(sets.precast.FC, {body="Passion Jacket",neck="Magoraga Beads"})

       
    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
    
	sets.precast.WS = {ammo="Knobkierrie",
        head="Kendatsuba Jinpachi +1",neck="Fotia gorget",ear1="Sherida Earring",ear2="Moonshade Earring",
        body="Mpaca's doublet",hands="Mpaca's Gloves",ring1="Niqmaddu Ring",ring2="Gere Ring",
        back=gear.CapeDA,waist="Moonbow Belt +1",legs="Mpaca's hose",feet="Mpaca's boots"}
		
	sets.precast.WS.Def = {ammo="Knobkierrie",
        head="Nyame Helm",neck="Fotia gorget",ear1="Sherida Earring",ear2="Moonshade Earring",
        body="Nyame Mail",hands="Nyame gauntlets",ring1="Shadow Ring",ring2="Gere Ring",
        back=gear.CapeDA,waist="Moonbow Belt +1",legs="Nyame flanchard",feet="Nyame sollerets"}
    
	sets.precast.WSAcc = {}
	
	sets.precast.WS.SB = {ammo="Knobkierrie",
        head="Mpaca's cap",neck="Monk's Nodowa +2",ear1="Sherida Earring",ear2="Moonshade Earring",
        body="Kendatsuba Samue +1",hands="Bhikku Gloves +3",ring1="Niqmaddu Ring",ring2="Gere Ring",
        back=gear.CapeDA,waist="Moonbow Belt +1",legs="Mpaca's hose",feet="Mpaca's boots"}
    
	sets.precast.WSMod = {ammo="Crepuscular pebble", neck="Monk's nodowa +2"}
    sets.precast.MaxTP = {ear2="Sherida Earring"}
    sets.precast.WS.Acc = set_combine(sets.precast.WS, sets.precast.WSAcc)
    sets.precast.WS.Mod = set_combine(sets.precast.WS, sets.precast.WSMod)

    -- Specific weaponskill sets.    

	-- 30% STR 30% DEX
    sets.precast.WS['Raging Fists']    = set_combine(sets.precast.WS, {
		head="Mpaca's Cap",	neck="Fotia Gorget", ear1="Moonshade Earring", ear2="Schere Earring",
        body="Mpaca's doublet",	hands="Mpaca's Gloves",	ring1="Niqmaddu Ring", ring2="Gere Ring",
        back=gear.CapeDA, waist="Moonbow Belt +1", legs="Mpaca's hose", feet="Mpaca's boots"
	})
	
	--20% STR 50% DEX
    sets.precast.WS['Howling Fist']    = set_combine(sets.precast.WS, {
		head="Mpaca's Cap",	neck="Fotia Gorget", ear1="Moonshade Earring", ear2="Schere Earring",
		body="Nyame Mail", hands="Nyame Gauntlets", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back=gear.CapeDA, waist="Moonbow Belt +1", legs="Nyame Flanchard", feet="Nyame Sollerets"
		})
    
	-- 15% STR 15% VIT
	sets.precast.WS['Asuran Fists']    = set_combine(sets.precast.WS, {
        ear1="Cessance Earring",ear2="Moonshade Earring",ring2="Regal Ring",back=gear.CapeWSD})
    
	-- 50% STR 50% VIT
	sets.precast.WS["Ascetic's Fury"]  = set_combine(sets.precast.WS, {
        ammo="Knobkierrie",
		head="Adhemar Bonnet +1",
		neck="Fotia gorget",
		body="Adhemar Jacket +1",
		hands="Bhikku Gloves +3",
		ring1="Niqmaddu Ring",
		ring2="Regal Ring",
		back=gear.CapeDA,
		waist="Fotia belt",
		legs="Mpaca's Hose",
		feet="Mpaca's Boots"})
    
	-- STR MOD
	sets.precast.WS["Victory Smite"]   = set_combine(sets.precast.WS, {ammo="Knobkierrie",
		head="Adhemar bonnet +1", neck="Fotia Gorget", ear1="Sherida Earring", ear2="Odr Earring",		
		body="Mpaca's Doublet", hands="Ryuo tekko +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back=gear.CapeDA, waist="Moonbow Belt +1", legs="Mpaca's hose", feet="Mpaca's Boots"})
    
	-- DEX MOD
	sets.precast.WS['Shijin Spiral']   = set_combine(sets.precast.WS, {	ammo="Knobkierrie",
		head="Mpaca's Cap",	neck="Fotia Gorget", ear1="Sherida Earring", ear2="Schere Earring",
		body="Mpaca's Doublet", hands="Bhikku Gloves +3", ring1="Gere Ring", ring2="Niqmaddu Ring",
		back=gear.CapeDA, waist="Moonbow Belt +1", legs="Mpaca's hose", feet="Mpaca's Boots"})
	
	-- 80% VIT
	sets.precast.WS['Final Heaven']   = set_combine(sets.precast.WS, {
		})
    

    sets.precast.WS['Tornado Kick']    = set_combine(sets.precast.WS, {
		head="Mpaca's Cap", neck="Fotia Gorget", ear1="Moonshade Earring",	ear2="Schere Earring",
        body="Mpaca's Doublet",	hands="Mpaca's Gloves", ring1="Niqmaddu Ring", ring2="Gere Ring",
        back=gear.CapeDA, waist="Moonbow Belt +1", legs="Mpaca's hose", feet="Anchorite's Gaiters +4"
		})
		
	sets.precast.WS['Dragon Kick']     = set_combine(sets.precast.WS['Tornado Kick'], {})
		
    sets.precast.WS['Spinning Attack'] = set_combine(sets.precast.WS, {})

    sets.precast.WS["Raging Fists"].Acc = set_combine(sets.precast.WS["Raging Fists"], sets.precast.WSAcc)
    sets.precast.WS["Howling Fist"].Acc = set_combine(sets.precast.WS["Howling Fist"], sets.precast.WSAcc)
    sets.precast.WS["Asuran Fists"].Acc = set_combine(sets.precast.WS["Asuran Fists"], sets.precast.WSAcc)
    sets.precast.WS["Ascetic's Fury"].Acc = set_combine(sets.precast.WS["Ascetic's Fury"], sets.precast.WSAcc)
    sets.precast.WS["Victory Smite"].Acc = set_combine(sets.precast.WS["Victory Smite"], sets.precast.WSAcc)
    sets.precast.WS["Shijin Spiral"].Acc = set_combine(sets.precast.WS["Shijin Spiral"], sets.precast.WSAcc)
    sets.precast.WS["Dragon Kick"].Acc = set_combine(sets.precast.WS["Dragon Kick"], sets.precast.WSAcc)
    sets.precast.WS["Tornado Kick"].Acc = set_combine(sets.precast.WS["Tornado Kick"], sets.precast.WSAcc)

    sets.precast.WS["Raging Fists"].Mod = set_combine(sets.precast.WS["Raging Fists"], sets.precast.WSMod)
    sets.precast.WS["Howling Fist"].Mod = set_combine(sets.precast.WS["Howling Fist"], sets.precast.WSMod)
    sets.precast.WS["Asuran Fists"].Mod = set_combine(sets.precast.WS["Asuran Fists"], sets.precast.WSMod)
    sets.precast.WS["Ascetic's Fury"].Mod = set_combine(sets.precast.WS["Ascetic's Fury"], sets.precast.WSMod)
    sets.precast.WS["Victory Smite"].Mod = set_combine(sets.precast.WS["Victory Smite"], sets.precast.WSMod)
    sets.precast.WS["Shijin Spiral"].Mod = set_combine(sets.precast.WS["Shijin Spiral"], sets.precast.WSMod)
    sets.precast.WS["Dragon Kick"].Mod = set_combine(sets.precast.WS["Dragon Kick"], sets.precast.WSMod)
    sets.precast.WS["Tornado Kick"].Mod = set_combine(sets.precast.WS["Tornado Kick"], sets.precast.WSMod)
	
	sets.precast.WS["Raging Fists"].SB = sets.precast.WS.SB
    sets.precast.WS["Howling Fist"].SB = sets.precast.WS.SB
    sets.precast.WS["Asuran Fists"].SB = sets.precast.WS.SB
    sets.precast.WS["Ascetic's Fury"].SB = sets.precast.WS.SB
    sets.precast.WS["Victory Smite"].SB = sets.precast.WS.SB
    sets.precast.WS["Shijin Spiral"].SB = sets.precast.WS.SB
    sets.precast.WS["Dragon Kick"].SB = sets.precast.WS.SB
    sets.precast.WS["Tornado Kick"].SB = sets.precast.WS.SB
	
	sets.precast.WS["Raging Fists"].Def = sets.precast.WS.Def
    sets.precast.WS["Howling Fist"].Def = sets.precast.WS.Def
    sets.precast.WS["Asuran Fists"].Def = sets.precast.WS.Def
    sets.precast.WS["Ascetic's Fury"].Def = sets.precast.WS.Def
    sets.precast.WS["Victory Smite"].Def = sets.precast.WS.Def
    sets.precast.WS["Shijin Spiral"].Def = sets.precast.WS.Def
    sets.precast.WS["Dragon Kick"].Def = sets.precast.WS.Def
    sets.precast.WS["Tornado Kick"].Def = sets.precast.WS.Def



    sets.precast.WS['Cataclysm'] = {ammo="Ghastly Tathlum +1",
		head="Pixie Hairpin +1",neck="Sibyl scarf",left_ear="Friomisi Earring",right_ear= "Moonshade Earring",
		body="Nyame mail",hands="Nyame gauntlets",left_ring="Archon Ring",ring2="Epaminondas's Ring",
		back=gear.CapeWSD,waist="Orpheus's sash",legs="Nyame Flanchard",feet="Nyame Sollerets",}
    
    sets.precast.WS["Shell Crusher"] = set_combine(sets.precast.WS, {ammo="Pemphredo Tathlum",
		head="Malignance Chapeau", neck="Null loop", ear1="Telos Earring", ear2="Dignitary's Earring",
		body="Malignance tabard", hands="Malignance Gloves", ring1="Niqmaddu Ring", ring2="Regal Ring",
		back="Null shawl", waist="Null belt", legs="Malignance Tights",	feet="Malignance Boots"})
	
    -- Midcast Sets
    sets.midcast.FastRecast = sets.precast.FC
	
	sets.midcast.Phalanx = {head=gear.PhalanxHeadTaeon, 
		body=gear.PhalanxBodyTaeon, hands=gear.PhalanxHandsTaeon, 
		legs=gear.PhalanxLegsTaeon, feet=gear.PhalanxFeetTaeon}
        
    -- Specific spells
    sets.midcast.Utsusemi = {
        head="Kendatsuba Jinpachi +1",ear2="Loquacious Earring",
        body="Emet Harness +1",hands="Malignance Gloves",ring2="Defending Ring",
        back="Moonlight Cape", waist="Moonbow Belt +1",legs="Malignance Tights",feet=gear.HercFeetFC}
		
	sets.midcast['Flash'] = set_combine(sets.midcast.FastRecast, sets.enmity)

    
    -- Sets to return to when not performing an action.
    
    -- Resting sets
    sets.resting = {neck="Bathy choker +1",
        body="Hesychast's Cyclas +3",ring1="Sheltered Ring",ring2="Chirich Ring +1"}
    

    -- Idle sets
    sets.idle = {ammo="Staunch Tathlum +1",
        head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Eabani Earring",ear2="Sanare Earring",
        body="Malignance Tabard",hands="Malignance Gloves",ring1="Sheltered Ring",ring2="Defending Ring",
        back="Moonlight Cape",waist="Engraved Belt",legs="Malignance Tights",feet="Hermes' Sandals"}
		
	sets.idle.MDB = {ammo="Staunch Tathlum +1",																--3
        head="Null masque",neck="Loricate Torque +1",ear1="Eabani Earring",ear2="Sanare Earring",			--10, 6
        body="Mpaca's doublet",hands="Mpaca's Gloves",ring1="Murky Ring",ring2="Defending Ring",			--10, 8, 10, 10
        back="Moonlight Cape",waist="Engraved Belt",legs="Mpaca's hose",feet="Mpaca's boots"}				--6, 0, 9, 6

    sets.idle.Town = sets.idle
    
    sets.idle.Weak = {ammo="Staunch Tathlum +1",
        head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Eabani Earring",ear2="Infused Earring",
        body="Ashera Harness",hands="Malignance Gloves",ring1="Sheltered Ring",ring2="Defending Ring",
        back="Moonlight Cape",waist="Moonbow Belt +1",legs="Malignance Tights",feet="Malignance Boots"}
    
    -- Defense sets
    sets.defense.PDT = {ammo="Staunch Tathlum +1",
        head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Etiolation Earring",ear2="Infused Earring",
        body="Malignance Tabard",hands="Malignance Gloves",ring1="Gelatinous Ring +1",ring2="Defending Ring",
        back="Moonlight Cape",waist="Moonbow Belt +1",legs="Malignance Tights",feet="Malignance Boots"}

    sets.defense.HP = {}

    sets.defense.MDT = {ammo="Staunch Tathlum +1",
        head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Etiolation Earring",ear2="Infused Earring",
        body="Kendatsuba Samue +1",hands="Malignance Gloves",ring1="Gelatinous Ring +1",ring2="Defending Ring",
        back="Moonlight Cape",waist="Moonbow Belt +1",legs="Malignance Tights",feet="Kendatsuba Sune-Ate +1"}

    sets.Kiting = {feet="Hermes' Sandals"}

    sets.ExtraRegen = {body="Hizamaru Haramaki +2"}

    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion
    
    -- Normal melee sets
    sets.engaged = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Mpaca's doublet", hands="Adhemar Wrist. +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
	}
		
    sets.engaged.Acc = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
	}

    -- Defensive melee hybrid sets
    sets.engaged.PDT = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
	}
		
    sets.engaged.Acc.PDT = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
	}
		
	sets.engaged.MEVA = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
	}
		
    sets.engaged.Acc.MEVA = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
	}
		
    sets.engaged.Counter = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
	}
	
	sets.engaged.Acc.Counter = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Niqmaddu Ring", ring2="Gere Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
	}
		
	sets.engaged.Hybrid = {ammo="Coiste bodhar",																--3
		head="Mpaca's cap", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",   			--0, 0, 0, 0
		body="Mpaca's Doublet",	hands="Malignance Gloves", ring1="Niqmaddu Ring", ring2="Gere Ring",			--10, 5, 0, 0
		back=gear.CapeSTP, waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"		--10, 6, 14, 0
	}	-- 48% PDT
	
	sets.engaged.Defense = {ammo="Staunch Tathlum +1",															--3
		head="Malignance Chapeau", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring", 		--6, 0, 0, 0
		body="Malignance Tabard", hands="Malignance Gloves", ring1="Niqmaddu Ring", ring2="Gere Ring",			--9, 5, 0, 0
		back=gear.CapeSTP, waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Malignance boots"				--10, 6, 14, 4
	}	-- 57% PDT
	
	sets.engaged.SB = {ammo="Staunch Tathlum +1",																	--3
		head="Bhikku crown +3", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Dignitary's Earring", 			--11, 0, 0, 0		--14, 0, |5, 5
		body="Kendatsuba samue +1",	hands="Malignance Gloves", ring1="Niqmaddu Ring", ring2="Gere Ring",			--0, 5, 0, 0		--12, 0, |5, 0
		back=gear.CapeSTP, waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"			--10, 6, 14, 0		--0, |15, 0, 0
	}	-- 38 SB + 17 SB + 25 SB2 = 80        49% PDT
	

    -- Hundred Fists/Impetus melee set mods
	sets.engaged.Impetus = set_combine(sets.engaged, {body="Bhikku Cyclas +3"})
	sets.engaged.Hybrid.Impetus = set_combine(sets.engaged.Hybrid, {head="Mpaca's cap", body="Bhikku Cyclas +3"})
	sets.engaged.Defense.Impetus = set_combine(sets.engaged.Defense, {body="Bhikku Cyclas +3"})
	sets.engaged.SB.Impetus = set_combine(sets.engaged.SB, {body="Bhikku Cyclas +3"})
	--sets.engaged.SomeAcc.Impetus = set_combine(sets.engaged.SomeAcc, {body="Bhikku Cyclas +3"})
	sets.engaged.Acc.Impetus = set_combine(sets.engaged.Acc, {body="Bhikku Cyclas +3"})
	--sets.engaged.Kick.Impetus = set_combine(sets.engaged.Kick, {body="Bhikku Cyclas +3"})
    sets.engaged.HF = set_combine(sets.engaged)
    sets.engaged.HF.Impetus = set_combine(sets.engaged, {body="Bhikku Cyclas +3"})
    sets.engaged.Acc.HF = set_combine(sets.engaged.Acc)
    sets.engaged.Acc.HF.Impetus = set_combine(sets.engaged.Acc, {body="Bhikku Cyclas +3"})
    sets.engaged.Counter.HF = set_combine(sets.engaged.Counter)
    sets.engaged.Counter.HF.Impetus = set_combine(sets.engaged.Counter, {body="Bhikku Cyclas +3"})
    sets.engaged.Acc.Counter.HF = set_combine(sets.engaged.Acc.Counter)
    sets.engaged.Acc.Counter.HF.Impetus = set_combine(sets.engaged.Acc.Counter, {body="Bhikku Cyclas +3"})

	sets.precast.WS["Victory Smite"].Impetus = set_combine(sets.precast.WS["Victory Smite"], {body="Bhikku Cyclas +3"})
	sets.precast.WS["Victory Smite"].Acc.Impetus = set_combine(sets.precast.WS["Victory Smite"].Acc, {body="Bhikku Cyclas +3"})

    -- Footwork combat form
    sets.engaged.Footwork = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Gere Ring", ring2="Niqmaddu Ring",
		back="Null shawl", waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
		}
		
    sets.engaged.Footwork.Acc = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1", neck="Mnk. Nodowa +2", ear1="Sherida Earring", ear2="Schere Earring",
		body="Tatenashi Haramaki +1", hands="Adhemar Wrist. +1", ring1="Gere Ring", ring2="Niqmaddu Ring",
		back=gear.CapeSTP, waist="Moonbow Belt +1", legs="Bhikku Hose +3", feet="Anchorite's Gaiters +4"
		}
		
	sets.engaged.Footwork.Hybrid = set_combine(sets.engaged.Hybrid, {feet="Anchorite's Gaiters +4"})
	sets.engaged.Footwork.Defense = set_combine(sets.engaged.Defense, {feet="Anchorite's Gaiters +4"})
	sets.engaged.Footwork.SB = set_combine(sets.engaged.SB, {feet="Anchorite's Gaiters +4"})
    
	-- Quick sets for post-precast adjustments, listed here so that the gear can be Validated.
    sets.impetus_body = {body="Bhikku Cyclas +3"}
	sets.boost = {waist="Ask Sash"}
	sets.hoxne = {ammo="Hoxne Ampulla"}
	sets.footwork_kick_feet = {feet="Anchorite's Gaiters +4"}
	sets.death = {body="Samnuha coat", ring1="Shadow Ring", ring2="Eihwaz Ring"} 
end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for standard casting events.
-------------------------------------------------------------------------------------------------------------------

-- Set eventArgs.handled to true if we don't want any automatic gear equipping to be done.
-- Set eventArgs.useMidcastGear to true if we want midcast gear equipped on precast.
function job_precast(spell, action, spellMap, eventArgs)
    -- Don't gearswap for weaponskills when Defense is on.
    if spell.type == 'WeaponSkill' and state.DefenseMode.current ~= 'None' then
        eventArgs.handled = true
    end
end

-- Run after the general precast() is done.
function job_post_precast(spell, action, spellMap, eventArgs)
    if spell.type == 'WeaponSkill' and state.DefenseMode.current ~= 'None' then
        if state.Buff.Impetus then --and (spell.english == "Ascetic's Fury" or spell.english == "Victory Smite") then
            -- Need 6 hits at capped dDex, or 9 hits if dDex is uncapped, for Tantra to tie or win.
            --if (state.OffenseMode.current == 'Fodder' and info.impetus_hit_count > 5) or (info.impetus_hit_count > 8) then
                equip(sets.impetus_body)
            --end
        elseif state.Buff.Footwork then --and (spell.english == "Dragon's Kick" or spell.english == "Tornado Kick") then
            equip(sets.footwork_kick_feet)
        end
        
        -- Replace Moonshade Earring if we're at cap TP
        if player.tp == 3000 then
            equip(sets.precast.MaxTP)
        end
		
		if state.Hoxne == 'On' then
			equip(gear.CapeWSD)
		end
    end
	custom_aftermath_timers_precast(spell)
end

function job_post_midcast(spell, action, spellMap, eventArgs)
    custom_aftermath_timers_aftercast(spell)
end

function job_aftercast(spell, action, spellMap, eventArgs)
    if spell.type == 'WeaponSkill' and not spell.interrupted and state.FootworkWS and state.Buff.Footwork then
    end
end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for non-casting events.
-------------------------------------------------------------------------------------------------------------------

-- Called when a player gains or loses a buff.
-- buff == buff gained or lost
-- gain == true if the buff was gained, false if it was lost.
function job_buff_change(buff, gain)
    -- Set Footwork as combat form any time it's active and Hundred Fists is not.
    if buff == 'Footwork' and gain and not buffactive['hundred fists'] then
        state.CombatForm:set('Footwork')
    elseif buff == "Hundred Fists" and not gain and buffactive.footwork then
        state.CombatForm:set('Footwork')
    else
        state.CombatForm:reset()
    end
    
    -- Hundred Fists and Impetus modify the custom melee groups
    if buff == "Hundred Fists" or buff == "Impetus" then
        classes.CustomMeleeGroups:clear()
        
        if (buff == "Hundred Fists" and gain) or buffactive['hundred fists'] then
            classes.CustomMeleeGroups:append('HF')
        end
        
        if (buff == "Impetus" and gain) or buffactive.impetus then
            classes.CustomMeleeGroups:append('Impetus')
        end
    end

    -- Update gear if any of the above changed
    if buff == "Hundred Fists" or buff == "Impetus" or buff == "Footwork" then
        handle_equipping_gear(player.status)
    end
end


-------------------------------------------------------------------------------------------------------------------
-- User code that supplements standard library decisions.
-------------------------------------------------------------------------------------------------------------------

function customize_idle_set(idleSet)
    if player.hpp < 75 then
        idleSet = set_combine(idleSet, sets.ExtraRegen)
    end
    
    return idleSet
end

-- Called by the 'update' self-command.
function job_update(cmdParams, eventArgs)
    update_combat_form()
    update_melee_groups()
	if state.Hoxne.value == 'On' then
		equip(sets.hoxne)
		disable('range', 'ammo')
	else
		enable('range', 'ammo')
	end
	if state.ResistDeath.value == 'On' then
		equip(sets.death)
		disable('body', 'ring1', 'ring2')
	else
		enable('body', 'ring1', 'ring2')
	end
end


-------------------------------------------------------------------------------------------------------------------
-- Utility functions specific to this job.
-------------------------------------------------------------------------------------------------------------------

function update_combat_form()
    if buffactive.footwork and not buffactive['hundred fists'] then
        state.CombatForm:set('Footwork')
    else
        state.CombatForm:reset()
    end
end

function update_melee_groups()
    classes.CustomMeleeGroups:clear()
    
    if buffactive['hundred fists'] then
        classes.CustomMeleeGroups:append('HF')
    end
    
    if buffactive.impetus then
        classes.CustomMeleeGroups:append('Impetus')
    end
end


-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    -- Default macro set/book
    if player.sub_job == 'DNC' then
        set_macro_page(2, 9)
    elseif player.sub_job == 'NIN' then
        set_macro_page(2, 9)
    elseif player.sub_job == 'THF' then
        set_macro_page(2, 9)
    elseif player.sub_job == 'RUN' then
        set_macro_page(2, 9)
    else
        set_macro_page(2, 9)
    end
	send_command('wait 10; input /lockstyleset 25')
end


-------------------------------------------------------------------------------------------------------------------
-- Custom event hooks.
-------------------------------------------------------------------------------------------------------------------

-- Keep track of the current hit count while Impetus is up.
function on_action_for_impetus(action)
    if state.Buff.Impetus then
        -- count melee hits by player
        if action.actor_id == player.id then
            if action.category == 1 then
                for _,target in pairs(action.targets) do
                    for _,action in pairs(target.actions) do
                        -- Reactions (bitset):
                        -- 1 = evade
                        -- 2 = parry
                        -- 4 = block/guard
                        -- 8 = hit
                        -- 16 = JA/weaponskill?
                        -- If action.reaction has bits 1 or 2 set, it missed or was parried. Reset count.
                        if (action.reaction % 4) > 0 then
                            info.impetus_hit_count = 0
                        else
                            info.impetus_hit_count = info.impetus_hit_count + 1
                        end
                    end
                end
            elseif action.category == 3 then
                -- Missed weaponskill hits will reset the counter.  Can we tell?
                -- Reaction always seems to be 24 (what does this value mean? 8=hit, 16=?)
                -- Can't tell if any hits were missed, so have to assume all hit.
                -- Increment by the minimum number of weaponskill hits: 2.
                for _,target in pairs(action.targets) do
                    for _,action in pairs(target.actions) do
                        -- This will only be if the entire weaponskill missed or was parried.
                        if (action.reaction % 4) > 0 then
                            info.impetus_hit_count = 0
                        else
                            info.impetus_hit_count = info.impetus_hit_count + 2
                        end
                    end
                end
            end
        elseif action.actor_id ~= player.id and action.category == 1 then
            -- If mob hits the player, check for counters.
            for _,target in pairs(action.targets) do
                if target.id == player.id then
                    for _,action in pairs(target.actions) do
                        -- Spike effect animation:
                        -- 63 = counter
                        -- ?? = missed counter
                        if action.has_spike_effect then
                            -- spike_effect_message of 592 == missed counter
                            if action.spike_effect_message == 592 then
                                info.impetus_hit_count = 0
                            elseif action.spike_effect_animation == 63 then
                                info.impetus_hit_count = info.impetus_hit_count + 1
                            end
                        end
                    end
                end
            end
        end
        
        --add_to_chat(123,'Current Impetus hit count = ' .. tostring(info.impetus_hit_count))
    else
        info.impetus_hit_count = 0
    end
    
end

