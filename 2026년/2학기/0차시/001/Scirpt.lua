local HttpService = game:GetService("HttpService")
local SERVER_URL = "http://127.0.0.1:5000"

-- 맵에 있는 문(Part) 가져오기
local door = workspace:FindFirstChild("StageDoor")

-- 0.5초마다 파이썬 서버 상태를 감시하는 무한 루프
while true do
    task.wait(0.5) -- ⚠️ 필수: 없으면 로블록스가 멈춤
    
    -- pcall: 서버가 켜져 있지 않아도 로블록스 에러 방지
    local success, response = pcall(function()
        return HttpService:GetAsync(SERVER_URL .. "/status")
    end)
    
    if success then
        -- JSON 문자열을 루아 테이블 데이터로 변환
        local data = HttpService:JSONDecode(response)
        
        -- 파이썬 서버에서 door_open이 true가 되면 문을 염
        if data.door_open and door then
            door.Transparency = 0.8 -- 투명하게 변경
            door.CanCollide = false  -- 통과할 수 있게 변경
            print("🎉 파이썬 통신 성공: 로블록스 문이 열렸습니다!")
        end
    else
        print("⚠️ 파이썬 서버 연결 대기 중...")
    end
end
