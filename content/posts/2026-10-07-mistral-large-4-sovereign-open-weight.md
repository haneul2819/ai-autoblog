---
title: "Mistral, 1조 파라미터 오픈웨이트 모델 Large 4 프리뷰 공개"
description: "프랑스 Mistral AI가 유럽 자체 데이터센터에서 학습한 1조 파라미터 모델을 내놓으며 주권 AI 경쟁에 뛰어들었습니다."
date: 2026-10-07
tags: ["오픈웨이트", "MoE", "벤치마크", "Mistral", "오픈소스"]
sources:
  - title: "Introducing Mistral Large 4"
    url: "https://mistral.ai/news/mistral-large-4/"
  - title: "Mistral debuts Large 4 'Le Chonk', a 1-trillion parameter text output model with high benchmarks planned for open weights release"
    url: "https://venturebeat.com/technology/mistral-debuts-large-4-le-chonk-a-1-trillion-parameter-text-output-model-with-high-benchmarks-planned-for-open-weights-release"
---

## 왜 지금 이 주제인가

프랑스 Mistral AI가 10월 6일 코드네임 "Le Chonk"로 불리는 신모델 Mistral Large 4의 프리뷰를 공개했습니다. 총 파라미터 1조 개 규모의 모델을 유럽 기업이 자체 데이터센터에서 학습해 내놓은 것은 이번이 처음입니다. 오픈웨이트 최상위권을 미국과 중국 랩들이 다투는 동안 유럽발 모델이 같은 체급으로 이름을 올렸다는 점에서 주목할 만합니다.

## 핵심 내용

Mistral Large 4는 총 1조 개, 활성 490억 개 파라미터를 쓰는 혼합 전문가(Mixture of Experts, MoE) 구조의 네이티브 멀티모달 모델입니다. 학습은 Mistral이 유럽에 보유한 자체 데이터센터에서, 3,800개의 NVIDIA Grace Blackwell GPU로 처음부터 진행했습니다. 160개 이상의 언어를 지원하며 유럽연합의 모든 공식 언어가 포함됩니다.

공개 방식은 단계적입니다. 10월 6일부터 Mistral Studio를 통해 프리뷰 API로 먼저 열렸고, 가중치 공개는 10월 말로 예정되어 있습니다. Mistral은 이번 수치가 프리뷰 단계 체크포인트 기준이며 최종 공개 시점에는 달라질 수 있다고 밝혔습니다.

회사가 공개한 벤치마크는 코딩, 보안, 금융, 법률, 시각 영역에 걸쳐 있습니다. 코딩 에이전트 테스트인 DeepSWE 1.1에서 61.7%를 기록했는데, 이는 Zhipu의 GLM-5.3(61%)과 비슷하고 DeepSeek-V4-Pro(57%)보다 앞서는 수준입니다. 사이버보안 영역에서는 Cybench의 40개 도전 과제 중 93%를 해결했고, 취약점 재현 테스트에서는 82%를 기록했습니다. 법률 영역인 Harvey's Legal Agent 벤치마크에서는 15%로, 공개된 오픈소스 모델 가운데 가장 높은 점수라고 설명했습니다. 시각 인식 벤치마크 Dense 200에서는 42%를 받아 비교 대상인 GPT-6-Astra의 41%를 근소하게 앞섰습니다.

금융 영역에서는 Finance Agent v2 테스트에서 GPT-6-Astra를 넘어섰다고 밝혔고, 별도로 보도된 FinWorkBench 수치로는 67%로 DeepSeek-V4-Pro와 동일한 수준이었습니다. Mistral은 이 결과를 근거로 코딩, 사이버보안, 금융, 제조, 시각 인지처럼 기업이 실제로 쓰는 영역에서 오픈웨이트 모델 중 최상위라고 주장하고 있습니다.

## 의미와 한계

이번 발표에서 가장 눈에 띄는 대목은 성능 수치가 아니라 누가, 어디서 학습시켰는가입니다. 유럽 자체 데이터센터와 GPU로 1조 파라미터급 모델을 완성했다는 사실 자체가 미국·중국 중심의 오픈웨이트 경쟁 구도에 세 번째 축을 세우려는 시도로 읽힙니다. Mistral은 이를 주권 AI와 사이버보안 자율성이라는 프레임으로 설명하면서, 폐쇄형 모델의 거부(refusal) 제약에서 벗어난 선택지를 기업에 제공한다는 점을 강조했습니다.

다만 한계도 분명합니다. 공개된 벤치마크는 아직 프리뷰 체크포인트 결과이며, Mistral 스스로 최종 가중치 공개 시점에는 수치가 바뀔 수 있다고 못 박았습니다. 또한 외부 보도에 따르면 독립 리더보드에서는 GLM-5.3과 Kimi K3가 이미 69% 안팎의 점수를 기록하고 있어, Mistral이 제시한 비교 대상과 지표 선택이 자사에 유리하게 짜여졌을 가능성도 있습니다. 실제 성능에 대한 독립적인 검증은 가중치가 풀리는 10월 27일 이후에야 가능합니다.

## 한 줄 정리

Mistral이 유럽산 1조 파라미터 오픈웨이트 모델 Large 4의 프리뷰를 공개했지만, 진짜 검증은 월말 가중치 공개 이후로 남아 있습니다.
