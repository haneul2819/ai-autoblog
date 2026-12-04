---
title: "구글 딥마인드, 세포의 약물 반응을 예측하는 오픈모델 CellGemma 공개"
description: "구글 딥마인드가 워크스테이션 GPU 한 장으로 돌아가는 세포 반응 예측 모델 CellGemma를 공개했고, 대학 연구팀이 갑상선암 세포주 실험으로 예측 결과를 실제 검증했습니다."
date: 2026-12-04
tags: ["Google", "생명과학", "오픈웨이트", "연구협업"]
sources:
  - title: "CellGemma: Predicting cell responses to help accelerate cancer research"
    url: "https://blog.google/innovation-and-ai/models-and-research/google-deepmind/cellgemma/"
  - title: "google/cellgemma-e4b · Hugging Face"
    url: "https://huggingface.co/google/cellgemma-e4b"
  - title: "CellGemma: Google DeepMind's Open Model for Predicting How Cells Respond to Drugs — What the Thyroid Cancer Result Actually Shows"
    url: "https://themenonlab.blog/blog/cellgemma-google-deepmind-cell-drug-response-model"
  - title: "DeepMind releases CellGemma, and the preprint says it beat the mean-shift baseline on all 32 settings"
    url: "https://ultrathink.ai/news/deepmind-cellgemma-beats-mean-shift-baseline"
---

## 왜 지금 이 주제인가

구글 딥마인드가 2026년 12월 1일, 사람 세포가 약물이나 유전자 변화에 어떻게 반응하는지 예측하는 오픈 모델 CellGemma를 공개했습니다. 신약 개발 초기 단계에서는 보통 수천 개 화합물을 세포에 직접 투여해 효과를 확인하는데, 이 과정을 가상으로 먼저 걸러낼 수 있다면 시간과 비용을 크게 줄일 수 있습니다. 이번 발표가 눈에 띄는 이유는 모델 성능 수치만 내놓은 것이 아니라, 대학 연구팀이 실제 암세포주 실험으로 예측 결과를 검증한 사례까지 함께 공개했다는 점입니다.

## 핵심 내용

CellGemma는 세포의 기준 상태(환자 종양, 면역세포, 실험실 세포주 등)와 거기에 가해지는 개입을 입력으로 받아, 그 개입이 평균적인 반응과 비교해 어떤 유전자를 더 많이 또는 더 적게 발현시키는지를 출력합니다. 다룰 수 있는 개입은 네 가지로, 저분자 화합물(약물), 사이토카인 같은 면역 신호 단백질, CRISPR 유전자 교란, 그리고 실제 환자 종양 데이터입니다.

모델은 구글의 오픈 언어모델 Gemma 4 E4B 아키텍처를 기반으로 하며, 임베딩을 포함한 전체 파라미터는 80억 개, 추론에 쓰이는 실질 파라미터는 45억 개입니다. 사람 유전자 하나하나에 약 2만 개의 전용 토큰을 배정해 5억6400만 개 세포 상태를 학습했습니다. 구글에 따르면 이전 세대 모델보다 크기는 6분의 1 수준으로 줄었지만 생물학적 신호는 50% 이상 더 많이 포착합니다. 가장 큰 특징은 클라우드의 대규모 GPU 클러스터 없이 워크스테이션급 GPU 한 장으로 추론이 가능하다는 점으로, 모델 가중치는 Apache 2.0 라이선스로 공개돼 Hugging Face, Google Colab, Google AI Studio에서 바로 받아 쓸 수 있습니다.

공개된 연구 보고서에 따르면 CellGemma는 소분자 화합물, CRISPR 단일·조합 교란, 사이토카인 반응 등을 모은 32가지 검증 설정 전체에서, 섭동(개입)마다 공통으로 나타나는 변화량인 평균이동(mean-shift) 기준선을 웃도는 유일한 방법이었습니다. 정규화 복구율 지표에서 CellGemma는 0.489를 기록해 평균이동 기준선(0.327)과 기존 최고 모델이던 TxPert(0.308)를 모두 앞섰으며, TxPert 같은 기존 모델이 32개 설정 중 11~30개만 처리할 수 있었던 것과 달리 CellGemma는 전체 설정을 다 다룰 수 있었습니다.

실제 검증은 대학 연구팀이 맡았습니다. 연구팀은 항원이 적거나 없어 CAR T세포 치료에 잘 반응하지 않는 종양을 치료에 민감한 상태로 바꾸는 것을 목표로, CellGemma로 게놈 전체에 가까운 약 2만 개 유전자와 약 1만5000개 화합물을 가상으로 스크리닝했습니다. 모델이 상위로 추천한 화합물 5종을 B-CPAP, IHH-4, TPC-1 세 갑상선암 세포주에 실제로 투여해 유세포분석으로 검증한 결과, 1위로 추천된 NVP-BHG712는 세 세포주 모두에서 GPNMB 단백질 발현을 끌어올렸고 두 세포주에서는 CAR T세포의 살해 활성까지 개선했습니다. 반면 2위, 3위로 추천된 화합물은 어느 세포주에서도 뚜렷한 효과를 보이지 않았고, 7위와 8위 화합물은 한 세포주에서만 효과가 나타났습니다.

## 의미와 한계

CellGemma가 보여주는 것은 신약 개발 초기의 가상 1차 스크리닝을 개인 워크스테이션 수준으로 끌어내렸다는 점입니다. 수천 개 화합물을 실험실에서 일일이 투여하지 않고 먼저 걸러낼 수 있다면, 희귀암처럼 샘플이 적은 연구에서 특히 유용할 수 있습니다. 다만 이번 검증은 세 가지 갑상선암 세포주를 대상으로 한 실험실 단계 결과이며, 동물실험이나 임상 환자를 대상으로 한 검증은 아직 이뤄지지 않았습니다.

모델이 상위로 추천한 화합물 5개 중 모든 세포주에서 뚜렷한 효과를 낸 것은 1개뿐이었다는 점도 예측의 적중률을 가늠하는 데 참고할 만합니다. 추천 순위가 높다고 해서 모두 들어맞는 것은 아니며, CellGemma는 후보를 좁혀주는 1차 필터일 뿐 최종 판단은 여전히 실험과 임상 단계에서 이뤄져야 합니다. 모델 자체도 진단이나 환자 치료 결정에는 쓸 수 없다는 제한이 공개 문서에 명시돼 있습니다.

## 한 줄 정리

CellGemma는 세포의 약물 반응을 워크스테이션 한 대로 미리 걸러내는 오픈 모델이지만, 추천 적중률은 여전히 실험으로 하나씩 확인해야 하는 수준입니다.
