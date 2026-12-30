-- NOTE: I do not play run, so this will not be maintained for 'active' use. 
-- It is added to the repository to allow people to have a baseline to build from,
-- and make sure it is up-to-date with the library API.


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


-- Setup vars that are user-independent.
function job_setup()
    -- Table of entries
    rune_timers = T{}
    -- entry = rune, index, expires
    
    if player.main_job_level >= 65 then
        max_runes = 3
    elseif player.main_job_level >= 35 then
        max_runes = 2
    elseif player.main_job_level >= 5 then
        max_runes = 1
    else
        max_runes = 0
    end
end

-------------------------------------------------------------------------------------------------------------------
-- User setup functions for this job.  Recommend that these be overridden in a sidecar file.
-------------------------------------------------------------------------------------------------------------------

function user_setup()
    state.OffenseMode:options('TankMagic', 'TankParry', 'Normal', 'Hybrid')
    state.WeaponskillMode:options('Normal', 'Acc')
    state.PhysicalDefenseMode:options('PDT')
    state.IdleMode:options('Tank', 'Normal','Regen', 'Refresh')
	
	gear.CapeIdle = {}
	gear.CapeTank = {name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Parrying rate+5%'}}
	gear.CapeDD = {}
	gear.CapeStrDA = {}
	gear.CapeDexWSD = {}
	gear.CapeFC = {name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Fast Cast"+10','Spell interruption rate down-10%'}}
	
	send_command('bind !p input /item Panacea <me>')  --Alt + P

	select_default_macro_book()
end

function user_unload()
	send_command('unbind !p')
end

function init_gear_sets()
	
	include('Sef-Gear.lua')

    sets.enmity = {ammo="Sapience orb", 																	--2					2
		head="Halitus helm", neck="Moonlight necklace", Ear1="Cryptic Earring", Ear2="Trux earring", 		--8, 15, 4, 5		32
		body="Emet harness +1", hands="Kurys Gloves", ring1="Supershear ring", ring2="Eihwaz ring",			--10, 9, 5, 5		29
		back=gear.CapeTank, waist="Goading Belt", legs="Erilaz leg guards +3", feet="Erilaz greaves +3"}	--10, 3, 13, 8		34
		-- +97 enmity, +120 with Epeo, +7 with Alber strap
		
	--------------------------------------
	-- Precast sets
	--------------------------------------

	-- Precast sets to enhance JAs
    sets.precast.JA['Vallation'] = set_combine(sets.enmity, {body="Runeist coat +3", legs="Futhark trousers +3"})
    sets.precast.JA['Valiance'] = sets.precast.JA['Vallation']
    sets.precast.JA['Pflug'] = set_combine(sets.enmity, {feet="Runeist bottes +3"})
    sets.precast.JA['Battuta'] = set_combine(sets.enmity, {head="Futhark Bandeau +3"})
    sets.precast.JA['Liement'] = set_combine(sets.enmity, {body="Futhark Coat +3"})
    sets.precast.JA['Lunge'] = {head="Nyame helm", neck="Sibyl scarf", ear1="Crematio Earring", ear2="Friomisi Earring",
            body="Agwu's robe", hands="Agwu's gages",ring1="Defending Ring", ring2="Metamorph Ring +1",
            back="Evasionist's Cape", waist="Orpheus's sash", legs="Agwu's slops", feet="Nyame sollerets"}
    sets.precast.JA['Swipe'] = sets.precast.JA['Lunge']
    sets.precast.JA['Gambit'] = set_combine(sets.enmity, {hands="Runeist Mitons +3"})
    sets.precast.JA['Rayke'] = set_combine(sets.enmity, {feet="Futhark Boots +3"})
    sets.precast.JA['Elemental Sforzo'] = set_combine(sets.enmity, {body="Futhark Coat +3"})
    sets.precast.JA['Swordplay'] = set_combine(sets.enmity, {hands="Futhark Mitons +3"})
    sets.precast.JA['Embolden'] = set_combine(sets.enmity, {})
    sets.precast.JA['Vivacious Pulse'] = set_combine(sets.enmity, {head="Erilaz Galea +3",neck="Hoxne torque",
																   ring1="Stikini ring +1",ring2="Stikini ring +1",legs="Runeist trousers +3"})
    sets.precast.JA['One For All'] = set_combine(sets.enmity, {})
    sets.precast.JA['Provoke'] = sets.enmity


	-- Fast cast sets for spells
    sets.precast.FC = {ammo="Sapience orb",																		--2
            head="Carmine mask +1", neck="Voltsurge Torque", ear1="Tuisto Earring", ear2="Odnowa earring +1",	--14, 4, 0, 0
            body="Erilaz Surcoat +3", hands="Leyline gloves", ring1="Prolix Ring", ring2="Kishar ring",			--13, 8, 2, 4
            back=gear.CapeFC,waist="Flume belt",legs="Agwu's slops", feet="Carmine greaves +1"}					--10, 0, 7, 8
			-- 72% FC  witful 3
    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {waist="Siegel Sash", legs="Futhark trousers +3"})
    sets.precast.FC['Utsusemi: Ichi'] = set_combine(sets.precast.FC, {neck='Magoraga beads', body="Passion jacket"})
    sets.precast.FC['Utsusemi: Ni'] = set_combine(sets.precast.FC['Utsusemi: Ichi'], {})


	-- Weaponskill sets
	
	sets.precast.WS = {ammo="Knobkierrie",
        head="Nyame Helm",neck="Republican platinum medal", left_ear="Sherida Earring",right_ear="Moonshade Earring",
		body="Nyame Mail",hands="Nyame gauntlets",left_ring="Regal Ring",right_ring="Epaminondas's Ring",
		back="Null shawl",waist="Sailfi belt +1", legs="Nyame Flanchard", feet="Nyame sollerets"}
	
	sets.precast.WS.Multi = {ammo="Seething bomblet +1",
        head="Nyame Helm",neck="Fotia gorget", left_ear="Sherida Earring",right_ear="Moonshade Earring",
		body="Nyame Mail",hands="Nyame gauntlets",left_ring="Regal Ring",right_ring="Niqmaddu Ring",
		back="Null shawl",waist="Fotia belt", legs="Nyame Flanchard", feet="Nyame sollerets"}
	
	
    sets.precast.WS['Resolution'] = set_combine(sets.precast.WS.Multi, {hands="Erilaz gauntlets +3", ring1="Sroda ring"})
    sets.precast.WS['Resolution'].Acc = set_combine(sets.precast.WS['Resolution'].Normal)
	sets.precast.WS['Upheaval'] = set_combine(sets.precast.WS.Multi, {ring1="Sroda ring"})
    sets.precast.WS['Dimidiation'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Dimidiation'].Acc = set_combine(sets.precast.WS['Dimidiation'].Normal)
    sets.precast.WS['Herculean Slash'] = set_combine(sets.precast['Lunge'], {})
    sets.precast.WS['Herculean Slash'].Acc = set_combine(sets.precast.WS['Herculean Slash'].Normal, {})


	--------------------------------------
	-- Midcast sets
	--------------------------------------
	
	sets.midcast.SIRD = {ammo="Staunch tathlum +1",																--11
		head="Erilaz galea +3",neck="Moonlight necklace",ear1="Halasz earring",ear2="Odnowa earring +1",		--20, 15, 5
		body="Nyame mail",hands="Rawhide gloves",ring1="Evanescence ring",ring2="Murky ring", 					--0, 15, 5, 3
		back=gear.CapeFC,waist="Engraved belt",legs="Carmine cuisses +1",feet="Erilaz greaves +3"				--10, 0, 20
	}
	-- 104/102  agwu feet 10, audumbla
	--
    sets.midcast.FastRecast = set_combine(sets.precast.FC, {ammo="Staunch tathlum +1",ring1="Defending Ring",ring2="Murky ring",feet="Erilaz greaves +3"})
    sets.midcast['Enhancing Magic'] = {
			head="Erilaz galea +3",neck="Hoxne Torque", left_ear="Mimir Earring",right_ear="Andoaa Earring",
			body="Nyame mail",hands="Runeist Mitons +3", left_ring="Defending Ring",right_ring="Murky Ring",
			back=gear.CapeTank,waist="Olympus Sash", legs="Futhark trousers +3",feet="Erilaz greaves +3"}
	
	sets.midcast.EnhancingDuration =  set_combine(sets.midcast['Enhancing Magic'],{})
	
    sets.midcast['Phalanx'] = set_combine(sets.midcast['Enhancing Magic'], 
		{
			ammo="Staunch tathlum +1",
			head="Futhark Bandeau +3",
			neck="Hoxne torque",	--30
			ear1="Mimir earring",	--10
			ear2="Andoaa earring",	--5
			body=gear.PhalanxBodyTaeon,
			hands=gear.PhalanxHandsTaeon,
			left_ring="Defending Ring",
			right_ring="Murky Ring",
			back=gear.CapeTank,
			waist="Engraved belt",
			legs=gear.PhalanxLegsTaeon,
			feet=gear.PhalanxFeetTaeon
		}
	)
	--388 base, 36 master, 16 merits 440, 60 from gear to cap
	--417 + 45 gear, 462
	
	sets.midcast['Temper'] = {head="Erilaz galea +3",neck="Hoxne Torque", left_ear="Mimir Earring",right_ear="Andoaa Earring",
			body="Nyame mail",hands="Runeist Mitons +3", left_ring="Stikini Ring +1",right_ring="Stikini Ring +1",
			back=gear.CapeTank,waist="Olympus Sash", legs="Carmine cuisses +1",feet="Erilaz greaves +3"}
		
    sets.midcast['Regen'] = set_combine(sets.midcast['Enhancing Magic'], {head="Runeist bandeau +3",body="Futhark coat +3",waist="Sroda belt"})
	sets.midcast['Refresh'] = set_combine(sets.midcast['Enhancing Magic'], {waist="Gishdubar sash"})
    sets.midcast['Stoneskin'] = {neck="Stone gorget",waist="Siegel Sash"}
	sets.midcast['Aquaveil'] = sets.midcast.SIRD
    sets.midcast.Cure = {neck="Sacro gorget", ear1="Mendicant's earring", waist="Sroda belt"}

	--------------------------------------
	-- Idle/resting/defense/etc sets
	--------------------------------------

    sets.idle = {ammo="Staunch Tathlum +1",
		head="Nyame Helm",neck="Loricate Torque +1", left_ear="Cryptic Earring",right_ear="Eabani Earring",
		body="Runeist coat +3",hands="Nyame gauntlets",left_ring="Sheltered Ring",right_ring="Moonlight Ring",
		back="Moonlight Cape",waist="Engraved Belt", legs="Carmine cuisses +1", feet="Erilaz greaves +3"}			
			
			
    sets.idle.Refresh = set_combine(sets.idle, {ammo="Homiliary",
		ring1="Defending ring"})
	
	
           
	sets.defense.PDT = sets.idle

	sets.defense.MDT = sets.idle

	sets.Kiting = {legs="Carmine cuisses +1", feet="Hippomenes socks +1"}


	--------------------------------------
	-- Engaged sets
	--------------------------------------

    sets.engaged = {ammo="Coiste bodhar",
		head="Adhemar Bonnet +1",neck="Null loop",left_ear="Sherida Earring", right_ear="Telos Earring",
		body="Ashera Harness", hands="Adhemar Wrist. +1",left_ring="Epona's Ring", right_ring="Niqmaddu Ring",
		back="Null shawl",	legs="Samnuha Tights",waist="Sailfi Belt +1",
		feet={ name="Herculean Boots", augments={'Accuracy+26','"Triple Atk."+4','DEX+9','Attack+1',}} 
    }
	--ainia collar
    
	sets.engaged.TankMagic = {ammo="Yamarang",																			--0
		head="Nyame Helm",neck="Warder's charm +1", left_ear="Eabani Earring",right_ear="Erilaz Earring +1",			--7, 0, 0, 0
		body="Nyame mail",hands="Turms Mittens +1",left_ring="Shadow Ring",right_ring="Murky Ring",						--9, 0, 0, 10
		back=gear.CapeTank,waist="Null Belt", legs="Erilaz leg guards +3", feet="Erilaz greaves +3"}					--0, 0, 13, 11
		-- 50 DT  Sworn hat
		
	sets.engaged.TankParry = {ammo="Staunch Tathlum +1",																--3
		head="Nyame Helm",neck="Loricate Torque +1", left_ear="Odnowa Earring +1",right_ear="Eabani Earring",			--7, 6, 3, 0
		body="Runeist coat +3",hands="Turms Mittens +1",left_ring="Murky Ring",right_ring="Moonlight Ring",				--0, 0, 10, 5
		back=gear.CapeTank,waist="Engraved Belt", legs="Erilaz leg guards +3", feet="Turms Leggings +1"}				--0, 0, 13, 0
		-- 47 DT  Sworn hat/body
		
	sets.engaged.Hybrid = {ammo="Seeth. Bomblet +1",
		head="Adhemar Bonnet +1",neck="Loricate torque +1",left_ear="Sherida Earring", right_ear="Brutal Earring",
		body="Adhemar Jacket +1", hands="Adhemar Wrist. +1",left_ring="Murky Ring", right_ring="Hetairoi Ring",
		back="Moonlight cape",	legs="Samnuha Tights",waist="Sailfi Belt +1",
		feet={ name="Herculean Boots", augments={'Accuracy+26','"Triple Atk."+4','DEX+9','Attack+1',}} 
    }
			
    sets.engaged.DW = {ammo="Seeth. Bomblet +1",
		head="Adhemar Bonnet +1",neck="Ainia Collar",left_ear="Sherida Earring", right_ear="Suppanomimi",
		body="Adhemar Jacket +1", hands="Adhemar Wrist. +1",left_ring="Epona's Ring", right_ring="Hetairoi Ring",
		back="Null shawl",	legs="Samnuha Tights",waist="Sailfi Belt +1",
		feet={ name="Herculean Boots", augments={'Accuracy+26','"Triple Atk."+4','DEX+9','Attack+1',}} 
    }
			
    --sets.engaged.Acc = set_combine(sets.engaged, {neck="Subtlety Spec.",waist="Olseni Belt"})
    sets.engaged.PDT = sets.engaged.TankMagic
			
    sets.engaged.MDT = sets.engaged.TankMagic
			
    sets.engaged.repulse = {back="Repulse Mantle"}

end

------------------------------------------------------------------
-- Action events
------------------------------------------------------------------

-- Run after the default midcast() is done.
-- eventArgs is the same one used in job_midcast, in case information needs to be persisted.
function job_post_midcast(spell, action, spellMap, eventArgs)
    if spell.english == 'Lunge' or spell.english == 'Swipe' then
        local obi = get_obi(get_rune_obi_element())
        if obi then
            equip({waist=obi})
        end
    end
end


function job_aftercast(spell)
    if not spell.interrupted then
        if spell.type == 'Rune' then
            update_timers(spell)
        elseif spell.name == "Lunge" or spell.name == "Gambit" or spell.name == 'Rayke' then
            reset_timers()
        elseif spell.name == "Swipe" then
            send_command(trim(1))
        end
    end
end


-------------------------------------------------------------------------------------------------------------------
-- Customization hooks for idle and melee sets, after they've been automatically constructed.
-------------------------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------------------------
-- General hooks for other events.
-------------------------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------------------------
-- User code that supplements self-commands.
-------------------------------------------------------------------------------------------------------------------

-------------------------------------------------------------------------------------------------------------------
-- Utility functions specific to this job.
-------------------------------------------------------------------------------------------------------------------

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WAR' then
		set_macro_page(1, 11)
	elseif player.sub_job == 'NIN' then
		set_macro_page(1, 11)
	elseif player.sub_job == 'SAM' then
		set_macro_page(1, 11)
	else
		set_macro_page(1, 11)
	end
	send_command('wait 10; input /lockstyleset 003')

end

function get_rune_obi_element()
    weather_rune = buffactive[elements.rune_of[world.weather_element] or '']
    day_rune = buffactive[elements.rune_of[world.day_element] or '']
    
    local found_rune_element
    
    if weather_rune and day_rune then
        if weather_rune > day_rune then
            found_rune_element = world.weather_element
        else
            found_rune_element = world.day_element
        end
    elseif weather_rune then
        found_rune_element = world.weather_element
    elseif day_rune then
        found_rune_element = world.day_element
    end
    
    return found_rune_element
end

function get_obi(element)
    if element and elements.obi_of[element] then
        return (player.inventory[elements.obi_of[element]] or player.wardrobe[elements.obi_of[element]]) and elements.obi_of[element]
    end
end


------------------------------------------------------------------
-- Timer manipulation
------------------------------------------------------------------

-- Add a new run to the custom timers, and update index values for existing timers.
function update_timers(spell)
    local expires_time = os.time() + 300
    local entry_index = rune_count(spell.name) + 1

    local entry = {rune=spell.name, index=entry_index, expires=expires_time}

    rune_timers:append(entry)
    local cmd_queue = create_timer(entry).. ';wait 0.05;'
    
    cmd_queue = cmd_queue .. trim()

    add_to_chat(123,'cmd_queue='..cmd_queue)

    send_command(cmd_queue)
end

-- Get the command string to create a custom timer for the provided entry.
function create_timer(entry)
    local timer_name = '"Rune: ' .. entry.rune .. '-' .. tostring(entry.index) .. '"'
    local duration = entry.expires - os.time()
    return 'timers c ' .. timer_name .. ' ' .. tostring(duration) .. ' down'
end

-- Get the command string to delete a custom timer for the provided entry.
function delete_timer(entry)
    local timer_name = '"Rune: ' .. entry.rune .. '-' .. tostring(entry.index) .. '"'
    return 'timers d ' .. timer_name .. ''
end

-- Reset all timers
function reset_timers()
    local cmd_queue = ''
    for index,entry in pairs(rune_timers) do
        cmd_queue = cmd_queue .. delete_timer(entry) .. ';wait 0.05;'
    end
    rune_timers:clear()
    send_command(cmd_queue)
end

-- Get a count of the number of runes of a given type
function rune_count(rune)
    local count = 0
    local current_time = os.time()
    for _,entry in pairs(rune_timers) do
        if entry.rune == rune and entry.expires > current_time then
            count = count + 1
        end
    end
    return count
end

-- Remove the oldest rune(s) from the table, until we're below the max_runes limit.
-- If given a value n, remove n runes from the table.
function trim(n)
    local cmd_queue = ''

    local to_remove = n or (rune_timers:length() - max_runes)

    while to_remove > 0 and rune_timers:length() > 0 do
        local oldest
        for index,entry in pairs(rune_timers) do
            if oldest == nil or entry.expires < rune_timers[oldest].expires then
                oldest = index
            end
        end
        
        cmd_queue = cmd_queue .. prune(rune_timers[oldest].rune)
        to_remove = to_remove - 1
    end
    
    return cmd_queue
end

-- Drop the index of all runes of a given type.
-- If the index drops to 0, it is removed from the table.
function prune(rune)
    local cmd_queue = ''
    
    for index,entry in pairs(rune_timers) do
        if entry.rune == rune then
            cmd_queue = cmd_queue .. delete_timer(entry) .. ';wait 0.05;'
            entry.index = entry.index - 1
        end
    end

    for index,entry in pairs(rune_timers) do
        if entry.rune == rune then
            if entry.index == 0 then
                rune_timers[index] = nil
            else
                cmd_queue = cmd_queue .. create_timer(entry) .. ';wait 0.05;'
            end
        end
    end
    
    return cmd_queue
end


------------------------------------------------------------------
-- Reset events
------------------------------------------------------------------

windower.raw_register_event('zone change',reset_timers)
windower.raw_register_event('logout',reset_timers)
windower.raw_register_event('status change',function(new, old)
    if gearswap.res.statuses[new].english == 'Dead' then
        reset_timers()
    end
end)
