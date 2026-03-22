import json
import os
import pymysql

# 환경 변수는 기존과 동일하게 설정
DB_HOST = os.environ['DB_HOST']
DB_NAME = os.environ['DB_NAME']
DB_USER = os.environ['DB_USER']
DB_PASS = os.environ['DB_PASS']

def lambda_handler(event, context):
    conn = None
    try:
        conn = pymysql.connect(
            host=DB_HOST, user=DB_USER, password=DB_PASS, 
            db=DB_NAME, connect_timeout=5
        )
        
        with conn.cursor(pymysql.cursors.DictCursor) as cursor:
            # 최근 기록 20개를 가져오는 쿼리
            sql = "SELECT * FROM motion_logs ORDER BY detected_at DESC LIMIT 20"
            cursor.execute(sql)
            rows = cursor.fetchall()
            
        return {
            'statusCode': 200,
            'headers': {
                'Content-Type': 'application/json',
                'Access-Control-Allow-Origin': '*' # 웹 브라우저 접근 허용
            },
            'body': json.dumps(rows, default=str) # 날짜 포맷팅을 위해 default=str 사용
        }
        
    except Exception as e:
        return {
            'statusCode': 500,
            'body': json.dumps({'error': str(e)})
        }
    finally:
        if conn:
            conn.close()