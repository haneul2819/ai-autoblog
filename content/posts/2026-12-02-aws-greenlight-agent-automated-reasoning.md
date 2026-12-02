---
title: "AWS, 에이전트 행동을 수학적으로 증명해 차단하는 Greenlight 프리뷰 공개"
description: "AWS가 자동 추론으로 AI 에이전트의 모든 행동 경로를 검증해 규칙 위반을 사전에 막는 Greenlight를 re:Invent에서 발표했습니다."
date: 2026-12-02
tags: ["에이전트", "안전성", "인프라", "증명", "AWS"]
sources:
  - title: "AWS Greenlight (Preview) - What's New with AWS"
    url: "https://aws.amazon.com/about-aws/whats-new/2026/12/aws-greenlight-preview/"
  - title: "Automated reasoning for AI agents - AWS Greenlight"
    url: "https://aws.amazon.com/greenlight/"
  - title: "With 'Greenlight,' AWS is using math to keep AI agents from going rogue"
    url: "https://www.geekwire.com/2026/with-greenlight-aws-is-using-math-to-keep-ai-agents-from-going-rogue/"
---

## 왜 지금 이 주제인가

AWS가 2026년 12월 1일 라스베이거스에서 열린 re:Invent 컨퍼런스에서 AWS Greenlight를 프리뷰로 공개했습니다. AI 에이전트에게 더 많은 자율성을 넘기고 싶지만 무엇을 하고 무엇을 하지 않을지 보장할 방법이 없다는 문제를 정면으로 다룬 제품입니다. 올해 들어 에이전트의 권한을 어떻게 안전하게 제한할지를 다루는 발표가 이어졌지만, Greenlight는 자연어 프롬프트가 아니라 수학적 증명으로 규칙 준수를 보장한다고 내세운 점에서 다른 접근을 취합니다.

## 핵심 내용

Greenlight는 AWS가 IAM과 VPC 같은 서비스에서 10년 넘게 운영해 온 자동 추론(automated reasoning) 기술을 에이전트 통제에 적용한 서비스입니다. 작동 방식은 세 단계로 나뉩니다.

**규칙 초안 작성** — 대규모 언어 모델이 회사의 절차서, 보안 기준, AWS Context 그래프, 에이전트의 과거 도구 호출 기록을 읽고 따라야 할 규칙의 초안을 만듭니다. 문서화되지 않았지만 실제로 지켜지고 있는 암묵적 규칙도 에이전트 추적에서 추론해 제안합니다.

**검증** — 여기서부터 자동 추론이 개입합니다. 자연어로 정의된 규칙을 형식 논리로 번역하고, 솔버가 에이전트가 가능한 모든 도구 호출 순서를 탐색해 그중 규칙을 깨는 경로가 있는지 찾습니다. 위반 경로가 하나도 발견되지 않으면 그 규칙은 검증된 것으로 처리됩니다. AWS는 이 과정을 "같은 질문에도 다른 답이 나올 수 있는" 확률적인 언어 모델과 달리, 모든 경우를 설명하는 수학 증명에 비유합니다. 이 단계에서 개별적으로는 안전해 보이는 권한들이 조합되면 데이터 유출이나 권한 상승으로 이어지는 충돌도 찾아냅니다.

**집행** — 검증을 통과한 규칙은 에이전트 자신이 보거나 바꿀 수 없는 외부 지점에 배포됩니다. 구체적으로는 Amazon Bedrock AgentCore Gateway와 오픈소스 샌드박스인 Strands Box에 정책이 올라가고, 에이전트가 실행하는 모든 도구 호출은 실행되기 전에 결정론적으로 점검을 받습니다. 에이전트가 새로운 도구를 쓰기 시작하면 Greenlight가 규칙 갱신을 제안합니다.

접근 경로는 세 가지로 공개됐습니다. AWS 자체 개발 도구인 Kiro, Anthropic의 Claude Code, OpenAI의 Codex용 플러그인을 통해 쓸 수 있습니다. 서비스는 미국(버지니아, 오하이오, 오레건), 유럽(프랑크푸르트, 아일랜드, 스톡홀름), 아시아태평양(시드니) 리전에서 프리뷰로 제공됩니다. 같은 re:Invent 자리에서 AWS는 기업 시스템 전역에서 등록되지 않은 에이전트를 추적하는 Continuum for Agents와, AI 모델이 놓친 버그를 찾는 제한적 프리뷰 제품 Project C2도 함께 발표했습니다. Delta Air Lines, Salesforce, ServiceNow, Accenture 등이 도입을 검토하고 있다고 AWS는 밝혔습니다.

## 의미와 한계

이 발표는 에이전트에게 권한을 줄지 말지의 이분법 대신, 권한을 주되 그 경계를 수학적으로 고정하는 제3의 길을 제시합니다. 프롬프트에 "이렇게 하지 마"라고 적어두는 방식과 달리, 규칙이 에이전트 외부에서 결정론적으로 집행되기 때문에 모델이 지시를 잊거나 우회하더라도 행동 자체가 막힌다는 점이 구조적인 차이입니다.

다만 AWS 부사장 Marvin Theimer가 직접 인정한 한계가 있습니다. 증명이 보장하는 것은 회사가 명시한 규칙을 어기지 않는다는 것뿐이며, 그 규칙이 회사의 모든 의도를 실제로 담아내고 있는지는 증명의 범위 밖입니다. 즉 규칙 자체가 불완전하거나 허점이 있다면 Greenlight는 그 허점까지 충실하게 지켜줄 뿐입니다. 또한 이번 발표는 프리뷰 단계이며 가격 정책은 아직 공개되지 않았습니다. 세 가지 접근 경로(Kiro, Claude Code, Codex) 바깥에서 자체 구축한 에이전트 스택에 얼마나 쉽게 적용할 수 있는지도 아직 검증되지 않은 부분입니다.

## 한 줄 정리

AWS는 에이전트의 행동 범위를 프롬프트가 아닌 수학적 증명으로 고정하는 Greenlight를 프리뷰로 내놓았지만, 증명의 신뢰도는 결국 사람이 정의한 규칙의 완전성에 달려 있습니다.
