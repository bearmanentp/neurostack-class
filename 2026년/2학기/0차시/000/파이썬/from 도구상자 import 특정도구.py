# "도구 상자 전체는 필요 없고, 내가 쓸 '특정 도구'만 쏙 꺼내와!"
# 상자 전체를 들고 오지 않고 필요한 기능만 직접 가져옵니다. 상자 이름 없이 도구 이름만 바로 사용할 수 있어 코드가 깔끔해집니다.

from datetime import datetime  # datetime 상자에서 datetime 기능만 꺼내옴

# 사용법: 상자 이름 없이 바로 사용
print(datetime.now())  # 현재 시간 출력
