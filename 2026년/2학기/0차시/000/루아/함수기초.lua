-- 함수 정의 (local 과 end 필수!)
local function add(a, b)
    local result = a + b
    return result -- 결과값 내뱉기
end

-- 함수 사용(호출)
local answer = add(3, 5)
print(answer) -- 출력: 8
