/*
	Civilization Unique District - "AIC Compound"
	Endfield Industries - replaces the Industrial Zone
	Phase 3. Copy-from-parent pattern (structure ref: Ophidy's Babel mod).
	-50% cost, no tech/civic prerequisite, +3 Science (placeholder for the Campus-mirror).
*/

INSERT INTO	Types
		(Type,							Kind			)
VALUES	('DISTRICT_AIC_COMPOUND',		'KIND_DISTRICT'	),
		('TRAIT_DISTRICT_AIC_COMPOUND',	'KIND_TRAIT'	);

INSERT INTO	Traits
		(TraitType,						Name								)
VALUES	('TRAIT_DISTRICT_AIC_COMPOUND',	'LOC_DISTRICT_AIC_COMPOUND_NAME'	);

INSERT INTO	CivilizationTraits
		(CivilizationType,				TraitType						)
VALUES	('CIVILIZATION_ENDFIELD',		'TRAIT_DISTRICT_AIC_COMPOUND'	);

INSERT INTO	DistrictReplaces
		(CivUniqueDistrictType,			ReplacesDistrictType		)
VALUES	('DISTRICT_AIC_COMPOUND',		'DISTRICT_INDUSTRIAL_ZONE'	);

-- Copy every column from DISTRICT_INDUSTRIAL_ZONE; override identity, halve Cost, clear prereqs.
INSERT INTO	Districts
		(DistrictType, TraitType, Name, Description, PrereqTech, PrereqCivic,
		 CitizenSlots, PlunderType, OnePerCity, PlunderAmount, AdvisorType, Cost,
		 CostProgressionModel, CostProgressionParam1, Maintenance, Housing,
		 RequiresPlacement, RequiresPopulation, Aqueduct, NoAdjacentCity, InternalOnly,
		 ZOC, HitPoints, Entertainment, CaptureRemovesBuildings, CaptureRemovesCityDefenses,
		 MilitaryDomain, Appeal, AllowsHolyCity, TravelTime, CityStrengthModifier)
SELECT
		'DISTRICT_AIC_COMPOUND', 'TRAIT_DISTRICT_AIC_COMPOUND',
		'LOC_DISTRICT_AIC_COMPOUND_NAME', 'LOC_DISTRICT_AIC_COMPOUND_DESCRIPTION',
		NULL, NULL,
		CitizenSlots, PlunderType, OnePerCity, PlunderAmount, AdvisorType, Cost/2,
		CostProgressionModel, CostProgressionParam1, Maintenance, Housing,
		RequiresPlacement, RequiresPopulation, Aqueduct, NoAdjacentCity, InternalOnly,
		ZOC, HitPoints, Entertainment, CaptureRemovesBuildings, CaptureRemovesCityDefenses,
		MilitaryDomain, Appeal, AllowsHolyCity, TravelTime, CityStrengthModifier
FROM	Districts WHERE DistrictType = 'DISTRICT_INDUSTRIAL_ZONE';

-- Copy the Industrial Zone's behaviour sub-tables.
INSERT INTO	District_Adjacencies (DistrictType, YieldChangeId)
SELECT 'DISTRICT_AIC_COMPOUND', YieldChangeId
FROM	District_Adjacencies WHERE DistrictType = 'DISTRICT_INDUSTRIAL_ZONE';

INSERT INTO	District_TradeRouteYields
		(DistrictType, YieldType, YieldChangeAsOrigin, YieldChangeAsDomesticDestination, YieldChangeAsInternationalDestination)
SELECT 'DISTRICT_AIC_COMPOUND', YieldType, YieldChangeAsOrigin, YieldChangeAsDomesticDestination, YieldChangeAsInternationalDestination
FROM	District_TradeRouteYields WHERE DistrictType = 'DISTRICT_INDUSTRIAL_ZONE';

INSERT INTO	District_CitizenYieldChanges (DistrictType, YieldType, YieldChange)
SELECT 'DISTRICT_AIC_COMPOUND', YieldType, YieldChange
FROM	District_CitizenYieldChanges WHERE DistrictType = 'DISTRICT_INDUSTRIAL_ZONE';

INSERT INTO	District_GreatPersonPoints (DistrictType, GreatPersonClassType, PointsPerTurn)
SELECT 'DISTRICT_AIC_COMPOUND', GreatPersonClassType, PointsPerTurn
FROM	District_GreatPersonPoints WHERE DistrictType = 'DISTRICT_INDUSTRIAL_ZONE';

-- Industrial Zone buildings (Workshop, Factory, Power Plant) also buildable in the AIC Compound.
INSERT INTO	Building_ValidDistricts (BuildingType, DistrictType)
SELECT BuildingType, 'DISTRICT_AIC_COMPOUND'
FROM	Building_ValidDistricts WHERE DistrictType = 'DISTRICT_INDUSTRIAL_ZONE';

-- Phase 3 effect: Campus-adjacency mirroring (Option B).
-- Civ 6 has no flat-district-yield table; the UI only shows district yields
-- that come from Buildings or Adjacencies. So the AIC Compound inherits ALL Campus
-- adjacency rules on top of its Industrial Zone ones: it gains Science from Mountains,
-- Reefs, Geothermal Fissures, Rainforest, etc. - visible natively in the tooltip.
INSERT INTO	District_Adjacencies (DistrictType, YieldChangeId)
SELECT 'DISTRICT_AIC_COMPOUND', YieldChangeId
FROM	District_Adjacencies WHERE DistrictType = 'DISTRICT_CAMPUS';
