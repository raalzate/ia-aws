# AWS AI Platform Premise

## What

A cloud-native Artificial Intelligence and Machine Learning platform built exclusively on AWS native services, managed entirely through Infrastructure as Code (IaC) using AWS CloudFormation. The platform implements 20 use cases ranging from RAG assistants to multi-agent orchestration, model lifecycle management, real-time streaming, security guardrails, and cost monitoring — all deployed as reproducible, version-controlled CloudFormation stacks.

## Who

- **ML Engineers and Data Scientists** building and operating AI/ML models on AWS (SageMaker, Bedrock).
- **Backend Developers** integrating generative AI capabilities into applications via APIs.
- **Platform/DevOps Engineers** managing infrastructure-as-code deployments and CI/CD pipelines.
- **Business Analysts and Support Teams** consuming AI-powered tools (e.g., ticket summarization, document Q&A).
- **Security and Compliance Officers** overseeing PII protection, guardrails, and audit trails.

## Why

Enterprises need to leverage large language models (LLMs) and ML capabilities on private/corporate data without sacrificing governance, reproducibility, or security. Manual AWS console deployments lead to configuration drift, compliance gaps, and unrepeatable environments. This platform solves that by enforcing IaC-only provisioning, embedding security controls (guardrails, PII masking, HITL), and providing a battle-tested library of AI integration patterns — enabling teams to deliver AI features faster while maintaining auditability and cost control.

## Domain

**Business Domain**: Enterprise AI/ML platform engineering, Generative AI integration, Cloud infrastructure governance.

**Key Terms**:
- **RAG (Retrieval-Augmented Generation)**: Technique for grounding LLM responses in private corporate data via vector search.
- **Embeddings**: Numerical vector representations of text capturing semantic meaning.
- **Fine-Tuning**: Adapting a pre-trained model with domain-specific data (e.g., financial terminology).
- **Chunking**: Splitting large documents into smaller fragments for vector indexing.
- **Prompt Engineering**: Crafting optimized inputs to improve LLM output quality.
- **Hallucination**: LLM-generated content that is plausible but factually incorrect.
- **Token**: Basic text processing unit (~0.75 words), the billing unit for LLM APIs.
- **Guardrails**: Pre/post-inference filters blocking malicious prompts and denied topics.
- **HITL (Human-in-the-Loop)**: Manual review gate inserted into automated AI workflows for high-stakes decisions.
- **Shadow Mode**: Running a new model on mirrored production traffic without affecting users.

## Scope

**In Scope**:
- AWS-native services only: Amazon Bedrock, SageMaker, Lambda, API Gateway, S3, DynamoDB, RDS, CloudWatch, IAM, Step Functions, OpenSearch, Transcribe, Comprehend, Glue, AppConfig, EventBridge, SNS, CodePipeline.
- All infrastructure provisioned exclusively via AWS CloudFormation stacks (IaC-only policy).
- 20 defined use cases covering: RAG assistant, ticket summarization, financial model lifecycle, document validation, multimodal call summarization, fallback architecture, A/B routing, managed knowledge bases, wiki integration, product catalog CDC, multi-agent orchestration, ReAct orchestration, HITL flows, PII masking, security guardrails, WebSocket streaming, hybrid search, token cost monitoring, model evaluation, and shadow deployments.

**Out of Scope**:
- Manual resource creation via AWS Console (prohibited except for approved exceptions).
- Non-AWS cloud providers or hybrid multi-cloud deployments.
- End-user frontend applications (the platform exposes APIs, not UIs).
- Model training from scratch (fine-tuning on existing foundation models is in scope).
