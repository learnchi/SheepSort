-- ServerStorage/StageDefinitions/Stage1 (ModuleScript)
return {
	StageNumber = 1,
	DisplayName = "ステージ 1",

	Layout = {
		DefaultBoxCount = 5,
		LaneShift = Vector3.new(8, 0, 0),    -- 右にずれていく
		StartPosition = Vector3.new(0, 25, 58),
	},

	Lanes = {
		{
			BoxCount = 5,
            Sheep = { "mint", "mint", "vanilla", "vanilla", },  -- 奥から順に
		},
		{
			BoxCount = 5,
            Sheep = { "vanilla", "vanilla", "mint",  },
		},
		{
			BoxCount = 5,
            Sheep = { "mint", "vanilla", "mint",  },
		},
	},

}
