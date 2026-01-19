# AWS Load Balancer Controller 테스트

## 배포 순서

1. kubectl 설정
```bash
aws eks update-kubeconfig --region ap-northeast-2 --name <cluster-name>
```

2. 리소스 배포
```bash
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl apply -f ingress.yaml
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
kubectl delete -f ingress.yaml
kubectl delete -f service.yaml
kubectl delete -f deployment.yaml
```
