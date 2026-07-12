-- ServerStorage/StageDefinitions (ModuleScript)

local StageDefinitions = {
	[1] = {
		StageNumber = 1,
		DisplayName = "ステージ 1",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "mint", "mint", "vanilla", "vanilla" },
			},
			{
				BoxCount = 5,
				Sheep = { "vanilla", "vanilla", "mint" },
			},
			{
				BoxCount = 5,
				Sheep = { "mint", "vanilla", "mint" },
			},
		},
	},

	[2] = {
		StageNumber = 2,
		DisplayName = "ステージ 2",

		Layout = {
			DefaultBoxCount = 5,
			LaneShift = Vector3.new(8, 0, 0),
			StartPosition = Vector3.new(0, 25, 58),
		},

		Lanes = {
			{
				BoxCount = 5,
				Sheep = { "choco", "choco", "matcha", "matcha" },
			},
			{
				BoxCount = 5,
				Sheep = { "matcha", "matcha", "choco" },
			},
			{
				BoxCount = 5,
				Sheep = { "choco", "matcha", "choco" },
			},
		},
	},
}

return StageDefinitions