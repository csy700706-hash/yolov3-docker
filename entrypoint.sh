#!/bin/bash
    
# 1. 입력된 첫 번째 인수가 이미지 URL인지 확인
if [ -z "$1" ]; then
    echo "Usage: docker run <your-docker-id>/yolo <IMAGE_URL>"
    exit 1 
fi
    
IMAGE_URL=$1
IMAGE_FILENAME="input.jpg"
    
# 2. 이미지 URL에서 이미지 다운로드
echo "Downloading image from: $IMAGE_URL"
wget -O "$IMAGE_FILENAME" "$IMAGE_URL"
    
if [ ! -f "$IMAGE_FILENAME" ]; then
    echo "Error: Failed to download image."
    exit 1
fi
    
# 3. Darknet 객체 검출 실행 (이미지 출력 불필요)
echo "Running YOLOv3 detection..."
cd darknet 
./darknet detector test cfg/coco.data cfg/yolov3.cfg ../yolov3.weights ../"$IMAGE_FILENAME" -dont_show
    
# 4. 다운로드된 파일 정리 (선택 사항)
rm ../"$IMAGE_FILENAME"

