# AWS AI Platform

Plataforma de Inteligencia Artificial y Machine Learning construida exclusivamente sobre servicios nativos de AWS, gestionada mediante Infrastructure as Code (IaC) con AWS CloudFormation.

## Descripcion

20 casos de uso de IA/ML implementados como features independientes, cada uno con su propio stack de CloudFormation, guia Kata paso a paso, y ciclo completo de setup/validacion/teardown.

## Casos de Uso

| # | Feature | Servicios Principales |
|---|---------|----------------------|
| 001 | RAG Assistant | Bedrock, API Gateway, Lambda, OpenSearch, S3 |
| 002 | Ticket Summarization | Bedrock, Lambda, S3, SageMaker |
| 003 | Financial Model Lifecycle | SageMaker, S3, CodePipeline, Bedrock, Lambda |
| 004 | Document Validation RAG | Bedrock, Glue, Lambda, S3 |
| 005 | Multimodal Call Summarization | Transcribe, Comprehend, Bedrock, Lambda, S3 |
| 006 | Model Fallback Architecture | Bedrock, Step Functions, CloudWatch, Lambda |
| 007 | Dynamic Model Routing | Bedrock, AppConfig, CloudWatch, Lambda |
| 008 | Managed Knowledge Base | Bedrock, OpenSearch, S3, Lambda |
| 009 | Wiki Vector Integration | Bedrock, OpenSearch, EventBridge, Lambda |
| 010 | Product Catalog CDC | DynamoDB, Bedrock, OpenSearch, Lambda |
| 011 | Multi-Agent Orchestration | Bedrock, Lambda |
| 012 | ReAct Orchestration | Bedrock, Step Functions, Lambda |
| 013 | Human-in-the-Loop | Bedrock, Step Functions, SNS, Lambda |
| 014 | PII Detection & Masking | Comprehend, Bedrock, Lambda |
| 015 | Security Guardrails | Bedrock, Lambda |
| 016 | WebSocket Streaming | API Gateway, Bedrock, Lambda |
| 017 | Hybrid Search & Reranking | Bedrock, OpenSearch, Lambda |
| 018 | Token Cost Monitoring | Bedrock, CloudWatch, Lambda |
| 019 | Model Evaluation A/B | Bedrock, S3, Lambda |
| 020 | Shadow Deployment | API Gateway, SageMaker, CloudWatch, Lambda |

## Estructura del Proyecto

```
ia-aws/
├── CONSTITUTION.md              # Principios de gobernanza del proyecto
├── PREMISE.md                   # Contexto y alcance
├── PRD.md                       # Documento de requerimientos (entrada)
├── specs/
│   └── NNN-feature-slug/
│       ├── spec.md              # Especificacion funcional
│       ├── plan.md              # Diseno tecnico
│       ├── tasks.md             # Tareas ordenadas por dependencias
│       ├── analysis.md          # Reporte de consistencia
│       ├── research.md          # Decisiones tecnologicas
│       ├── data-model.md        # Mapeo entidad-recurso AWS
│       ├── quickstart.md        # Referencia rapida
│       ├── contracts/           # Contratos API y eventos
│       ├── checklists/          # Checklist de calidad
│       └── tests/features/      # Escenarios BDD (.feature)
└── features/
    └── NNN-feature-slug/
        ├── KATA.md              # Guia paso a paso
        ├── templates/
        │   └── main.yaml        # Stack CloudFormation
        ├── scripts/
        │   ├── deploy.sh        # Provisionar infraestructura
        │   ├── teardown.sh      # Destruir infraestructura
        │   └── validate.sh      # Validacion manual
        └── parameters/
            └── dev.json         # Parametros del stack
```

## Principios del Proyecto

1. **Feature-Driven Development (FDD)** — Cada caso de uso vive en su propia carpeta independiente
2. **Kata-Style** — Instrucciones paso a paso reproducibles por cualquier miembro del equipo
3. **Setup/Teardown** — Ciclo obligatorio: provisionar → validar → destruir. Cero recursos persistentes
4. **IaC-Only** — Toda infraestructura via CloudFormation. Prohibida la creacion manual en consola
5. **Validacion Manual** — Cada feature define escenarios de validacion ejecutados antes del teardown
6. **Disciplina de Fases** — Spec → Plan → Checklist → Tests → Tasks → Implementacion
7. **Reproducibilidad** — Cualquier miembro puede replicar el feature completo desde cero

## Prerequisitos

- AWS CLI v2 configurado con credenciales validas
- Python 3.12+
- cfn-lint (`pip install cfn-lint`)
- Acceso a Amazon Bedrock (modelos habilitados en la region destino)
- Permisos IAM para CloudFormation, Lambda, S3, y los servicios de cada feature

## Uso Rapido

```bash
# 1. Desplegar un feature
bash features/NNN-feature-slug/scripts/deploy.sh

# 2. Validar manualmente (seguir KATA.md)
bash features/NNN-feature-slug/scripts/validate.sh

# 3. Destruir infraestructura (obligatorio)
bash features/NNN-feature-slug/scripts/teardown.sh
```

## Estado del Proyecto

| Fase | Estado |
|------|--------|
| Especificacion (spec.md) | Completa — 20/20 features |
| Diseno tecnico (plan.md) | Completo — 20/20 features |
| Checklist de calidad | Completo — 20/20 features |
| Escenarios BDD (.feature) | Completo — 20/20 features (196 escenarios) |
| Tareas (tasks.md) | Completo — 20/20 features (720 tareas) |
| Analisis de consistencia | Completo — 20/20 features (score: 86/100) |
| Implementacion | Pendiente |

## Tech Stack

- **Runtime**: Python 3.12 (AWS Lambda)
- **IaC**: AWS CloudFormation (YAML)
- **SDK**: boto3
- **Linting**: cfn-lint
- **Testing**: Gherkin BDD (.feature files)
- **AI/ML**: Amazon Bedrock, Amazon SageMaker
