import json
import os
import pymysql
import urllib.parse

# 환경 변수 로드
DB_HOST = os.environ['DB_HOST']
DB_NAME = os.environ['DB_NAME']
DB_USER = os.environ['DB_USER']
DB_PASS = os.environ['DB_PASS']

def lambda_handler(event, context):
    # 1. S3 이벤트에서 파일 정보 추출
    bucket = event['Records'][0]['s3']['bucket']['name']
    key = urllib.parse.unquote_plus(event['Records'][0]['s3']['object']['key'], encoding='utf-8')
    s3_url = f"https://{bucket}.s3.ap-northeast-2.amazonaws.com/{key}"

    conn = None
    try:
        # 2. RDS 접속
        conn = pymysql.connect(
            host=DB_HOST, user=DB_USER, password=DB_PASS, 
            db=DB_NAME, connect_timeout=5
        )
        
        with conn.cursor() as cursor:
            # 3. 데이터 삽입
            sql = "INSERT INTO motion_logs (file_name, s3_url) VALUES (%s, %s)"
            cursor.execute(sql, (key, s3_url))
            
        conn.commit()
        print(f"✅ DB 기록 성공: {key}")
        
    except Exception as e:
        print(f"❌ 에러 발생: {e}")
        raise e
        
    finally:
        if conn:
            conn.close()

    return {'statusCode': 200, 'body': json.dumps('Success')}