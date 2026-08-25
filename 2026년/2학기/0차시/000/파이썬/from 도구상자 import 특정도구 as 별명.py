# "특정 도구만 가져오는데, 그 도구 이름도 내 마음대로 바꿔서 쓸게!"
# 필요한 기능만 가져오면서 동시에 줄임말까지 붙여주는 종합 형태입니다.

from time import sleep as wait  # time 상자의 sleep 기능을 가져와서 wait 라고 부름

# 사용법: 내가 새로 만든 별명으로 바로 사용
print("1초 대기 시작...")
wait(1)  # sleep(1) 대신 wait(1)로 실행
print("대기 완료!")
