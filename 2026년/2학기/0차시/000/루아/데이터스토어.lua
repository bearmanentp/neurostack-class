local DataStoreService = game:GetService("DataStoreService")
local hiddenStore = DataStoreService:GetDataStore("HiddenPlayerData")

-- 서버 메모리에만 존재하는 플레이어 데이터 가상 테이블
local sessionData = {}

game.Players.PlayerAdded:Connect(function(player)
    -- 1. 기본 데이터 구조 세팅 (UI 안 뜸)
    sessionData[player.UserId] = {
        stage = 1,
        clearTime = 9999,
        hasKey = false
    }

    -- 2. DB에서 데이터 가져와서 테이블에 덮어쓰기
    local success, savedData = pcall(function()
        return hiddenStore:GetAsync("User_" .. player.UserId)
    end)

    if success and savedData then
        sessionData[player.UserId] = savedData
        print(player.Name .. "님의 숨김 데이터 불러오기 완료!")
    end
end)

game.Players.PlayerRemoving:Connect(function(player)
    -- 3. 퇴장 시 테이블 데이터({stage, clearTime, hasKey})를 통째로 저장
    local playerData = sessionData[player.UserId]
    if playerData then
        pcall(function()
            hiddenStore:SetAsync("User_" .. player.UserId, playerData)
        end)
        sessionData[player.UserId] = nil -- 서버 메모리 정리
    end
end)
