# TramaSul Têxtil – LAB11 Projeto Cloud (DevOps)

One-page da **TramaSul Têxtil** (Case 1 – Têxtil/Vestuário) publicada na AWS com esteira de CI/CD.

## Integrantes
- Gabrielle Aparecida Cascardi Giroldo – RA: 26128308
- Beatriz Campanha Silva – RA: 26128271

## Arquitetura
- **Amazon EC2** (Ubuntu, t3.micro, us-east-1) – servidor que hospeda a página
- **GitHub** – repositório e versionamento do código
- **GitHub Actions** – pipeline de CI/CD (validação, build e deploy)
- **Docker** – imagem com nginx que serve a one-page

## Estrutura
| Caminho | Função |
|---|---|
| `app/index.html` | One-page da TramaSul |
| `Dockerfile` | Imagem Docker da aplicação (nginx) |
| `.dockerignore` | Arquivos ignorados no build da imagem |
| `.github/workflows/ci-cd.yml` | Pipeline de CI/CD (GitHub Actions) |
