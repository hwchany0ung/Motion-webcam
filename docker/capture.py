import cv2
import boto3
import os
import time
import threading
from datetime import datetime

# 1. 설정 로드
CAMERA_IP = os.getenv('CAMERA_IP', '10.118.9.119')
S3_BUCKET = os.getenv('S3_BUCKET_NAME')
# SAA 자격 증명: 리전 명시적 선언
s3_client = boto3.client('s3', region_name='ap-northeast-2')

class VideoStream:
    def __init__(self, src):
        self.cap = cv2.VideoCapture(src)
        self.ret, self.frame = self.cap.read()
        self.stopped = False

    def start(self):
        threading.Thread(target=self.update, args=(), daemon=True).start()
        return self

    def update(self):
        while not self.stopped:
            self.ret, self.frame = self.cap.read()

    def read(self):
        return self.ret, self.frame

def run_edge_system():
    # 2. 실시간 스트리밍 시작
    vs = VideoStream(f"http://{CAMERA_IP}:8080/video").start()
    time.sleep(2.0)
    
    ret, frame1 = vs.read()
    print(f"✅ 실시간 에지 시스템 가동 중: {CAMERA_IP}")

    while True:
        ret, frame2 = vs.read()
        if not ret: continue

        # 3. 움직임 분석 (차분법)
        diff = cv2.absdiff(frame1, frame2)
        gray = cv2.cvtColor(diff, cv2.COLOR_BGR2GRAY)
        motion_value = cv2.countNonZero(cv2.threshold(gray, 25, 255, cv2.THRESH_BINARY)[1])

        # 디버그 로그 제거, 5000 이상의 움직임에만 반응
        if motion_value > 5000:
            filename = f"motion_{datetime.now().strftime('%H%M%S')}.jpg"
            cv2.imwrite(filename, frame2)
            try:
                # S3 업로드 실행
                s3_client.upload_file(filename, S3_BUCKET, filename)
                print(f"📤 전송 성공: {filename} (Value: {motion_value})")
                os.remove(filename)
            except Exception as e:
                print(f"❌ 전송 오류: {e}")

        frame1 = frame2
        time.sleep(0.05)

if __name__ == "__main__":
    run_edge_system()
