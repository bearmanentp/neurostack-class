local DataStoreService = game:GetService("DataStoreService")
local scoreStore = DataStoreService:GetDataStore("PublicScoreData")

game.Players.PlayerAdded:Connect(function(player)
    -- ⚠️ 폴더 이름이 반드시 "leaderstats"여야 로블록스가 우측 상단 UI를 생성합니다.
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    -- 랭킹판에 보여줄 항목 생성
    local clearTime = Instance.new("IntValue")
    clearTime.Name = "ClearTime"
    clearTime.Value = 9999
    clearTime.Parent = leaderstats

    -- DB에서 이전 데이터 불러오기
    local success, savedTime = pcall(function()
        return scoreStore:GetAsync("User_" .. player.UserId)
    end)
    
    if success and savedTime then
        clearTime.Value = savedTime
    end
end)

game.Players.PlayerRemoving:Connect(function(player)
    -- 퇴장 시 리더보드 값 DB에 저장
    pcall(function()
        scoreStore:SetAsync("User_" .. player.UserId, player.leaderstats.ClearTime.Value)
    end)
end)
