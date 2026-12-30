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
    state.Buff['Afflatus Solace'] = buffactive['Afflatus Solace'] or false
    state.Buff['Afflatus Misery'] = buffactive['Afflatus Misery'] or false
end

-------------------------------------------------------------------------------------------------------------------
-- User setup functions for this job.  Recommend that these be overridden in a sidecar file.
-------------------------------------------------------------------------------------------------------------------

-- Setup vars that are user-dependent.  Can override this function in a sidecar file.
function user_setup()
    state.OffenseMode:options('None', 'Normal')
    state.CastingMode:options('Normal', 'Resistant')
    state.IdleMode:options('Normal', 'PDT', 'Refresh')
	state.CursnaMode = M{'AoE', 'ST'}
	
	info.banish = S{"Banish", "Banish II", "Banish III", "Banish IV", "Banishga", "Banishga II"}

	send_command('bind !p input /item Panacea <me>')  --Alt + P
	
    select_default_macro_book()
end

function user_unload()
	send_command('unbind !p')
end

-- Define sets and vars used by this job file.
function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------
	include('Sef-Gear.lua')
	
    -- Precast Sets

    -- Fast cast sets for spells
    sets.precast.FC = {ammo="Sapience orb",																		-- 2
        head="Ebers Cap +3",neck="Voltsurge torque",ear1="Etiolation Earring",ear2="Malignance Earring",		-- 10, 4, 1, 4
        body="Pinga tunic +1",hands="Volte gloves",ring1="Defending Ring",ring2="Kishar Ring",					-- 15, 6, 0, 4
        back="Fi follet cape +1",waist="Embla sash",legs="Pinga pants +1",feet="Regal pumps +1"}				-- 10, 5, 13, 5~7
		-- 79~81 FC   Pinga legs/Ebers +3 swap to DRing
        
    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {waist="Siegel Sash"})

    sets.precast.FC.Stoneskin = set_combine(sets.precast.FC['Enhancing Magic'], {})

    sets.precast.FC['Healing Magic'] = set_combine(sets.precast.FC, {legs="Ebers Pantaloons +3"})

    sets.precast.FC.StatusRemoval = sets.precast.FC['Healing Magic']
	
	sets.precast.FC['Dispelga'] = set_combine(sets.precast.FC, {main="Daybreak"})

    sets.precast.FC.Cure = set_combine(sets.precast.FC['Healing Magic'], {ammo="Impatiens"})
    sets.precast.FC.Curaga = sets.precast.FC.Cure
    sets.precast.FC.CureSolace = sets.precast.FC.Cure
    -- CureMelee spell map should default back to Healing Magic.
    
    -- Precast sets to enhance JAs
    sets.precast.JA.Benediction = {body="Piety bliaut +3"}
	sets.precast.JA['Devotion'] = {head="Piety Cap +3"}
	

    -- Waltz set (chr and vit)
    sets.precast.Waltz = {
        ear1="Roundel Earring",}
    
    
    -- Weaponskill sets

    -- Default set for any weaponskill that isn't any more specifically defined
    gear.default.weaponskill_neck = "Fotia gorget"
    gear.default.weaponskill_waist = "Fotia belt"
	
    sets.precast.WS = {
        head="Nyame helm",neck="Fotia gorget",ear1="Ebers Earring +2",ear2="Moonshade Earring",
        body="Nyame mail",hands="Nyame Gauntlets",ring1="Epaminondas's Ring",ring2="Metamorph Ring +1",
        back="Aurist's cape +1",waist="Fotia belt",legs="Nyame flanchard",feet="Nyame sollerets"}
    
    sets.precast.WS['Flash Nova'] = {
        head="Nyame helm",neck="Fotia gorget",ear1="Malignance Earring",ear2="Friomisi Earring",
        body="Nyame mail",hands="Nyame Gauntlets",ring1="Epaminondas's Ring",ring2="Metamorph Ring +1",
        back="Aurist's cape +1",waist="Fotia belt",legs="Nyame flanchard",feet="Nyame sollerets"}
		
	sets.precast.WS['Cataclysm'] = {
        head="Nyame helm",neck="Fotia gorget",ear1="Malignance Earring",ear2="Friomisi Earring",
        body="Nyame mail",hands="Nyame Gauntlets",ring1="Epaminondas's Ring",ring2="Metamorph Ring +1",
        back="Aurist's cape +1",waist="Fotia belt",legs="Nyame flanchard",feet="Nyame sollerets"}
    

    -- Midcast Sets
    
    sets.midcast.FastRecast = {ammo="Sapience orb",																-- 2
        head="Ebers Cap +3",neck="Voltsurge torque",ear1="Etiolation Earring",ear2="Malignance Earring",		-- 10, 4, 1, 4
        body="Pinga tunic +1",hands="Volte gloves",ring1="Defending Ring",ring2="Kishar Ring",					-- 15, 6, 0, 4
        back="Alaunus's Cape",waist="Embla sash",legs="Pinga pants +1",feet="Regal pumps +1"}					-- 10, 5, 13, 5~7
		-- 79~81 FC   Pinga legs/Ebers +3 swap to DRing
    
    -- Cure sets
    gear.default.obi_waist = "Goading Belt"
    gear.default.obi_back = "Mending Cape"

    sets.midcast.CureSolace = {main="Grioavolr",sub="Enki strap",
        head="Kaykaus mitra +1",neck="Cleric's torque +2",ear1="Glorious earring",ear2="Regal earring",
        body="Kaykaus Bliaut +1",hands="Kaykaus cuffs +1",ring1="Murky ring", ring2="Defending ring",
        back="Alaunus's Cape",waist ="Luminary sash", legs="Ebers Pantaloons +3",feet="Kaykaus boots +1"}
		--Emp legs
    sets.midcast.Cure = {main="Grioavolr",sub="Enki strap",
        head="Kaykaus mitra +1",neck="Cleric's torque +2",ear1="Glorious earring",ear2="Regal earring",
        body="Kaykaus Bliaut +1",hands="Kaykaus cuffs +1",ring1="Murky ring", ring2="Defending ring",
        back="Alaunus's Cape",waist ="Luminary sash", legs="Ebers Pantaloons +3",feet="Kaykaus boots +1"}

    sets.midcast.Curaga = {main="Grioavolr",sub="Enki strap",
        head="Kaykaus mitra +1",neck="Cleric's torque +2",ear1="Glorious earring",ear2="Regal earring",
        body="Kaykaus Bliaut +1",hands="Kaykaus cuffs +1",ring1="Murky ring", ring2="Defending ring",
        back="Alaunus's Cape",waist ="Luminary sash", legs="Ebers Pantaloons +3",feet="Kaykaus boots +1"}

    sets.midcast.CureMelee = {ammo="Sapience orb",
        head="Kaykaus mitra +1",neck="Cleric's torque +2",ear1="Glorious earring",ear2="Regal earring",
        body="Kaykaus Bliaut +1",hands="Kaykaus cuffs +1",ring1="Stikini ring +1", ring2="Stikini ring +1",
        back="Alaunus's Cape",waist ="Luminary sash", legs="Kaykaus tights +1",feet="Kaykaus boots +1"}

    sets.midcast.Cursna = {
        head="Ebers Cap +3",neck="Debilis Medallion",
        body="Ebers bliaut +3",hands="Fanatic gloves",ring1="Stikini ring +1", ring2="Menelaus's ring",
        back="Alaunus's Cape",waist="Goading Belt",legs="Theophany pantaloons +2",feet=gear.FeetCurse}
		--
		
	sets.midcast.Cursna.AoE = set_combine(sets.midcast.Cursna, {main="Yagrush",sub="Genmei Shield"})
	sets.midcast.Cursna.ST = set_combine(sets.midcast.Cursna, {main="Gambanteinn",sub="Genmei Shield"})
	sets.midcast.Cursna.DW = set_combine(sets.midcast.Cursna, {main="Yagrush",sub="Gambanteinn"})


    sets.midcast.StatusRemoval = {main="Yagrush",sub="Genmei Shield",
        head="Ebers Cap +3",legs="Ebers Pantaloons +3"}
		
	sets.midcast['Erase'] = set_combine(sets.midcast.StatusRemoval, {neck="Cleric's torque +2"})

    -- 110 total Enhancing Magic Skill; caps even without Light Arts
    sets.midcast['Enhancing Magic'] = {sub="Ammurapi shield",
		head="Telchine cap", 
		body="Telchine Chasuble", hands="Telchine gloves",
		waist="Embla sash", legs = "Telchine Braconi", feet="Telchine pigaches"}
		
	sets.midcast['Haste'] = sets.midcast['Enhancing Magic']
	
	sets.midcast['Phalanx'] = set_combine(sets.midcast['Enhancing Magic'], {
		head=gear.PhalanxHeadChironic,
		body=gear.PhalanxBodyChironic, hands=gear.PhalanxHandsChironic,
		legs=gear.PhalanxLegsChironic, feet=gear.PhalanxFeetChironic})
		
	sets.Phalanx = sets.midcast['Phalanx']

    sets.midcast.Stoneskin = {
        neck="Stone Gorget",ring1="Defending Ring",ring2="Gelatinous ring +1",
        waist="Siegel Sash",legs="Ebers Pantaloons +3",feet="Ebers Duckbills +3"}

    sets.midcast.Auspice = set_combine(sets.midcast['Enhancing Magic'], {feet="Ebers Duckbills +3"})

    sets.midcast.BarElement = {main="Beneficus",sub="Genmei Shield",
        head="Ebers Cap +3",neck="Hoxne Torque",
        body="Ebers bliaut +3",hands="Ebers Mitts +3",ring2="Defending ring",
        back="Alaunus's Cape",waist="Null belt",legs="Piety Pantaloons +3",feet="Ebers Duckbills +3"}

    sets.midcast.Regen = set_combine(sets.midcast['Enhancing Magic'], {main="Bolelabunga", 
		body="Piety bliaut +3",hands="Ebers Mitts +3",
		legs="Theophany pantaloons +2",feet="Theophany duckbills +2"})

	sets.midcast.SIRD = {ammo="Staunch tathlum +1",         													--11
        head="Chironic hat",neck="Loricate torque +1",ear1="Etiolation Earring",ear2="Odnowa Earring +1",  		--0, 5, 0, 0
        body="Rosette jaseran +1",hands="Chironic gloves",ring1="Gelatinous ring +1",ring2="Defending Ring",   	--25, 20+10, 0, 0
        back="Fi follet cape +1",waist="Emphatikos rope",legs="Shedir Seraweels",feet="Vanya clogs"}	  		--5, 12, 0, 15
		--103 SIRD
		
	sets.midcast['Aquaveil'] = set_combine(sets.midcast.SIRD, {main="Vadose rod", sub="Genmei shield"})

    sets.midcast.Protectra = set_combine(sets.midcast['Enhancing Magic'], {ring1="Sheltered Ring",feet="Piety Duckbills +3"})

    sets.midcast.Shellra = sets.midcast.Protectra
	
	sets.midcast['Dispelga'] = set_combine(sets.midcast.FastRecast, {main="Daybreak"})

    sets.midcast['Divine Magic'] = {main="Daybreak",sub="Ammurapi Shield",
        neck="Sibyl scarf",ear1="Regal Earring",ear2="Malignance Earring",
        body="Cohort Cloak +1",hands="Bunzi's Gloves",ring1="Freke ring",ring2="Metamorph Ring +1",
        back="Aurist's Cape +1",waist="Luminary Sash",legs="Bunzi's pants",feet="Bunzi's sabots"}
		
	sets.midcast.Banish = set_combine(sets.midcast['Divine Magic'], {head="Ipoca Beret", body="Ebers bliaut +3", hands="Piety Mitts +3"})

    sets.midcast['Dark Magic'] = {main="Bunzi's rod", sub="Ammurapi Shield",
        head="Ebers Cap +3",neck="Erra pendant",ear1="Regal Earring",ear2="Malignance Earring",
        body="Ebers bliaut +3",hands="Bunzi's Gloves",ring1="Stikini Ring +1",ring2="Stikini Ring +1",
        back="Refraction Cape",waist="Obstinate Sash",legs="Ebers Pantaloons +3",feet="Piety Duckbills +3"}

    -- Custom spell classes
    sets.midcast.MndEnfeebles = {main="Daybreak", sub="Ammurapi shield", ammo="Pemphredo tathlum",
        neck="Null loop",ear1="Regal Earring",ear2="Malignance Earring",
        body="Cohort cloak +1",hands="Volte gloves",ring1="Stikini Ring +1",ring2="Metamorph Ring +1",
        back="Aurist's Cape +1",waist="Obstinate Sash",legs=gear.MAccLegsChironic,feet="Nyame sollerets"}

    sets.midcast.IntEnfeebles = {main="Bunzi's Rod", sub="Ammurapi shield", ammo="Pemphredo tathlum",
        neck="Null loop",ear1="Regal Earring",ear2="Malignance Earring",
        body="Cohort cloak +1",hands="Volte gloves",ring1="Stikini Ring +1",ring2="Metamorph Ring +1",
        back="Aurist's Cape +1",waist="Obstinate sash",legs=gear.MAccLegsChironic,feet="Nyame sollerets"}

    
    -- Sets to return to when not performing an action.
    
    -- Resting sets
    sets.resting = {main=gear.Staff.HMP, 
        body="Ebers bliaut +3",hands="Volte gloves",
        waist="Carrier's sash",legs="Volte brais"}
    

    -- Idle sets (default idle set not needed since the other three are defined, but leaving for testing purposes)
    sets.idle = {main="Daybreak", sub="Genmei Shield",ammo="Homiliary",											--0, 10, 0
        head="Null masque",neck="Loricate torque +1",ear1="Etiolation Earring",ear2="Eabani Earring",			--10, 6, 0, 0
        body="Ebers bliaut +3",hands="Volte gloves",ring1="Murky Ring",ring2="Defending Ring",					--0, 0, 10, 10
        back="Moonlight Cape",waist="Carrier's sash",legs="Volte brais",feet="Herald's Gaiters"}				--6, 0, 0, 0
		-- 52% PDT

    sets.idle.PDT = {main="Daybreak", sub="Archduke's Shield",ammo="Homiliary",									--0, 0, 0
        head="Null masque",neck="Warder's charm +1",ear1="Etiolation Earring",ear2="Eabani Earring",			--10, 0, 0, 0
        body="Ebers bliaut +3",hands="Ebers Mitts +3",ring1="Fortified Ring",ring2="Stikini Ring +1",			--0, 11, 0, 0
        back="Moonlight Cape",waist="Carrier's sash",legs="Ebers Pantaloons +3",feet="Ebers duckbills +3"}		--6, 0, 13, 11
		-- 51% PDT

    sets.idle.Town = {main="Daybreak", sub="Genmei Shield",ammo="Homiliary",									--0, 10, 0
        head="Null masque",neck="Loricate torque +1",ear1="Etiolation Earring",ear2="Eabani Earring",			--10, 6, 0, 0
        body="Ebers bliaut +3",hands="Volte gloves",ring1="Sheltered Ring",ring2="Defending Ring",				--0, 0, 0, 10
        back="Moonlight Cape",waist="Luminary sash",legs="Volte brais",feet="Herald's Gaiters"}					--6, 0, 0, 0
		-- 32% PDT
    
    sets.idle.Weak = {main="Daybreak", sub="Genmei Shield",ammo="Homiliary",
        head="Null masque",neck="Loricate torque +1",ear1="Etiolation Earring",ear2="Eabani Earring",
        body="Ebers bliaut +3",hands="Volte gloves",ring1="Sheltered Ring",ring2="Defending Ring",
        back="Moonlight Cape",waist="Luminary sash",legs="Ebers Pantaloons +3",feet="Herald's Gaiters"}
		
	sets.idle.Refresh = {main="Daybreak", sub="Archduke's Shield",ammo="Homiliary",								--0, 0, 0
        head="Null masque",neck="Loricate torque +1",ear1="Etiolation Earring",ear2="Eabani Earring",			--10, 6, 0, 0
        body="Ebers bliaut +3",hands="Volte gloves",ring1="Stikini Ring +1",ring2="Stikini Ring +1",			--0, 0, 0, 0
        back="Moonlight Cape",waist="Carrier's sash",legs="Volte brais",feet="Ebers duckbills +3"}				--6, 0, 0, 0
		-- 22% PDT
    
    -- Defense sets

    sets.defense.PDT = sets.idle.PDT

    sets.defense.MDT = sets.idle.PDT

    sets.Kiting = {feet="Herald's Gaiters"}

    sets.latent_refresh = {waist="Fucho-no-obi"}

    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion
    
    -- Basic set for if no TP weapon is defined.
    sets.engaged = {ammo="Staunch tathlum +1",
        head="Bunzi's hat", neck="Null loop", left_ear="Telos Earring", right_ear="Mache earring +1",
		body="Nyame mail", hands="Bunzi's gloves", left_ring="Chirich Ring +1", right_ring="Chirich Ring +1",
		back="Null shawl", waist="Null belt", legs="Nyame Flanchard", feet="Nyame Sollerets"}
		
	sets.engaged.DW = {ammo="Staunch tathlum +1",
        head="Bunzi's hat", neck="Null loop", left_ear="Telos Earring", right_ear="Dedition earring",
		body="Nyame mail", hands="Bunzi's gloves", left_ring="Chirich Ring +1", right_ring="Chirich Ring +1",
		back="Null shawl", waist="Shetal stone", legs="Nyame Flanchard", feet="Nyame Sollerets"}


    -- Buff sets: Gear that needs to be worn to actively enhance a current player buff.
    sets.buff['Divine Caress'] = {hands="Ebers Mitts +3",back="Mending Cape"}
	sets.buff['Weather'] = {waist="Hachirin-no-obi"}
end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for standard casting events.
-------------------------------------------------------------------------------------------------------------------

-- Set eventArgs.handled to true if we don't want any automatic gear equipping to be done.
-- Set eventArgs.useMidcastGear to true if we want midcast gear equipped on precast.
function job_precast(spell, action, spellMap, eventArgs)
    if spell.english == "Paralyna" and buffactive.Paralyzed then
        -- no gear swaps if we're paralyzed, to avoid blinking while trying to remove it.
        eventArgs.handled = true
    end
    
    if spell.skill == 'Healing Magic' then
        gear.default.obi_back = "Mending Cape"
    else
        gear.default.obi_back = "Toro Cape"
    end
end


function job_post_midcast(spell, action, spellMap, eventArgs)
    -- Apply Divine Caress boosting items as highest priority over other gear, if applicable.
    if spellMap == 'StatusRemoval' and buffactive['Divine Caress'] then
        equip(sets.buff['Divine Caress'])
    end
	if spell.name == 'Cursna' then
		if S{'NIN','DNC'}:contains(player.sub_job) then
			equip(sets.midcast.Cursna.DW)
		else
			if state.CursnaMode.value == 'AoE' then
				equip(sets.midcast.Cursna.AoE)
			else
				equip(sets.midcast.Cursna.ST)
			end
		end
	end
	if info.banish:contains(spell.name) then
		equip(sets.midcast.Banish)
	end
	
end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for non-casting events.
-------------------------------------------------------------------------------------------------------------------

-- Handle notifications of general user state change.
function job_state_change(stateField, newValue, oldValue)
    if stateField == 'Offense Mode' then
        if newValue == 'Normal' then
            disable('main','sub','range')
        else
            enable('main','sub','range')
        end
    end
end


-------------------------------------------------------------------------------------------------------------------
-- User code that supplements standard library decisions.
-------------------------------------------------------------------------------------------------------------------

-- Custom spell mapping.
function job_get_spell_map(spell, default_spell_map)
    if spell.action_type == 'Magic' then
        if (default_spell_map == 'Cure' or default_spell_map == 'Curaga') and player.status == 'Engaged' then
            return "CureMelee"
        elseif default_spell_map == 'Cure' and state.Buff['Afflatus Solace'] then
            return "CureSolace"
        elseif spell.skill == "Enfeebling Magic" then
            if spell.type == "WhiteMagic" then
                return "MndEnfeebles"
            else
                return "IntEnfeebles"
            end
        end
    end
end


function customize_idle_set(idleSet)
    if player.mpp < 51 then
        idleSet = set_combine(idleSet, sets.latent_refresh)
    end
    return idleSet
end

-- Called by the 'update' self-command.
function job_update(cmdParams, eventArgs)
    if cmdParams[1] == 'user' and not areas.Cities:contains(world.area) then
        local needsArts = 
            player.sub_job:lower() == 'sch' and
            not buffactive['Light Arts'] and
            not buffactive['Addendum: White'] and
            not buffactive['Dark Arts'] and
            not buffactive['Addendum: Black']
            
        if not buffactive['Afflatus Solace'] and not buffactive['Afflatus Misery'] then
            if needsArts then
                send_command('@input /ja "Afflatus Solace" <me>;wait 1.2;input /ja "Light Arts" <me>')
            else
                send_command('@input /ja "Afflatus Solace" <me>')
            end
        end
    end
	
	if S{'NIN','DNC'}:contains(player.sub_job) then
		state.CombatForm:set('DW')
	else
		state.CombatForm:reset()
	end
end


-- Function to display the current relevant user state when doing an update.
function display_current_job_state(eventArgs)
    --display_current_caster_state()
	local msg = '[ [ Idle: ' .. state.IdleMode.value .. '] [Casting: ' .. state.CastingMode.value .. '] [Offense: ' .. state.OffenseMode.value .. '] '
	
    if state.Kiting.value then
        msg = msg .. '[ Kiting Mode: On ] '
    end
			
    msg = msg .. ']'	
 
    add_to_chat(060, msg)
    eventArgs.handled = true
end

-------------------------------------------------------------------------------------------------------------------
-- Utility functions specific to this job.
-------------------------------------------------------------------------------------------------------------------

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    -- Default macro set/book
    set_macro_page(4, 14)
end