-- ServerStorage/StageDefinitions/Stage2 (ModuleScript)
return {
	StageNumber = 2,
	DisplayName = "ステージ 2",

	Layout = {
		DefaultBoxCount = 5,
		LaneShift = Vector3.new(8, 0, 0),    -- 右にずれていく
		StartPosition = Vector3.new(0, 25, 58),
	},

	Lanes = {
		{
			BoxCount = 5,
			Sheep = { "choco", "choco", "matcha", "matcha", },  -- 奥から順に
		},
		{
			BoxCount = 5,
			Sheep = { "matcha", "matcha", "choco",  },
		},
		{
			BoxCount = 5,
			Sheep = { "choco", "matcha", "choco",  },
		},
	},

}
