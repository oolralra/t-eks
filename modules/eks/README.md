# EKS 클러스터 구성

이 Terraform 코드는 AWS EKS 클러스터를 외부에서 접근 가능하도록 구성합니다.

## 구성 요소

### 네트워크 인프라
- **VPC**: 10.20.0.0/16 CIDR 블록
- **퍼블릭 서브넷**: 2개 (10.20.1.0/24, 10.20.2.0/24)
- **프라이빗 서브넷**: 2개 (10.20.10.0/24, 10.20.11.0/24)
- **NAT 게이트웨이**: 각 AZ에 하나씩 2개
- **인터넷 게이트웨이**: 퍼블릭 액세스용

### EKS 클러스터
- **클러스터 이름**: my-eks-cluster
- **Kubernetes 버전**: 1.34
- **인증 모드**: API_AND_CONFIG_MAP
- **노드 그룹**: t3.small 인스턴스
  - 최소: 1개 노드
  - 최대: 4개 노드
  - 원하는 수: 1개 노드

### IAM 구성
- **클러스터 관리자**: oolralra 사용자
- **권한**: 
  - EKS Access Entry (API 기반)
  - AmazonEKSClusterAdminPolicy
  - aws-auth ConfigMap (system:masters)

## 배포 방법

1. **사전 요구사항**
   ```bash
   # AWS CLI 설치 및 구성
   aws configure
   
   # Terraform 설치
   # kubectl 설치
   ```

2. **Terraform 초기화**
   ```bash
   terraform init
   ```

3. **배포 계획 확인**
   ```bash
   terraform plan
   ```

4. **인프라 배포**
   ```bash
   terraform apply
   ```

5. **kubectl 구성 (자동)**
   - Terraform이 자동으로 kubeconfig를 업데이트합니다
   - 수동 설정이 필요한 경우:
   ```bash
   aws eks update-kubeconfig --region ap-northeast-2 --name my-eks-cluster
   ```

## 외부 접근 설정

### kubectl 구성 (외부 환경)
```bash
# 기존 oolralra 사용자의 액세스 키로 AWS CLI 구성
aws configure --profile oolralra
# 기존에 가지고 있는 Access Key ID와 Secret Access Key 사용
# Region: ap-northeast-2

# kubectl 구성
aws eks update-kubeconfig --region ap-northeast-2 --name my-eks-cluster --profile oolralra

# 클러스터 접근 테스트
kubectl get nodes
kubectl get pods -A
```

## 파일 구조

```
.
├── 01-variables.tf              # 변수 정의
├── 02-main.tf                   # Provider 설정
├── 03-vpc.tf                    # VPC 및 네트워크 리소스
├── 04-iam.tf                    # IAM 역할 및 정책
├── 05-eks.tf                    # EKS 클러스터 및 노드 그룹
├── 06-kubeconfig-setup.tf       # Kubeconfig 자동 설정
├── outputs.tf                   # 출력 값
└── README.md                    # 이 파일
```

## 정리

```bash
# 인프라 삭제
terraform destroy
```

## 주의사항

- IAM 사용자의 액세스 키는 안전하게 보관하세요
- 프로덕션 환경에서는 보안 그룹 규칙을 더 제한적으로 설정하세요
- 사용하지 않는 리소스는 정리하세요

## 트러블슈팅

### kubectl 접근이 안 되는 경우
```bash
# kubeconfig 재설정
aws eks update-kubeconfig --region ap-northeast-2 --name my-eks-cluster

# IAM 사용자 권한 확인
aws sts get-caller-identity

# EKS Access Entry 확인
aws eks list-access-entries --cluster-name my-eks-cluster --region ap-northeast-2
```

## 추가 구성 요소 설치 (선택사항)

### AWS Load Balancer Controller
```bash
# Helm으로 설치
helm repo add eks https://aws.github.io/eks-charts
helm install aws-load-balancer-controller eks/aws-load-balancer-controller \
  -n kube-system \
  --set clusterName=my-eks-cluster \
  --set serviceAccount.create=true \
  --set serviceAccount.name=aws-load-balancer-controller
```

### ArgoCD
```bash
# Helm으로 설치
helm repo add argo https://argoproj.github.io/argo-helm
helm install argocd argo/argo-cd -n argocd --create-namespace

# 초기 비밀번호 확인
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d
```
