# 2차시: 환경 구축 및 첫 Pod 생성

## 학습 목적
- Kubernetes 환경 구축 방법 학습
- kubectl 명령어 기본 사용방법 이해
- 첫 번째 Pod 생성 실습

## 준비사항
- Docker가 설치되고 실행 중
- kubectl 명령어 설치됨 (Homebrew 등으로 설치됨)
- Minikube 또는 K3s 클러스터 관리 도구

## 실습 실행 방법

### 자동화된 실습 스크립트 사용 (추천)
```bash
# 실행 권한 부여
chmod +x run.sh

# 단계별 실습 자동 실행
./run.sh
```
스크립트는 슬라이드 내용을 참조하여 단계별로 진행되며, 각 단계마다 설명과 명령어가 실행됩니다.

### 수동 실행 방법

### 1. 클러스터 환경 구축
```bash
# Minikube 설치 (한 번만 실행)
brew install minikube

# 클러스터 시작
minikube start

# kubectl 버전 확인
kubectl version --short
```

### 2. 첫 Pod 생성 및 관리
```bash
# Pod 생성
kubectl apply -f pod.yaml

# Pod 목록 확인
kubectl get pods

# Pod 상세 정보 확인
kubectl describe pod first-pod

# Pod 로그 확인
kubectl logs first-pod

# Pod 내부 터미널 접속
kubectl exec -it first-pod -- /bin/sh

# Pod 삭제
kubectl delete pod first-pod
# 또는
kubectl delete -f pod.yaml
```

### 3. 추가 실습
- Pod에 여러 컨테이너 추가
- 리소스 제한 설정
- 환경 변수 설정

### 4. 정리
```bash
# 클러스터 중지
minikube stop

# 클러스터 삭제 (선택 사항)
minikube delete
```

## 주요 개념
- **Pod**: Kubernetes에서 배포 가능한 최소 단위, 하나 이상의 컨테이너 포함
- **kubectl**: Kubernetes 클러스터와 통신하는 CLI 도구
- **minikube**: 로컬에서 Kubernetes를 실행할 수 있는 도구

## 참고자료
- [Kubernetes 공식 문서](https://kubernetes.io/docs/)
- [Minikube 공식 문서](https://minikube.sigs.k8s.io/docs/)
