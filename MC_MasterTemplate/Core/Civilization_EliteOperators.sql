/*
	Unique Unit System - "Elite Operators"
	Endfield Industries - Phase 5
	Elite Operators are a custom Great Person class. One Operator is granted per era
	(Ancient -> Atomic). Retiring one at an AIC Compound triggers the Lua reward logic
	(random tech + eureka + a stacking +5% empire yield via BUILDING_OPERATOR_BUFF).
	Structure pattern verified against the Babel mod by Ophidy (GREAT_PERSON_CLASS_ELITE_OPERATOR).
*/

-----------------------------------------------
-- Types
-----------------------------------------------

INSERT INTO	Types (Type, Kind)
VALUES	('GREAT_PERSON_CLASS_ELITE_OPERATOR',				'KIND_GREAT_PERSON_CLASS'		),
		('UNIT_ELITE_OPERATOR',								'KIND_UNIT'						),
		('BUILDING_OPERATOR_BUFF',							'KIND_BUILDING'					),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_ANCIENT',			'KIND_GREAT_PERSON_INDIVIDUAL'	),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_CLASSICAL',			'KIND_GREAT_PERSON_INDIVIDUAL'	),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_MEDIEVAL',			'KIND_GREAT_PERSON_INDIVIDUAL'	),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_RENAISSANCE',		'KIND_GREAT_PERSON_INDIVIDUAL'	),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_INDUSTRIAL',		'KIND_GREAT_PERSON_INDIVIDUAL'	),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_MODERN',			'KIND_GREAT_PERSON_INDIVIDUAL'	),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_ATOMIC',			'KIND_GREAT_PERSON_INDIVIDUAL'	);

-----------------------------------------------
-- The Elite Operator unit. Cloned from a Great General-like great person unit.
-- Copy UNIT_SCOUT as a safe, always-available mobile chassis, then override identity.
-----------------------------------------------

INSERT INTO	Units (UnitType, Name, Description, BaseMoves, Cost, AdvisorType,
		BaseSightRange, Domain, FormationClass, PromotionClass, PrereqTech, PrereqCivic, CanTrain)
SELECT	'UNIT_ELITE_OPERATOR',
		'LOC_UNIT_ELITE_OPERATOR_NAME',
		'LOC_UNIT_ELITE_OPERATOR_DESCRIPTION',
		4, 0, AdvisorType,
		3, 'DOMAIN_LAND', 'FORMATION_CLASS_SUPPORT', PromotionClass, NULL, NULL, 0
FROM	Units WHERE UnitType = 'UNIT_SCOUT';

-----------------------------------------------
-- Great Person Class
-----------------------------------------------

INSERT INTO	GreatPersonClasses
		(GreatPersonClassType,					Name,											UnitType,				DistrictType,				ActionIcon,					IconString,				PseudoYieldType					)
VALUES	('GREAT_PERSON_CLASS_ELITE_OPERATOR',	'LOC_GREAT_PERSON_CLASS_ELITE_OPERATOR_NAME',	'UNIT_ELITE_OPERATOR',	'DISTRICT_AIC_COMPOUND',	'ICON_UNIT_ELITE_OPERATOR',	'[ICON_GreatGeneral]',	'PSEUDOYIELD_GPP_GENERAL'		);

-----------------------------------------------
-- Great Person Individuals - one per era. Retire action requires a completed AIC Compound.
-----------------------------------------------

INSERT INTO	GreatPersonIndividuals
		(GreatPersonIndividualType,						Name,													GreatPersonClassType,					EraType,			ActionCharges,	ActionRequiresCompletedDistrictType,	ActionNameTextOverride,					Gender	)
VALUES	('GREAT_PERSON_INDIVIDUAL_EI_OP_ANCIENT',		'LOC_GP_EI_OP_ANCIENT_NAME',							'GREAT_PERSON_CLASS_ELITE_OPERATOR',	'ERA_ANCIENT',		1,				'DISTRICT_AIC_COMPOUND',				'LOC_GREATPERSON_ACTION_NAME_RETIRE',	'M'		),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_CLASSICAL',		'LOC_GP_EI_OP_CLASSICAL_NAME',							'GREAT_PERSON_CLASS_ELITE_OPERATOR',	'ERA_CLASSICAL',	1,				'DISTRICT_AIC_COMPOUND',				'LOC_GREATPERSON_ACTION_NAME_RETIRE',	'F'		),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_MEDIEVAL',		'LOC_GP_EI_OP_MEDIEVAL_NAME',							'GREAT_PERSON_CLASS_ELITE_OPERATOR',	'ERA_MEDIEVAL',		1,				'DISTRICT_AIC_COMPOUND',				'LOC_GREATPERSON_ACTION_NAME_RETIRE',	'M'		),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_RENAISSANCE',	'LOC_GP_EI_OP_RENAISSANCE_NAME',						'GREAT_PERSON_CLASS_ELITE_OPERATOR',	'ERA_RENAISSANCE',	1,				'DISTRICT_AIC_COMPOUND',				'LOC_GREATPERSON_ACTION_NAME_RETIRE',	'F'		),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_INDUSTRIAL',	'LOC_GP_EI_OP_INDUSTRIAL_NAME',							'GREAT_PERSON_CLASS_ELITE_OPERATOR',	'ERA_INDUSTRIAL',	1,				'DISTRICT_AIC_COMPOUND',				'LOC_GREATPERSON_ACTION_NAME_RETIRE',	'M'		),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_MODERN',		'LOC_GP_EI_OP_MODERN_NAME',								'GREAT_PERSON_CLASS_ELITE_OPERATOR',	'ERA_MODERN',		1,				'DISTRICT_AIC_COMPOUND',				'LOC_GREATPERSON_ACTION_NAME_RETIRE',	'F'		),
		('GREAT_PERSON_INDIVIDUAL_EI_OP_ATOMIC',		'LOC_GP_EI_OP_ATOMIC_NAME',								'GREAT_PERSON_CLASS_ELITE_OPERATOR',	'ERA_ATOMIC',		1,				'DISTRICT_AIC_COMPOUND',				'LOC_GREATPERSON_ACTION_NAME_RETIRE',	'M'		);

-----------------------------------------------
-- Dummy buff building: invisible, grants +5% Production / Science / Gold to all cities.
-- The Lua grants one copy of this to the capital per Operator retirement; copies stack.
-----------------------------------------------

INSERT INTO	Buildings
		(BuildingType,				Name,									PrereqTech,	Cost,	MaxPlayerInstances,	Capital,	InternalOnly	)
VALUES	('BUILDING_OPERATOR_BUFF',	'LOC_BUILDING_OPERATOR_BUFF_NAME',		NULL,		0,		-1,					1,			1				);

INSERT INTO	BuildingModifiers
		(BuildingType,				ModifierId							)
VALUES	('BUILDING_OPERATOR_BUFF',	'MOD_EI_OPERATOR_BUFF_PRODUCTION'	),
		('BUILDING_OPERATOR_BUFF',	'MOD_EI_OPERATOR_BUFF_SCIENCE'		),
		('BUILDING_OPERATOR_BUFF',	'MOD_EI_OPERATOR_BUFF_GOLD'			);

INSERT INTO	Modifiers
		(ModifierId,						ModifierType										)
VALUES	('MOD_EI_OPERATOR_BUFF_PRODUCTION',	'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_MODIFIER'	),
		('MOD_EI_OPERATOR_BUFF_SCIENCE',	'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_MODIFIER'	),
		('MOD_EI_OPERATOR_BUFF_GOLD',		'MODIFIER_PLAYER_CITIES_ADJUST_CITY_YIELD_MODIFIER'	);

INSERT INTO	ModifierArguments
		(ModifierId,						Name,			Value				)
VALUES	('MOD_EI_OPERATOR_BUFF_PRODUCTION',	'YieldType',	'YIELD_PRODUCTION'	),
		('MOD_EI_OPERATOR_BUFF_PRODUCTION',	'Amount',		'5'					),
		('MOD_EI_OPERATOR_BUFF_SCIENCE',	'YieldType',	'YIELD_SCIENCE'		),
		('MOD_EI_OPERATOR_BUFF_SCIENCE',	'Amount',		'5'					),
		('MOD_EI_OPERATOR_BUFF_GOLD',		'YieldType',	'YIELD_GOLD'		),
		('MOD_EI_OPERATOR_BUFF_GOLD',		'Amount',		'5'					);
