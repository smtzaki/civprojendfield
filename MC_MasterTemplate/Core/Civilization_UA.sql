/*
	Civilization Unique Ability - "Civilization Band"
	Endfield Industries
	Phase 2a (rebuilt): Mines & Quarries +4 Production / +4 Science.
	Uses MODIFIER_PLAYER_ADJUST_PLOT_YIELD (the Nubia pattern) so the bonus
	is drawn directly on the map tile - visible in tile tooltips and citizen UI.
	Strategic yield (2d) lives in Civilization_StrategicYield.sql.
*/

-----------------------------------------------
-- Trait (Civilization Band)
-----------------------------------------------

INSERT INTO	Types
		(Type,											Kind			)
VALUES	('TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US',		'KIND_TRAIT'	);

INSERT INTO	Traits
		(TraitType,											Name,														Description														)
VALUES	('TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US',		'LOC_TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US_NAME',		'LOC_TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US_DESCRIPTION'	);

INSERT INTO	CivilizationTraits
		(CivilizationType,				TraitType										)
VALUES	('CIVILIZATION_ENDFIELD',		'TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US'	);

-----------------------------------------------
-- Requirement Sets: "this plot has a Mine" / "this plot has a Quarry"
-----------------------------------------------

INSERT INTO	RequirementSets
		(RequirementSetId,				RequirementSetType			)
VALUES	('EI_REQSET_PLOT_HAS_MINE',		'REQUIREMENTSET_TEST_ALL'	),
		('EI_REQSET_PLOT_HAS_QUARRY',	'REQUIREMENTSET_TEST_ALL'	);

INSERT INTO	Requirements
		(RequirementId,				RequirementType								)
VALUES	('EI_REQ_PLOT_HAS_MINE',	'REQUIREMENT_PLOT_IMPROVEMENT_TYPE_MATCHES'	),
		('EI_REQ_PLOT_HAS_QUARRY',	'REQUIREMENT_PLOT_IMPROVEMENT_TYPE_MATCHES'	);

INSERT INTO	RequirementArguments
		(RequirementId,				Name,				Value					)
VALUES	('EI_REQ_PLOT_HAS_MINE',	'ImprovementType',	'IMPROVEMENT_MINE'		),
		('EI_REQ_PLOT_HAS_QUARRY',	'ImprovementType',	'IMPROVEMENT_QUARRY'	);

INSERT INTO	RequirementSetRequirements
		(RequirementSetId,				RequirementId			)
VALUES	('EI_REQSET_PLOT_HAS_MINE',		'EI_REQ_PLOT_HAS_MINE'	),
		('EI_REQSET_PLOT_HAS_QUARRY',	'EI_REQ_PLOT_HAS_QUARRY');

-----------------------------------------------
-- Modifiers: +4 Production and +4 Science on Mine and Quarry plots
-----------------------------------------------

INSERT INTO	Modifiers
		(ModifierId,						ModifierType,							SubjectRequirementSetId			)
VALUES	('MOD_EI_MINE_PRODUCTION',			'MODIFIER_PLAYER_ADJUST_PLOT_YIELD',	'EI_REQSET_PLOT_HAS_MINE'		),
		('MOD_EI_MINE_SCIENCE',				'MODIFIER_PLAYER_ADJUST_PLOT_YIELD',	'EI_REQSET_PLOT_HAS_MINE'		),
		('MOD_EI_QUARRY_PRODUCTION',		'MODIFIER_PLAYER_ADJUST_PLOT_YIELD',	'EI_REQSET_PLOT_HAS_QUARRY'		),
		('MOD_EI_QUARRY_SCIENCE',			'MODIFIER_PLAYER_ADJUST_PLOT_YIELD',	'EI_REQSET_PLOT_HAS_QUARRY'		);

INSERT INTO	ModifierArguments
		(ModifierId,						Name,			Value				)
VALUES	('MOD_EI_MINE_PRODUCTION',			'YieldType',	'YIELD_PRODUCTION'	),
		('MOD_EI_MINE_PRODUCTION',			'Amount',		'4'					),
		('MOD_EI_MINE_SCIENCE',				'YieldType',	'YIELD_SCIENCE'		),
		('MOD_EI_MINE_SCIENCE',				'Amount',		'4'					),
		('MOD_EI_QUARRY_PRODUCTION',		'YieldType',	'YIELD_PRODUCTION'	),
		('MOD_EI_QUARRY_PRODUCTION',		'Amount',		'4'					),
		('MOD_EI_QUARRY_SCIENCE',			'YieldType',	'YIELD_SCIENCE'		),
		('MOD_EI_QUARRY_SCIENCE',			'Amount',		'4'					);

-----------------------------------------------
-- Attach all four to the Civilization Band trait
-----------------------------------------------

INSERT INTO	TraitModifiers
		(TraitType,											ModifierId					)
VALUES	('TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US',		'MOD_EI_MINE_PRODUCTION'	),
		('TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US',		'MOD_EI_MINE_SCIENCE'		),
		('TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US',		'MOD_EI_QUARRY_PRODUCTION'	),
		('TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US',		'MOD_EI_QUARRY_SCIENCE'		);
