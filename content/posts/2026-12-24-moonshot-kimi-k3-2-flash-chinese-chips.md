---
title: "Moonshot AI, 화웨이·알리바바 칩 최적화한 저가형 모델 Kimi K3.2 Flash 공개"
description: "Moonshot AI가 중국산 칩에 최적화한 첫 저가·고속 모델 Kimi K3.2 Flash를 내놨고, 독립 벤치마크에서 같은 가격대 모델 중 1위를 기록했습니다."
date: 2026-12-24
tags: ["Moonshot", "벤치마크", "추론비용", "인프라", "멀티모달"]
sources:
  - title: "Moonshot AI launches Kimi K3.2 Flash with support for Huawei and Alibaba chips"
    url: "https://technode.com/2026/12/22/moonshot-ai-launches-kimi-k3-2-flash-with-support-for-huawei-and-alibaba-chips/"
  - title: "Kimi K3.2 Flash - Intelligence, Performance & Price Analysis"
    url: "https://artificialanalysis.ai/models/kimi-k3-2-flash"
---

## 왜 지금 이 주제인가

2026년 12월 22일, 중국 AI 스타트업 Moonshot AI가 처음으로 '플래시(Flash)' 등급 모델인 Kimi K3.2 Flash를 공개했습니다. 기존 주력 모델 K3.1 Pro가 복잡한 과제를 맡는 쪽이라면, 이번 모델은 속도와 비용을 우선순위에 둔 경량판입니다. 눈에 띄는 대목은 추론 과정을 Huawei와 Alibaba의 자체 설계 칩에 맞춰 최적화했다는 점입니다. 미국의 대중 반도체 수출 통제가 이어지는 가운데, 중국 AI 기업이 자국 칩 생태계에서 실전에 쓸 만한 모델을 내놓을 수 있는지 가늠할 수 있는 사례라 살펴볼 만합니다.

## 핵심 내용

Moonshot AI는 12월 22일 화요일 Kimi K3.2 Flash를 공개하고 Kimi Work, Kimi Code, Kimi.com, 모바일 앱에 순차 배포했습니다. 전체 사용자에게 적용되기까지는 24시간이 걸릴 것으로 안내됐습니다. 모델 가중치 공개와 API 제공은 "몇 주 안"이라는 시점만 제시됐을 뿐 구체적인 날짜는 아직 나오지 않았습니다.

Kimi K3.2 Flash는 텍스트뿐 아니라 이미지와 영상을 입력으로 받는 멀티모달 모델이며, 컨텍스트 윈도우는 100만 토큰입니다. 추론 하드웨어로는 Huawei의 Ascend 950DT와 Alibaba T-Head의 Zhenwu 890 칩을 지원하도록 최적화했다고 밝혔습니다. API 가격은 입력 100만 토큰당 0.30달러, 출력 100만 토큰당 1.20달러로 책정됐고, 캐시된 입력에는 98% 할인이 적용돼 캐시 비중을 반영한 혼합 가격은 100만 토큰당 0.18달러 수준입니다.

독립 벤치마크 업체 Artificial Analysis의 평가에 따르면 Kimi K3.2 Flash는 자체 Intelligence Index에서 44점을 받아, 블렌디드 가격 기준 100만 토큰당 0.15~1달러 구간에 속한 29개 모델 가운데 1위에 올랐습니다. 이 가격대 모델들의 중간값은 26점입니다. 같은 지표에서 주력 모델 K3.1 Pro는 43점을 기록해 Flash 모델이 오히려 한 점 앞섰습니다. 세부 항목을 보면 다단계 사무 업무를 평가하는 AA-Briefcase에서 Elo 1747점, 멀티모달 이해도를 보는 MMMU-Pro에서 83%, 터미널 조작 능력을 보는 Terminal-Bench 4.1에서 58.6%를 기록했습니다.

다만 같은 평가에서 드러난 약점도 있습니다. Intelligence Index 과제 하나를 처리하는 데 쓴 출력 토큰은 평균 29만 7천 개로, 같은 가격대 모델들의 중간값인 13만 4천 개를 크게 웃돌았습니다. Artificial Analysis는 이를 "매우 장황하다"고 평가했고, 과제 하나당 비용은 1.64달러로 집계됐습니다. 지식 정확도를 보는 AA-Omniscience 항목에서는 정답률 35.8%에 그쳐, 가격 대비 성능은 높지만 지식 폭에서는 상위 모델에 못 미친다는 점도 함께 확인됐습니다.

Moonshot은 K3.2 Flash가 복잡한 과제에서는 여전히 K3.1 Pro에 못 미친다고 스스로 밝혔습니다. 대신 K3.1 Pro가 큰 작업을 쪼개 여러 개의 Flash 모델에 나눠 맡기는 하위 에이전트 구조로 두 모델을 함께 쓰는 방식을 제시했습니다.

## 의미와 한계

이번 발표는 중국 AI 기업도 미국 빅테크처럼 '저가·고속' 등급 모델을 별도로 내놓는 흐름에 올라탔다는 뜻으로 읽힙니다. 동시에 Huawei와 Alibaba의 자체 칩에 맞춘 추론 최적화를 전면에 내세운 점은 외산 GPU 의존도를 낮추려는 중국 AI 업계의 실질적 움직임을 보여줍니다. 다만 참고한 기사들은 이 최적화가 수출 통제에 대한 대응이라고 직접 밝히지 않았으므로, 그 연관성은 추측의 영역으로 남겨 둡니다.

한계도 분명합니다. 모델 가중치와 파라미터 수는 아직 공개되지 않아 구조를 외부에서 검증할 방법이 없습니다. 가격대별 1위라는 결과도 토큰을 많이 쓰는 대가로 얻은 것이어서, 실제 과제당 비용은 입력·출력 단가만 보고 기대하는 것보다 높을 수 있습니다. 지식 정확도처럼 토큰 소모량과 무관한 항목에서는 여전히 상위 모델과 격차가 있습니다.

## 한 줄 정리

Moonshot AI의 저가형 모델 Kimi K3.2 Flash가 가격대별 독립 벤치마크 1위에 올랐지만, 토큰 소모량과 미공개 가중치라는 숙제도 함께 남았습니다.
