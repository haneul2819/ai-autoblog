---
title: "아마존, 중국 모델 규제 불확실성 속 오픈웨이트 코딩 모델 Ergo 공개"
description: "아마존이 re:Invent에서 1.1조 파라미터 오픈웨이트 모델 Ergo 1.0을 선보였습니다. 중국산 오픈 모델 접근 제한 우려가 공개 배경으로 꼽힙니다."
date: 2026-12-02
tags: ["AWS", "오픈웨이트", "MoE", "벤치마크", "추론비용"]
sources:
  - title: "Amazon releases its first open-weight model, Ergo, to protect enterprise 'exhaust'"
    url: "https://techcrunch.com/2026/12/01/amazon-releases-its-first-open-weight-model-ergo-to-protect-enterprise-exhaust/"
  - title: "Amazon Ergo-1.0 - Amazon Bedrock"
    url: "https://docs.aws.amazon.com/bedrock/latest/userguide/model-card-amazon-ergo-1-0.html"
  - title: "Amazon releases open-weight AI model as potential China crackdown looms"
    url: "https://www.cnbc.com/2026/12/01/aws-ergo-open-weight-ai-model.html"
  - title: "Ergo-1.0 announcement"
    url: "https://www.aboutamazon.com/amazon-ergo"
---

## 왜 지금 이 주제인가

아마존이 12월 1일 AWS re:Invent에서 자체 개발한 첫 오픈웨이트 모델 Ergo 1.0을 공개했습니다. 소프트웨어 엔지니어링과 에이전트 작업에 맞춘 1.1조 파라미터 모델입니다. 공개 배경이 눈에 띕니다. AWS 고위 임원은 고객들이 Kimi나 GLM 같은 중국산 오픈 모델에 대한 미국 정부의 접근 제한 가능성을 우려해 미국산 대안을 찾고 있다고 설명했습니다. 모델 성능 경쟁에 지정학적 불확실성이라는 변수가 더해진 사례입니다.

## 핵심 내용

Ergo-1.0은 전문가 혼합(mixture-of-experts) 구조의 트랜스포머로, 전체 파라미터는 1.1조 개지만 토큰마다 실제로 쓰이는 활성 파라미터는 550억 개입니다. 컨텍스트 윈도우는 100만 토큰, 최대 출력은 12만8000토큰이며 지식 컷오프는 2026년 5월입니다. Amazon Bedrock에서 모델을 내릴 때는 최소 45일 전에 종료를 공지한다는 수명 정책도 함께 공개됐습니다.

가중치가 공개돼 있어 Hugging Face의 Amazon-FMR 계정에서 내려받아 자체 인프라에서 돌리거나 SGLang, vLLM 같은 서빙 도구로 배포할 수 있습니다. Amazon Bedrock을 통해 쓸 수도 있는데, 이 경우 표준 모드에서 초당 400토큰 이상, 터보 모드에서는 초당 2200토큰까지 생성합니다. 가격은 입력 100만 토큰당 1달러, 출력 100만 토큰당 3달러입니다(글로벌 크로스리전 기준이며, 미국 리전 전용 경로는 각각 1.10달러와 3.30달러). Bedrock에서는 제로 데이터 리텐션과 제로 운영자 접근 정책이 함께 적용돼, 입력한 데이터가 모델 재학습이나 운영자의 열람에 쓰이지 않는다고 설명합니다.

Ergo는 소프트웨어 엔지니어링과 에이전트 워크플로를 겨냥해 설계됐습니다. 에이전트가 문제를 계획하고 도구를 호출하고 결과를 스스로 점검하는 장기 작업에 맞춰졌다는 설명입니다. Claude Code(LiteLLM 프록시 경유), Codex, Kiro, OpenCode 같은 코딩 에이전트 하니스와 바로 연동되며, API 호출 시 추론 강도(reasoning_effort)를 낮음부터 최고 단계까지 선택할 수 있습니다.

아마존이 공개한 벤치마크에 따르면 Ergo는 실제 코드베이스의 버그 수정 능력을 재는 DeepSWE에서 74.2%, 에이전트의 자동화 작업 수행 능력을 재는 AutomationBench-AA에서 70.0%로 각각 2위를 기록했고, 미국산 오픈웨이트 모델 중에서는 7개 코딩 벤치마크 전부에서 1위를 차지했습니다. 비교 대상에는 중국 모델인 Moonshot AI의 Kimi K3.1 Pro와 Zhipu의 GLM 5.3이 포함됐는데, 아마존은 Ergo가 Kimi K3.1 Pro보다 50% 빠르면서 비용은 약 10% 낮다고 밝혔습니다.

## 의미와 한계

아마존은 이번 모델을 소매·반도체 설계 등 자사 내부 사업에서 검증했다고 소개했지만, 공개 배경에는 기술 경쟁 외의 요인도 있습니다. AWS 고위 임원 Peter DeSantis는 고객들이 중국산 오픈 모델에 대한 접근이 3~6개월 안에 막힐 가능성을 우려하고 있다고 말했습니다. 실제로 미국 상무부는 지난 7월 중국 AI 연구소를 수출 통제 대상 명단에 올리는 방안을 검토했고, 트럼프 행정부는 11월에도 기업이 중국산 AI 모델 사용 여부를 웹사이트에 공시하도록 하는 방안을 논의했습니다. 미국산 오픈웨이트 모델을 내놓는 것은 이런 규제 불확실성 속에서 기업 고객을 자사 생태계에 붙잡아 두려는 포석으로 읽힙니다. 그동안 타사 모델을 서빙만 해 온 아마존이 직접 만든 모델을 처음 내놓았다는 점도 전략 변화로 볼 만합니다.

다만 이것이 범용 모델은 아닙니다. Ergo는 텍스트 입출력만 지원하고 소프트웨어 엔지니어링·에이전트 용도에 특화돼 있어, 멀티모달이나 일반 대화 성능은 공개되지 않았습니다. 벤치마크 비교도 아마존이 직접 고른 지표 위에서 나온 결과라 독립적인 재현 검증은 아직 없습니다. 가중치가 공개됐다는 사실이 곧 투명성을 뜻하지는 않으며, 학습 데이터 구성이나 안전성 평가 결과는 함께 공개되지 않았습니다.

## 한 줄 정리

아마존이 중국산 오픈 모델 접근 제한 우려를 배경으로, 자체 개발한 1.1조 파라미터 코딩 전용 오픈웨이트 모델 Ergo 1.0을 내놓았습니다.
