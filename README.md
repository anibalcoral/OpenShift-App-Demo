# OpenShift App Demo - Aplicação WEB

Aplicação WEB de exemplo executando no OpenShift com Apache HTTPD.

## Descrição

Esta aplicação demonstra um deploy básico no OpenShift com:

- **2 réplicas (pods)** rodando Apache HTTPD
- **ConfigMap** com template HTML que exibe o nome do pod em execução
- **Service** para balanceamento interno
- **Route** para acesso externo

## Estrutura

```
manifests/
├── 01-namespace.yaml     # Namespace/Project aplicacao-web
├── 02-configmap.yaml     # Template HTML com placeholder do pod name
├── 03-deployment.yaml    # Deployment com 2 réplicas
├── 04-service.yaml       # Service ClusterIP na porta 8080
└── 05-route.yaml         # Route para acesso externo
```

## Deploy

```bash
oc apply -f manifests/
```

## Acesso

Após o deploy, obtenha a URL da rota:

```bash
oc get route aplicacao-web -n aplicacao-web -o jsonpath='{.spec.host}'
```

## Remoção

```bash
oc delete -f manifests/
```
