from flask import Flask, jsonify, request

app = Flask(__name__)

# 게임 상태를 저장하는 변수 (문이 열렸는지 여부)
game_status = {"door_open": False}


# 1. 로블록스가 0.5초마다 접속해서 문 상태를 확인하는 주소
@app.route("/status", methods=["GET"])
def check_status():
    return jsonify(game_status)


# 2. 부원들이 암호를 테스트하거나 신호를 보낼 때 쓰는 주소
@app.route("/solve", methods=["POST"])
def solve_cipher():
    try:
        data = request.json
        user_code = data.get("code", "").strip()

        # 암호 검증 logic (1차시는 단순 문자열 비교)
        if user_code == "SECRET123":
            game_status["door_open"] = True
            return jsonify(
                {
                    "result": "success",
                    "message": "정답! 로블록스 문이 열렸습니다.",
                }
            )
        else:
            return jsonify(
                {"result": "fail", "message": "오답입니다. 다시 시도하세요."}
            )
    except Exception as e:
        # 에러가 나도 서버가 꺼지지 않게 방어
        return jsonify({"result": "error", "message": f"잘못된 요청: {str(e)}"})


if __name__ == "__main__":
    # 127.0.0.1 (내 PC 내부 통신용) 5000번 포트로 서버 실행
    app.run(host="127.0.0.1", port=5000)
