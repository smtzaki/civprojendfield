/*
	Civilization Text Entries
	Endfield Industries
*/

INSERT INTO LocalizedText
			(Language, Tag, Text)
VALUES

-----------------------------------------------
-- Civilization
-----------------------------------------------

	('en_US',	'LOC_CIVILIZATION_ENDFIELD_NAME',			'Endfield Industries'	),
	('en_US',	'LOC_CIVILIZATION_ENDFIELD_DESCRIPTION',	'Endfield Industries'	),
	('en_US',	'LOC_CIVILIZATION_ENDFIELD_ADJECTIVE',  	'Endfield'				),

-----------------------------------------------
-- Civilization Unique Ability (placeholder text - real ability is Phase 2)
-----------------------------------------------

	('en_US',	'LOC_TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US_NAME',				'Civilization Band'				),
	('en_US',	'LOC_TRAIT_CIVILIZATION_EI_LET_THE_GODS_FEED_US_DESCRIPTION',
	'Mines and Quarries yield an additional +4 [ICON_Production] Production and +4 [ICON_Science] Science. Improved strategic resource deposits accumulate +2 extra of their resource per turn, rising by +2 each when Endfield enters the Medieval, Industrial, and Atomic Eras (to +8). [NEWLINE][NEWLINE](In progress: a free Builder in every city, permanent city power, and Originium-fuelled units arrive in later phases.)'	),

-----------------------------------------------
-- Civilization Unique Infrastructure (placeholder - real district is Phase 3)
-----------------------------------------------

	('en_US',	'LOC_IMPROVEMENT_ENDFIELD_COLOSSAL_HEAD_NAME',				'AIC Compound (Legacy)'		),
	('en_US',	'LOC_IMPROVEMENT_ENDFIELD_COLOSSAL_HEAD_DESCRIPTION',
	'An unused legacy installation, superseded by the AIC Compound district.'	),

	('en_US',	'LOC_DISTRICT_AIC_COMPOUND_NAME',	'AIC Compound'	),
	('en_US',	'LOC_DISTRICT_AIC_COMPOUND_DESCRIPTION',
	'Unique Endfield Industries district; replaces the Industrial Zone. An Automated Industrial Complex - it costs 50% less Production, requires no technology or civic to build, provides +3 [ICON_Science] Science, and generates +2 Originium per turn. [NEWLINE][NEWLINE](In progress: Science equal to this city''s Campus arrives in a later phase.)'	),

-----------------------------------------------
-- Civilization Unique Unit (placeholder - real units are Phase 6)
-----------------------------------------------

	('en_US',	'LOC_UNIT_EI_WEREJAGUAR_NAME',	'Elite Operator'	),
	('en_US',	'LOC_UNIT_EI_WEREJAGUAR_DESCRIPTION',
	'A field operative of Endfield Industries, dispatched to the frontier of Talos-II. (Placeholder unit - the full Elite Operators system is implemented in a later phase.)'	),

	('en_US',	'LOC_ABILITY_EI_WEREJAGUAR',  'Operates effectively in hostile terrain.'	),

-----------------------------------------------
-- Mountains (kept as named features - flavour only, not gameplay-critical)
-----------------------------------------------

	('en_US',	'LOC_NAMED_MOUNTAIN_CORDILLERA_NEOVOLCANICA',		'Talos Highlands'		),
	('en_US',	'LOC_NAMED_MOUNTAIN_MEXICAN_PLATEAU',				'The Dijiang Shelf'		),
	('en_US',	'LOC_NAMED_MOUNTAIN_SIERRA_MADRE_OCCIDENTAL',		'Western Ridge'			),
	('en_US',	'LOC_NAMED_MOUNTAIN_SIERRA_MADRE_DEL_SUR',			'Southern Ridge'		),
	('en_US',	'LOC_NAMED_MOUNTAIN_SIERRA_MADRE_ORIENTAL',			'Eastern Ridge'			),
	('en_US',	'LOC_NAMED_MOUNTAIN_CHIAPAS',						'The Cragline'			),
	('en_US',	'LOC_NAMED_MOUNTAIN_MONTANAS_GUATEMALA',			'Frontier Massif'		),

-----------------------------------------------
-- Rivers
-----------------------------------------------

	('en_US',	'LOC_NAMED_RIVER_GRANDE',				'Talos Mainflow'		),
	('en_US',	'LOC_NAMED_RIVER_USUMACINTA',			'Coolant Run'			),
	('en_US',	'LOC_NAMED_RIVER_NAZAS',				'North Channel'			),
	('en_US',	'LOC_NAMED_RIVER_AGUANAVAL',			'Slate River'			),
	('en_US',	'LOC_NAMED_RIVER_BALSAS',				'Originium Wash'		),
	('en_US',	'LOC_NAMED_RIVER_CULIACAN',				'South Channel'			),
	('en_US',	'LOC_NAMED_RIVER_LERMA',				'The Vein'				),
	('en_US',	'LOC_NAMED_RIVER_GRANDE_DE_SANTIAGO',	'Greater Talos Flow'	),
	('en_US',	'LOC_NAMED_RIVER_FUERTE',				'Ironflow'				),
	('en_US',	'LOC_NAMED_RIVER_CONCHOS',				'Drift River'			),

-----------------------------------------------
-- Lakes
-----------------------------------------------

	('en_US',	'LOC_NAMED_LAKE_CHAPALA',				'Reservoir Prime'	),
	('en_US',	'LOC_NAMED_LAKE_PATZCUARO',				'Still Basin'		),
	('en_US',	'LOC_NAMED_LAKE_BACALAR',				'Clearwater Sink'	),
	('en_US',	'LOC_NAMED_LAKE_LAGUNA_CATEMACO',		'The Catchment'		),
	('en_US',	'LOC_NAMED_LAKE_EL_CARACOL',			'Spiral Lake'		),

-----------------------------------------------
-- Deserts
-----------------------------------------------

	('en_US',	'LOC_NAMED_DESERT_SONORA',		'The Ashlands'		),
	('en_US',	'LOC_NAMED_DESERT_LA_GUAJIRA',	'Dust Reach'		),
	('en_US',	'LOC_NAMED_DESERT_SECHURA',		'The Dry Expanse'	),

-----------------------------------------------
-- Volcanoes
-----------------------------------------------

	('en_US',	'LOC_NAMED_VOLCANO_PICO_DE_ORIZABA',	'Mount Talos'		),
	('en_US',	'LOC_NAMED_VOLCANO_TAJUMULCO',			'The Caldera'		),
	('en_US',	'LOC_NAMED_VOLCANO_TACANA',				'Emberpeak'			),
	('en_US',	'LOC_NAMED_VOLCANO_SANTIAGUITO',		'Smokecrest'		),
	('en_US',	'LOC_NAMED_VOLCANO_CHAPARRASTIQUE',		'Vent Spire'		),

-----------------------------------------------
-- Cities (City 1 is the capital - Dijiang)
-----------------------------------------------

	('en_US',	'LOC_CITY_NAME_ENDFIELD_1',  'Dijiang'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_2',  'Valley IV'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_3',  'Jinlong Outpost'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_4',  'Coral Coast Station'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_5',  'Greypeak Compound'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_6',  'Tequila Yard'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_7',  'Entry Point'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_8',  'Slate Junction'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_9',  'Originium Field One'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_10',  'Westmarch Depot'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_11',  'Long Reach'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_12',  'Drift Harbor'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_13',  'Sundered Mesa'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_14',  'Forward Base Theta'),
	('en_US',	'LOC_CITY_NAME_ENDFIELD_15',  'New Periphery'),

-----------------------------------------------
-- Citizens
-----------------------------------------------

	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_1',		'Perlica'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_2',		'Chen Qianyu'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_3',		'Wulfgard'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_4',		'Da Pan'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_5',		'Xaihi'		),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_6',		'Arclight'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_7',		'Hoederer'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_8',		'Yvonne'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_9',		'Snowshine'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_MALE_10',		'Laevatain'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_1',	'Endministrator'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_2',	'Avywenna'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_3',	'Gilberta'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_4',	'Lifeng'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_5',	'Ember'		),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_6',	'Caelica'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_7',	'Sin Yarkai'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_8',	'Fjall'		),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_9',	'Wenari'	),
	('en_US',	'LOC_CITIZEN_ENDFIELD_FEMALE_10',	'Aronetta'	),

-----------------------------------------------
-- Info (Civilopedia sidebar - flavour only)
-----------------------------------------------

	('en_US',	'LOC_CIVINFO_ENDFIELD_LOCATION',		'Talos-II'			),
	('en_US',	'LOC_CIVINFO_ENDFIELD_SIZE',			'Continental'		),
	('en_US',	'LOC_CIVINFO_ENDFIELD_POPULATION',		'Classified'		),
	('en_US',	'LOC_CIVINFO_ENDFIELD_CAPITAL',			'Dijiang'			),

-----------------------------------------------
-- Civilopedia
-----------------------------------------------

	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_1',
	'Endfield Industries is the frontier development arm operating across the moon of Talos-II. Where others see only wilderness and hazard, Endfield sees infrastructure waiting to be built. Its mandate is simple and total: carry civilization into the harshest reaches of the frontier, and make them productive.'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_2',
	'The foundation of Endfield''s strength is the Automated Industrial Complex, or AIC - a self-managing network of compounds that link extraction, refining, research, and logistics into a single continuous operation. An AIC does not rest, does not age, and does not idle. Wherever the Complex reaches, the lights stay on.'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_3',
	'Central to the entire enterprise is Originium - a volatile, energy-dense mineral unique to Talos-II. Originium powers the AIC, fuels the most advanced machinery Endfield can field, and serves as the strategic resource around which the entire industrial doctrine is organised.'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_4',
	'The Frontier Doctrine'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_5',
	'Endfield does not expand the way older powers did. It does not march, it deploys. Each new settlement arrives already equipped to build, survey, and extract from its first day. The frontier is not conquered; it is commissioned.'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_6',
	'The capital, Dijiang, anchors the network. Built around the first stable Originium amnannam ever secured, Dijiang is less a city than a control hub - the point from which every compound, survey line, and supply route on Talos-II is coordinated.'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_7',
	'Field Operations'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_8',
	'Endfield''s presence on any frontier is carried by its Operators - specialists dispatched to handle the situations no automated system can. An Operator who survives the frontier and returns to an AIC Compound brings back more than data: they bring hard-won knowledge that the entire enterprise absorbs and never forgets.'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_9',
	'Industrial Reach'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_10',
	'Every mine, every quarry, every survey marker Endfield places is wired back into the Complex. A deposit located is a deposit already half-exploited; the doctrine assumes that information, power, and production are a single uninterrupted circuit.'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_11',
	'Doctrine'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_12',
	'Critics call Endfield relentless. Endfield does not dispute this. The frontier does not wait, the hazard does not pause, and a Complex that stops is a Complex that has already failed. Continuity is not a preference - it is the entire point.'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_13',
	'Legacy'),
	('en_US',	'LOC_PEDIA_CIVILIZATIONS_PAGE_CIVILIZATION_ENDFIELD_CHAPTER_HISTORY_PARA_14',
	'Whatever else is said of it, Endfield Industries leaves the frontier changed. Where the Complex has passed, the wilderness is wilderness no longer - it is mapped, powered, and producing. That is the only legacy Endfield has ever sought.'),

-----------------------------------------------
-- Unique Unit Civilopedia Entry
-----------------------------------------------

	('en_US',	'LOC_PEDIA_UNITS_PAGE_UNIT_ENDFIELD_UU_CHAPTER_HISTORY_PARA_1',
	'Elite Operators are the human edge of Endfield Industries. Where the Automated Industrial Complex handles the predictable, Operators are sent into everything else - hostile terrain, unstable Originium fields, and the unmapped frontier. Each generation of Operators is better equipped than the last, and each that returns to a Compound makes the whole enterprise sharper.'	);


-- Phase 4: Originium strategic resource text
INSERT INTO LocalizedText (Language, Tag, Text)
VALUES
	('en_US',	'LOC_RESOURCE_ORIGINIUM_NAME',	'Originium'	),
	('en_US',	'LOC_RESOURCE_ORIGINIUM_DESCRIPTION',
	'A volatile, energy-dense mineral unique to Talos-II. Originium is not found in the wild - it is produced by Endfield Industries'' AIC Compounds, and powers the enterprise''s most advanced machinery.'	);


-- Phase 5: Elite Operators text
INSERT INTO LocalizedText (Language, Tag, Text)
VALUES
	('en_US',	'LOC_UNIT_ELITE_OPERATOR_NAME',	'Elite Operator'	),
	('en_US',	'LOC_UNIT_ELITE_OPERATOR_DESCRIPTION',
	'A field specialist of Endfield Industries, dispatched to the frontier of Talos-II. One Operator joins the enterprise each era. Retire an Operator at an AIC Compound to bank their hard-won knowledge.'	),
	('en_US',	'LOC_GREAT_PERSON_CLASS_ELITE_OPERATOR_NAME',	'Elite Operator'	),
	('en_US',	'LOC_BUILDING_OPERATOR_BUFF_NAME',	'Operator Doctrine'	),
	('en_US',	'LOC_GP_EI_OP_ANCIENT_NAME',		'Perlica'	),
	('en_US',	'LOC_GP_EI_OP_CLASSICAL_NAME',		'Avywenna'	),
	('en_US',	'LOC_GP_EI_OP_MEDIEVAL_NAME',		'Wulfgard'	),
	('en_US',	'LOC_GP_EI_OP_RENAISSANCE_NAME',	'Gilberta'	),
	('en_US',	'LOC_GP_EI_OP_INDUSTRIAL_NAME',		'Hoederer'	),
	('en_US',	'LOC_GP_EI_OP_MODERN_NAME',			'Laevatain'	),
	('en_US',	'LOC_GP_EI_OP_ATOMIC_NAME',			'Endministrator'	);


-- Phase 6: First Originium Amnannam wonder text
INSERT INTO LocalizedText (Language, Tag, Text)
VALUES
	('en_US',	'LOC_BUILDING_FIRST_ORIGINIUM_AMNANNAM_NAME',	'First Originium Amnannam'	),
	('en_US',	'LOC_BUILDING_FIRST_ORIGINIUM_AMNANNAM_DESCRIPTION',
	'The first stable Originium amnannam ever secured by Endfield Industries, and the anchor around which Dijiang itself was built. May only be constructed in the capital. [NEWLINE][NEWLINE]All units gain +1 [ICON_Movement] Movement and +1 sight. All your cities become permanently loyal, immune to loyalty pressure from other civilizations. Each turn, gain +7 of every strategic resource you have unlocked. [NEWLINE][NEWLINE](In progress: a spy-level bonus arrives in a later phase.)'	);
