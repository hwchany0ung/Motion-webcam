# Edge-to-Cloud 웹캠 보안 모니터링 시스템

> Linux 엣지 디바이스에서 실시간 움직임을 감지하고, AWS 클라우드로 자동 전송·저장·조회하는 보안 모니터링 파이프라인

---

## 시스템 아키텍처

```
[IP 카메라] → [Linux Edge (Docker)]
                    │  움직임 감지 (OpenCV 차분법)
                    ↓
              [AWS S3 버킷]
                    │  S3 이벤트 트리거
                    ↓
           [Lambda: S3ImageAnalyzer]
                    │  메타데이터 저장
                    ↓
              [AWS RDS MySQL]
                    │  API Gateway GET 요청
                    ↓
         [Lambda: Read-DB → Web Dashboard]
```

---

## 주요 기능

- **실시간 움직임 감지** : OpenCV 프레임 차분법으로 모션 이벤트 감지 (임계값 5000px)
- **자동 S3 업로드** : 감지 즉시 스냅샷을 AWS S3에 업로드
- **서버리스 처리** : S3 이벤트 → Lambda → RDS 파이프라인으로 완전 서버리스
- **웹 대시보드** : Cognito 인증 + API Gateway 기반 실시간 로그 조회
- **IaC 배포** : Terraform으로 AWS 인프라 전체 코드화

---

## 기술 스택

| 구분 | 기술 |
|------|------|
| Edge | Python, OpenCV, Docker |
| Cloud Compute | AWS Lambda (Python 3.12) |
| Storage | AWS S3 |
| Database | AWS RDS MySQL 8.0 |
| API | AWS API Gateway |
| Auth | AWS Cognito |
| IaC | Terraform |
| Web | HTML, Bootstrap 5 |

---

## 디렉토리 구조

```
edge-to-cloud-webcam/
├── docker/
│   ├── capture.py          # 엣지 디바이스 모션 감지 메인 스크립트
│   ├── Dockerfile          # 컨테이너 빌드 설정
│   ├── docker-compose.yml  # 서비스 실행 설정
│   ├── requirements.txt    # Python 의존성
│   └── .env.example        # 환경 변수 예시
├── lambda/
│   ├── s3_image_analyzer.py  # S3 업로드 트리거 → RDS 저장 Lambda
│   └── read_db.py            # RDS 조회 → API 응답 Lambda
├── terraform/
│   ├── edge-cam.tf           # 전체 AWS 인프라 코드 (S3, RDS, Lambda, VPC 등)
│   ├── variables.tf          # 변수 선언
│   └── terraform.tfvars.example  # 변수 값 예시
├── web/
│   └── index.html          # 모니터링 대시보드 (S3 정적 호스팅)
├── db/
│   └── backup.sql          # RDS 테이블 스키마 및 샘플 데이터
└── README.md
```

---

## 실행 방법

### 1. 사전 준비

- AWS CLI 설정 완료 (`aws configure`)
- Docker 및 Docker Compose 설치
- Terraform 설치

### 2. AWS 인프라 배포 (Terraform)

```bash
cd terraform

# 변수 파일 생성
cp terraform.tfvars.example terraform.tfvars
# terraform.tfvars 에서 db_password 설정

terraform init
terraform apply
```

### 3. 엣지 디바이스 실행 (Docker)

```bash
cd docker

# 환경 변수 파일 생성
cp .env.example .env
# .env 파일에서 실제 값 입력

docker compose up -d
```

### 4. 웹 대시보드 접속

- Terraform 배포 후 생성된 S3 정적 호스팅 URL로 접속
- AWS Cognito 로그인 후 모션 로그 조회 가능

---

## 환경 변수

### Docker (`docker/.env`)

| 변수명 | 설명 |
|--------|------|
| `CAMERA_IP` | IP 카메라 주소 |
| `S3_BUCKET_NAME` | 모션 이미지 저장 S3 버킷명 |
| `AWS_ACCESS_KEY_ID` | AWS IAM 액세스 키 |
| `AWS_SECRET_ACCESS_KEY` | AWS IAM 시크릿 키 |

### Terraform (`terraform/terraform.tfvars`)

| 변수명 | 설명 |
|--------|------|
| `db_password` | RDS MySQL 관리자 비밀번호 |

---

## 보안 고려사항

- AWS 자격증명은 `.env` 파일로 관리하며 절대 커밋하지 않습니다.
- DB 비밀번호는 `terraform.tfvars`로 분리 관리합니다.
- 웹 대시보드는 AWS Cognito 인증을 통해 접근을 제한합니다.
- XSS 방어를 위해 HTML 출력 시 `escapeHTML()` 함수를 적용합니다.

---

## 라이선스

This project is for educational/portfolio purposes.
