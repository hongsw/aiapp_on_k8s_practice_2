#!/bin/bash

echo "=== 2차시: 환경 구축 및 첫 Pod 생성 실습 스크립트 ==="
echo "슬라이드 내용을 기반으로 단계별 실행합니다."
echo

echo "Step 1: Minikube 클러스터 시작"
echo "슬라이드 2-3 참고: Kubernetes 환경 구축"

# Minikube 설치 확인
if ! command -v minikube &> /dev/null; then
    echo "⚠️  minikube 명령어가 설치되어 있지 않습니다."
    echo "   설치를 위해 다음 명령어를 실행하세요:"
    echo "   brew install minikube"
    echo "   스크립트 실행을 건너뜁니다."
    echo
else
    echo "Minikube 설치 확인됨"
    minikube start
    echo "Minikube 시작 완료"
    echo
fi

echo "Step 2: kubectl 버전 확인"
echo "슬라이드 4 참고: kubectl 명령어 확인"
kubectl version | grep -E "(Client|Server)" | head -2
echo

# 클러스터 연결 상태 체크
kubectl cluster-info &>/dev/null
if [ $? -eq 0 ]; then
    CLUSTER_UP=1
    echo "클러스터 연결 상태: 정상"
else
    CLUSTER_UP=0
    echo "클러스터 연결 상태: 미연결 (명령어는 시뮬레이션 표시)"
fi
echo

echo "Step 3: 첫 Pod 생성"
echo "슬라이드 5-6 참고: Pod 생성"
if [ $CLUSTER_UP -eq 1 ]; then
    kubectl apply -f nginx-pod.yaml --validate=false
    echo "Pod 생성 명령어 실행됨"
else
    echo "kubectl apply -f nginx-pod.yaml --validate=false  # 클러스터 미 연결로 시뮬레이션"
    echo "Pod 생성 명령어 시뮬레이션 완료"
fi
echo

echo "Step 4: Pod 상태 확인"
echo "슬라이드 6 참고: Pod 상태 관찰"
if [ $CLUSTER_UP -eq 1 ]; then
    kubectl get pods
    kubectl describe pod nginx-pod
else
    echo "kubectl get pods  # 시뮬레이션: Pod 목록 표시"
    echo "kubectl describe pod nginx-pod  # 시뮬레이션: Pod 상세 정보"
fi
echo

echo "Step 5: Pod 로그 확인"
echo "슬라이드 7 참고: 애플리케이션 로그 확인"
if [ $CLUSTER_UP -eq 1 ]; then
    kubectl logs nginx-pod
else
    echo "kubectl logs nginx-pod  # 시뮬레이션: 애플리케이션 로그"
fi
echo

echo "Step 6: Pod 내부 터미널 접속"
echo "슬라이드 8 참고: 컨테이너 내부 조작"
if [ $CLUSTER_UP -eq 1 ]; then
    echo "다음 명령어로 들어감: kubectl exec -it nginx-pod -- /bin/sh"
    kubectl exec -it nginx-pod -- echo "컨테이너 내부에서 실행됨"
else
    echo "kubectl exec -it nginx-pod -- /bin/sh  # 시뮬레이션: 컨테이너 터미널 접속"
fi
echo

echo "Step 7: 환경 정보 확인"
echo "슬라이드 3 참고: 클러스터 정보"
if [ $CLUSTER_UP -eq 1 ]; then
    kubectl cluster-info
    kubectl get nodes
else
    echo "kubectl cluster-info  # 시뮬레이션: 클러스터 정보"
    echo "kubectl get nodes  # 시뮬레이션: 노드 목록"
fi
echo

echo "=== 실습 완료 ==="
echo "다음 정리 명령어:"
echo "kubectl delete pod nginx-pod"
echo "minikube stop"
echo "스크립트 종료"
