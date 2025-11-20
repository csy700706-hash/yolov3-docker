# 1. 베이스 이미지 설정: Ubuntu 20.04 (빌드 및 실행 환경 제공)
FROM ubuntu:20.04

# 환경 변수 설정: apt 설치 시 대화형 모드 방지
ENV DEBIAN_FRONTEND=noninteractive

# 2. 필요한 종속성 설치 (빌드 도구, wget, git, OpenCV 라이브러리)
RUN apt update && \
    apt install -y \
    build-essential \
    gcc \
    g++ \
    make \
    git \
    wget \
    libopencv-dev \
    libsdl2-dev \
    && rm -rf /var/lib/apt/lists/*
    
# 3. Darknet 소스 코드 및 기타 파일 복사
COPY darknet /darknet
COPY yolov3.weights /
COPY entrypoint.sh /

# 4. Darknet 빌드 (컴파일)
WORKDIR /darknet
RUN make

# 5. 실행 파일 권한 부여 및 기본 실행 명령어 설정
WORKDIR /
RUN chmod +x entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]

