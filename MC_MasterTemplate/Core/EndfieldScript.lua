-- EndfieldScript.lua
-- Endfield Industries - Elite Operators logic
-- Spawns one Elite Operator per era for Endmin, and handles the retire reward.
-- API patterns referenced from the Babel mod by Ophidy.

local CIV_ENDFIELD :string = 'CIVILIZATION_ENDFIELD';

-- Map each era to its Operator individual.
local OPERATOR_BY_ERA = {
	['ERA_ANCIENT']     = 'GREAT_PERSON_INDIVIDUAL_EI_OP_ANCIENT',
	['ERA_CLASSICAL']   = 'GREAT_PERSON_INDIVIDUAL_EI_OP_CLASSICAL',
	['ERA_MEDIEVAL']    = 'GREAT_PERSON_INDIVIDUAL_EI_OP_MEDIEVAL',
	['ERA_RENAISSANCE'] = 'GREAT_PERSON_INDIVIDUAL_EI_OP_RENAISSANCE',
	['ERA_INDUSTRIAL']  = 'GREAT_PERSON_INDIVIDUAL_EI_OP_INDUSTRIAL',
	['ERA_MODERN']      = 'GREAT_PERSON_INDIVIDUAL_EI_OP_MODERN',
	['ERA_ATOMIC']      = 'GREAT_PERSON_INDIVIDUAL_EI_OP_ATOMIC',
};

-- =====================================================================
-- Helpers
-- =====================================================================

-- True if the given player is Endfield Industries.
function EI_IsEndfield(iPlayer)
	local pPlayer = Players[iPlayer];
	if pPlayer == nil then return false; end
	local pConfig = PlayerConfigurations[iPlayer];
	if pConfig == nil then return false; end
	return pConfig:GetCivilizationTypeName() == CIV_ENDFIELD;
end

-- Grant the Operator individual for a given era, spawned at the capital.
function EI_GrantOperator(iPlayer, sEra)
	local sIndividual = OPERATOR_BY_ERA[sEra];
	if sIndividual == nil then return; end

	local pPlayer = Players[iPlayer];
	local pCapital = pPlayer:GetCities():GetCapitalCity();
	if pCapital == nil then return; end

	-- Single authoritative guard per era. Set BEFORE CreatePerson so any
	-- re-entrant call in the same turn cannot double-grant.
	local sKey = 'EI_OP_GRANTED_' .. sEra;
	local guardVal = pPlayer:GetProperty(sKey) or 0;
	print('[ENDFIELD] EI_GrantOperator era=' .. sEra .. ' guard=' .. tostring(guardVal));
	if guardVal > 0 then
		print('[ENDFIELD]   -> already granted, skipping');
		return;
	end

	local indInfo = GameInfo.GreatPersonIndividuals[sIndividual];
	if indInfo == nil then
		print('[ENDFIELD] ERROR: individual not found: ' .. tostring(sIndividual));
		return;
	end

	-- Set the guard FIRST, then spawn.
	pPlayer:SetProperty(sKey, 1);
	local iX, iY = pCapital:GetX(), pCapital:GetY();
	print('[ENDFIELD] granting Operator ' .. tostring(sIndividual) .. ' at ' .. iX .. ',' .. iY);
	Game.GetGreatPeople():CreatePerson(iPlayer, indInfo.Hash, iX, iY);
end

-- =====================================================================
-- Spawn: one Operator per era
-- =====================================================================

-- Fires when a player advances to a new era.
function EI_OnPlayerEraChanged(iPlayer, iEra)
	if not EI_IsEndfield(iPlayer) then return; end
	local eraInfo = GameInfo.Eras[iEra];
	if eraInfo == nil then return; end
	EI_GrantOperator(iPlayer, eraInfo.EraType);
end

-- Turn 1 grant: the game starts already in the Ancient era, so no
-- EraChanged event fires for it. Grant the Ancient Operator on first turn.
function EI_OnPlayerTurnStarted(iPlayer)
	if not EI_IsEndfield(iPlayer) then return; end
	local pPlayer = Players[iPlayer];
	-- Only attempt the Ancient grant once the capital exists.
	-- EI_GrantOperator's own per-era guard prevents any repeat - no separate flag.
	local pCapital = pPlayer:GetCities():GetCapitalCity();
	if pCapital == nil then return; end
	EI_GrantOperator(iPlayer, 'ERA_ANCIENT');
end

-- =====================================================================
-- Retire: reward when an Operator is retired at an AIC Compound
-- =====================================================================

-- Grant a random eureka (boost) and force-complete a random locked tech.
function EI_GrantTechRewards(iPlayer)
	local pPlayer = Players[iPlayer];
	local pTechs = pPlayer:GetTechs();

	local locked = {};
	for tech in GameInfo.Technologies() do
		if not pTechs:HasTech(tech.Index) then
			table.insert(locked, tech.Index);
		end
	end
	if #locked == 0 then return; end

	-- 1 eureka: trigger the boost on a random locked tech.
	local iBoost = locked[math.random(#locked)];
	pTechs:TriggerBoost(iBoost);

	-- 1 free tech: force-complete a different random locked tech.
	if #locked > 1 then
		local iFree;
		repeat
			iFree = locked[math.random(#locked)];
		until iFree ~= iBoost;
		pTechs:SetResearchProgress(iFree, pTechs:GetResearchCost(iFree));
	end
end

-- Grant one stacking +5% buff building to the capital.
function EI_GrantBuffBuilding(iPlayer)
	local pPlayer = Players[iPlayer];
	local pCapital = pPlayer:GetCities():GetCapitalCity();
	if pCapital == nil then return; end
	local bInfo = GameInfo.Buildings['BUILDING_OPERATOR_BUFF'];
	if bInfo == nil then
		print('[ENDFIELD] ERROR: BUILDING_OPERATOR_BUFF not found in GameInfo');
		return;
	end

	-- Grant the building at 100% (complete).
	pCapital:GetBuildQueue():CreateIncompleteBuilding(bInfo.Index, 100);

	-- Diagnostic: read back whether the building is actually present in the city,
	-- and how many copies, so Lua.log tells us definitively if the grant worked.
	local pCityBuildings = pCapital:GetBuildings();
	local bHas = pCityBuildings:HasBuilding(bInfo.Index);
	print('[ENDFIELD] buff building grant attempted - capital HasBuilding=' .. tostring(bHas));
end

-- When any unit is added to the map, if it is an Elite Operator, record its
-- unit ID so we can recognise it later when it is removed (retired).
-- Uses Events.UnitAddedToMap - a reliable event (verified in the Babel mod).
function EI_OnUnitAddedToMap(iPlayer, iUnit)
	if not EI_IsEndfield(iPlayer) then return; end
	local pUnit = UnitManager.GetUnit(iPlayer, iUnit);
	if pUnit == nil then return; end
	local unitInfo = GameInfo.Units[pUnit:GetType()];
	if unitInfo == nil then return; end
	if unitInfo.UnitType == 'UNIT_ELITE_OPERATOR' then
		local pPlayer = Players[iPlayer];
		local tracked = pPlayer:GetProperty('EI_OP_UNITS') or {};
		tracked[tostring(iUnit)] = true;
		pPlayer:SetProperty('EI_OP_UNITS', tracked);
		print('[ENDFIELD] tracking Elite Operator unit id ' .. tostring(iUnit));
	end
end

-- When a unit is removed from the map: if it was a tracked Elite Operator,
-- it has been retired - fire the rewards.
function EI_OnUnitRemovedFromMap(iPlayer, iUnit)
	if not EI_IsEndfield(iPlayer) then return; end
	local pPlayer = Players[iPlayer];
	local tracked = pPlayer:GetProperty('EI_OP_UNITS') or {};
	if tracked[tostring(iUnit)] then
		print('[ENDFIELD] Elite Operator ' .. tostring(iUnit) .. ' retired - granting rewards');
		tracked[tostring(iUnit)] = nil;
		pPlayer:SetProperty('EI_OP_UNITS', tracked);
		EI_GrantTechRewards(iPlayer);
		EI_GrantBuffBuilding(iPlayer);
	end
end

-- =====================================================================
-- Init
-- =====================================================================

function EI_Initialize()
	print('[ENDFIELD] EndfieldScript.lua initialized - Elite Operators active');
	Events.PlayerEraChanged.Add(EI_OnPlayerEraChanged);
	GameEvents.PlayerTurnStarted.Add(EI_OnPlayerTurnStarted);
	Events.UnitAddedToMap.Add(EI_OnUnitAddedToMap);
	Events.UnitRemovedFromMap.Add(EI_OnUnitRemovedFromMap);
end

Events.LoadScreenClose.Add(EI_Initialize);
