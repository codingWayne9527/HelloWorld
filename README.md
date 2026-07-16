# JavaQuiz

## 概述

JavaQuiz 是一個以 Spring Boot 實作的題庫／測驗服務。應用使用 Thymeleaf 提供頁面、PostgreSQL 保存資料，並透過 Actuator 與 Micrometer 暴露健康狀態及 Prometheus metrics。

## Runtime contract

| 項目 | 設定 |
| --- | --- |
| Java | 21 |
| Spring Boot | 3.5.3 |
| HTTP port | 8080 |
| Database | PostgreSQL，Kubernetes 內使用 `postgres:5432/quiz` |
| Health endpoints | `/actuator/health/liveness`、`/actuator/health/readiness` |
| Metrics | `/actuator/prometheus` |

Kubernetes workload 的 resource name 為 `javaquiz`；由 GitOps Application 的 Helm release name 決定。

## 本機執行

先準備可連線的 PostgreSQL，再執行：

```bash
mvn spring-boot:run
```

資料庫連線與 Actuator 設定在 `src/main/resources/application.yml`。本機環境如需不同資料庫，請以環境變數或本機設定覆寫，不要直接把開發密碼提交回 repository。

## 建置

```bash
mvn -B clean verify
```

Pipeline 使用的產物為：

```text
target/java-0.0.1-SNAPSHOT.jar
```

`target/` 是建置產物，不應提交。

## Container 與交付流程

Dockerfile 使用已 pin 的 runtime base image：

```text
harbor.wayne.com/apps/java-base:21-202607
```

CI/CD 行為如下：

1. `dev` branch build、test，並推送 `harbor.wayne.com/containers/helloworld:<build-number>`。
2. 成功後只更新 deployment-config 的 dev `90-image.yaml`。
3. `dev -> main` merge commit 會使用同一個已驗證 image tag 更新 prod `90-image.yaml`。
4. Argo CD 讀取 deployment-config 的 commit 並同步叢集。

Pipeline entry point 在 `azure-pipelines.yml`；共用流程與參數定義位於 Pipeline-templates repository。
