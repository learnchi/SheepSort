-- ServerStorage/StageDefinitions (ModuleScript)
-- Stage 2以降は、完成配置から合法手を逆向きに適用して生成した解答可能な配置。

local StageDefinitions = {
	[1] = {
		StageNumber = 1,
		DisplayName = "ステージ 1",
		DifficultyNote = "既存ステージ",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "vanilla", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla", "choco" },
			},
		},
	},

	[2] = {
		StageNumber = 2,
		DisplayName = "ステージ 2",
		DifficultyNote = "2色 / 3レーン / 逆生成9手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "berry", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "berry", "berry", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "mint", "berry", "mint" },
			},
		},
	},

	[3] = {
		StageNumber = 3,
		DisplayName = "ステージ 3",
		DifficultyNote = "3色 / 4レーン / 逆生成12手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "vanilla", "choco", "choco", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "choco", "berry", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "vanilla", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla", "berry" },
			},
		},
	},

	[4] = {
		StageNumber = 4,
		DisplayName = "ステージ 4",
		DifficultyNote = "3色 / 4レーン / 逆生成15手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "berry", "berry", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "berry", "choco", "berry", "mint" },
			},
		},
	},

	[5] = {
		StageNumber = 5,
		DisplayName = "ステージ 5",
		DifficultyNote = "3色 / 4レーン / 逆生成18手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "vanilla", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "berry", "matcha", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "matcha", "berry" },
			},
		},
	},

	[6] = {
		StageNumber = 6,
		DisplayName = "ステージ 6",
		DifficultyNote = "4色 / 6レーン / 逆生成22手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "mint", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco", "choco", "mint", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "vanilla", "mint", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "vanilla", "matcha" },
			},
		},
	},

	[7] = {
		StageNumber = 7,
		DisplayName = "ステージ 7",
		DifficultyNote = "4色 / 6レーン / 逆生成25手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "choco", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "matcha", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "matcha", "vanilla" },
			},
		},
	},

	[8] = {
		StageNumber = 8,
		DisplayName = "ステージ 8",
		DifficultyNote = "4色 / 6レーン / 逆生成28手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "vanilla", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint", "mint", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla", "mint" },
			},
		},
	},

	[9] = {
		StageNumber = 9,
		DisplayName = "ステージ 9",
		DifficultyNote = "4色 / 6レーン / 逆生成31手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "vanilla", "vanilla", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint", "mint", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco", "matcha" },
			},
		},
	},

	[10] = {
		StageNumber = 10,
		DisplayName = "ステージ 10",
		DifficultyNote = "4色 / 6レーン / 逆生成34手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "mint", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint", "matcha" },
			},
		},
	},

	[11] = {
		StageNumber = 11,
		DisplayName = "ステージ 11",
		DifficultyNote = "4色 / 6レーン / 逆生成37手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "matcha", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "matcha", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "vanilla" },
			},
		},
	},

	[12] = {
		StageNumber = 12,
		DisplayName = "ステージ 12",
		DifficultyNote = "4色 / 6レーン / 逆生成40手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "mint", "vanilla", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "choco" },
			},
		},
	},

	[13] = {
		StageNumber = 13,
		DisplayName = "ステージ 13",
		DifficultyNote = "4色 / 6レーン / 逆生成43手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "choco", "matcha", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "choco", "matcha", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "vanilla", "mint", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "mint" },
			},
		},
	},

	[14] = {
		StageNumber = 14,
		DisplayName = "ステージ 14",
		DifficultyNote = "4色 / 6レーン / 逆生成46手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "mint", "matcha", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla", "matcha", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "vanilla", "matcha", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint", "mint", "vanilla" },
			},
		},
	},

	[15] = {
		StageNumber = 15,
		DisplayName = "ステージ 15",
		DifficultyNote = "5色 / 7レーン / 逆生成34手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "berry", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "vanilla", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco", "choco", "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "choco", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "berry", "matcha", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint" },
			},
		},
	},

	[16] = {
		StageNumber = 16,
		DisplayName = "ステージ 16",
		DifficultyNote = "5色 / 7レーン / 逆生成37手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "berry", "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "berry", "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "mint", "vanilla", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "vanilla", "matcha", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "matcha", "mint" },
			},
		},
	},

	[17] = {
		StageNumber = 17,
		DisplayName = "ステージ 17",
		DifficultyNote = "5色 / 7レーン / 逆生成40手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "berry", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "matcha", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "matcha", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "berry", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla", "mint", "berry" },
			},
		},
	},

	[18] = {
		StageNumber = 18,
		DisplayName = "ステージ 18",
		DifficultyNote = "5色 / 7レーン / 逆生成43手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "vanilla", "choco", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint", "choco", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "choco", "matcha", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "berry", "berry", "vanilla", "mint" },
			},
		},
	},

	[19] = {
		StageNumber = 19,
		DisplayName = "ステージ 19",
		DifficultyNote = "5色 / 7レーン / 逆生成46手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "berry", "berry", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "matcha", "mint", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "mint", "matcha", "berry" },
			},
		},
	},

	[20] = {
		StageNumber = 20,
		DisplayName = "ステージ 20",
		DifficultyNote = "5色 / 7レーン / 逆生成49手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "mint", "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "matcha", "matcha", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "choco", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "berry", "vanilla" },
			},
		},
	},

	[21] = {
		StageNumber = 21,
		DisplayName = "ステージ 21",
		DifficultyNote = "5色 / 7レーン / 逆生成52手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "matcha", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco", "choco", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "matcha", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "choco", "berry", "mint" },
			},
		},
	},

	[22] = {
		StageNumber = 22,
		DisplayName = "ステージ 22",
		DifficultyNote = "5色 / 7レーン / 逆生成55手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "choco", "mint", "choco", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "mint", "berry", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "berry", "mint", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "choco", "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "berry", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "vanilla" },
			},
		},
	},

	[23] = {
		StageNumber = 23,
		DisplayName = "ステージ 23",
		DifficultyNote = "5色 / 7レーン / 逆生成58手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "berry", "matcha", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "vanilla", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "matcha", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "mint", "matcha", "berry" },
			},
		},
	},

	[24] = {
		StageNumber = 24,
		DisplayName = "ステージ 24",
		DifficultyNote = "5色 / 7レーン / 逆生成61手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco", "mint", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "berry", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "vanilla", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "mint", "matcha", "mint", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "berry", "berry", "berry", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "vanilla", "matcha" },
			},
		},
	},

	[25] = {
		StageNumber = 25,
		DisplayName = "ステージ 25",
		DifficultyNote = "5色 / 8レーン / 逆生成54手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "matcha", "matcha", "choco", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "vanilla", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "matcha", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint", "vanilla" },
			},
		},
	},

	[26] = {
		StageNumber = 26,
		DisplayName = "ステージ 26",
		DifficultyNote = "5色 / 8レーン / 逆生成58手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "mint", "berry", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "berry", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "berry", "berry", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "matcha", "vanilla", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "vanilla", "choco", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "choco", "vanilla", "choco" },
			},
		},
	},

	[27] = {
		StageNumber = 27,
		DisplayName = "ステージ 27",
		DifficultyNote = "5色 / 8レーン / 逆生成62手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "mint", "mint", "berry", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "matcha", "matcha", "choco", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "matcha", "berry", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "choco", "choco", "vanilla", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "matcha" },
			},
		},
	},

	[28] = {
		StageNumber = 28,
		DisplayName = "ステージ 28",
		DifficultyNote = "5色 / 8レーン / 逆生成66手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "matcha", "berry", "berry", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "mint", "mint", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "vanilla", "berry", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco", "choco", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "vanilla" },
			},
		},
	},

	[29] = {
		StageNumber = 29,
		DisplayName = "ステージ 29",
		DifficultyNote = "5色 / 8レーン / 逆生成70手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = {},
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "vanilla", "matcha", "mint", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "berry" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "matcha", "mint", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "berry", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "berry", "choco", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "mint", "vanilla" },
			},
		},
	},

	[30] = {
		StageNumber = 30,
		DisplayName = "ステージ 30",
		DifficultyNote = "5色 / 8レーン / 逆生成74手",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "berry", "berry", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "berry", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "matcha", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "berry", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "mint", "matcha", "mint" },
			},
		},
	},
}

return StageDefinitions
