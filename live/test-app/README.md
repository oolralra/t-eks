# AWS Load Balancer Controller 테스트

## 배포 순서

1. kubectl 설정
```bash
aws eks update-kubeconfig --region ap-northeast-2 --name <cluster-name>
```

2. 리소스 배포
```bash
kubectl apply -f deployment.yml
kubectl apply -f service.yml
kubectl apply -f ingress.yml
```

3. 상태 확인
```bash
# Pod 확인
kubectl get pods

# Service 확인
kubectl get svc

# Ingress 확인 (ALB 생성 확인)
kubectl get ingress

# ALB 주소 확인
kubectl get ingress nginx-test -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
```

4. 테스트
```bash
# ALB DNS로 접속 (몇 분 소요)
curl http://<alb-dns-name>
```

## 정리
```bash
kubectl delete -f ingress.yml
kubectl delete -f service.yml
kubectl delete -f deployment.yml
```

---

# Secrets Manager + EFS 연동 테스트

## 사전 준비

Terraform addon 모듈이 자동으로 다음을 생성합니다:
- `test-app-sa` ServiceAccount (default 네임스페이스)
- Secrets Manager 접근용 IAM Role (IRSA)

## 배포 순서

```bash
# 1. SecretProviderClass 생성 (Secrets Manager 연동 설정)
kubectl apply -f secret-provider-class.yml

# 2. EFS PVC 생성 (동적 프로비저닝)
kubectl apply -f efs-pvc.yml

# 3. Deployment 배포
kubectl apply -f deployment-with-secrets-efs.yml
```

## 확인

```bash
# Pod 상태 확인
kubectl get pods -l app=nginx-test-full

# PVC 상태 확인 (Bound 상태여야 함)
kubectl get pvc efs-claim

# K8s Secret 동기화 확인
kubectl get secret rds-credentials

# Secret 값 확인
kubectl get secret rds-credentials -o jsonpath='{.data.username}' | base64 -d
kubectl get secret rds-credentials -o jsonpath='{.data.password}' | base64 -d

# Pod 내부에서 확인
kubectl exec -it <pod-name> -- cat /mnt/secrets/db-username
kubectl exec -it <pod-name> -- cat /mnt/secrets/db-password
kubectl exec -it <pod-name> -- env | grep DB_

# EFS 마운트 확인
kubectl exec -it <pod-name> -- ls -la /mnt/efs
kubectl exec -it <pod-name> -- touch /mnt/efs/test.txt
```

## 정리

```bash
kubectl delete -f deployment-with-secrets-efs.yml
kubectl delete -f efs-pvc.yml
kubectl delete -f secret-provider-class.yml
```

## 파일 구조

```
live/test-app/
├── deployment.yml                  # 기본 nginx 배포
├── service.yml                     # NodePort 서비스
├── ingress.yml                     # ALB Ingress
├── secret-provider-class.yml       # Secrets Manager 연동
├── efs-pvc.yml                     # EFS 동적 프로비저닝
├── deployment-with-secrets-efs.yml # Secrets + EFS 통합 예제
└── README.md
```
