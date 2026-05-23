/*
	Custom Strategic Resource - "Originium"
	Endfield Industries
	Phase 4. Resource pattern verified against the Babel mod by Ophidy (RESOURCE_BABEL_ORUNDUM).
	Per-turn accumulation uses MODIFIER_SINGLE_CITY_ADJUST_FREE_RESOURCE_EXTRACTION
	(the base-game mechanic for free per-turn strategic resource, e.g. Jebel Barkal).
*/

INSERT INTO	Types
		(Type,					Kind			)
VALUES	('RESOURCE_ORIGINIUM',	'KIND_RESOURCE'	);

-- Frequency 0 = never spawns naturally. Originium is industrially produced only.
INSERT INTO	Resources
		(ResourceType,			Name,							ResourceClassType,			Frequency,	PrereqTech		)
VALUES	('RESOURCE_ORIGINIUM',	'LOC_RESOURCE_ORIGINIUM_NAME',	'RESOURCECLASS_STRATEGIC',	0,			'TECH_MINING'	);

-- Accumulating strategic resource with a stockpile (like Coal / Oil / Uranium).
INSERT INTO	Resource_Consumption
		(ResourceType,			Accumulate,	BaseExtractionRate,	ImprovedExtractionRate,	StockpileCap	)
VALUES	('RESOURCE_ORIGINIUM',	1,			0,					0,						500				);

-----------------------------------------------
-- AIC Compound generates +2 Originium per turn into the empire stockpile.
-- Modifier approach (DistrictModifiers -> Modifiers -> ModifierArguments).
-----------------------------------------------

INSERT INTO	DistrictModifiers
		(DistrictType,				ModifierId							)
VALUES	('DISTRICT_AIC_COMPOUND',	'MOD_ENDFIELD_AIC_ORIGINIUM_PER_TURN'	);

INSERT INTO	Modifiers
		(ModifierId,								ModifierType											)
VALUES	('MOD_ENDFIELD_AIC_ORIGINIUM_PER_TURN',		'MODIFIER_SINGLE_CITY_ADJUST_FREE_RESOURCE_EXTRACTION'	);

INSERT INTO	ModifierArguments
		(ModifierId,								Name,			Value					)
VALUES	('MOD_ENDFIELD_AIC_ORIGINIUM_PER_TURN',		'ResourceType',	'RESOURCE_ORIGINIUM'	),
		('MOD_ENDFIELD_AIC_ORIGINIUM_PER_TURN',		'Amount',		'2'						);
