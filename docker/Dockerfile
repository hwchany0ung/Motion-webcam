# 1. 가벼운 Python 이미지 사용
FROM python:3.11-slim

# 2. OpenCV 구동을 위한 최소 리눅스 라이브러리 설치
RUN apt-get update && apt-get install -y \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# 3. 작업 디렉토리 설정
WORKDIR /app

# 4. 의존성 파일 복사 및 설치
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 5. 소스 코드 복사
COPY capture.py .

# 6. 실행 명령어 (카메라 권한 필요)
CMD ["python", "capture.py"]
