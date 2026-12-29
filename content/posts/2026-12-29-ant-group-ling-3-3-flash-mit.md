---
title: "앤트그룹, 환각률 대폭 낮춘 오픈웨이트 모델 Ling-3.3-flash 공개"
description: "앤트그룹 산하 inclusionAI가 5600억 파라미터 MoE 모델 Ling-3.3-flash를 MIT 라이선스로 공개했으며, 전작 대비 벤치마크 점수가 오르고 환각률은 40% 줄었습니다."
date: 2026-12-29
tags: ["오픈웨이트", "벤치마크", "멀티모달", "추론비용"]
sources:
  - title: "inclusionAI/Ling-3.3-flash (Hugging Face model card)"
    url: "https://huggingface.co/inclusionAI/Ling-3.3-flash"
  - title: "Ant Group Releases Ling-3.3-flash, A 560B Open-Weight Model Under MIT License"
    url: "https://fosspost.org/blog/ant-group-releases-ling-3-3-flash-a-560b-open-weight-model-under-mit-license/"
  - title: "China's Ant Group Releases AI Model That Errs Less but Knows Barely More"
    url: "https://www.techtimes.com/articles/333012/20261227/chinas-ant-group-releases-ai-model-that-errs-less-knows-barely-more.htm"
---

## 왜 지금 이 주제인가

중국 앤트그룹(Ant Group) 산하 모델 개발팀 inclusionAI가 12월 24일 오픈웨이트 모델 Ling-3.3-flash의 가중치를 허깅페이스에 올리고, 다음 날인 25일 모델 카드를 공개했습니다. 전작 Ling-3.2-flash와 파라미터 규모는 같지만 벤치마크 점수가 크게 뛰었고, 특히 사실과 다른 답을 내놓는 환각률이 눈에 띄게 줄었다는 수치를 함께 공개했습니다. 중국 연구소들이 잇따라 오픈웨이트 모델을 내놓는 가운데 신뢰성 지표를 전면에 내세웠다는 점에서 살펴볼 만합니다.

## 핵심 내용

Ling-3.3-flash는 총 파라미터 560B(5600억) 중 토큰마다 25B(250억)만 활성화하는 하이브리드 선형 MoE(mixture-of-experts) 구조입니다. 전문가는 512개의 라우팅 전문가와 1개의 공유 전문가로 구성되고, 토큰마다 8개의 전문가가 활성화됩니다. 전체는 72개의 트랜스포머 레이어로 이뤄져 있으며, 그중 KDA(선형 어텐션 계열) 레이어 63개와 CSA 레이어 9개가 7대 1 비율로 섞여 있습니다. 컨텍스트 길이는 100만 토큰이고, 텍스트와 이미지, 비디오를 입력으로 받는 멀티모달 모델이며 추론과 도구 호출 기능도 갖췄습니다. 가중치는 MIT 라이선스로 공개됐습니다.

전작 대비 벤치마크 변화는 다음과 같습니다.

- Artificial Analysis Intelligence Index v5.1.1: 30점에서 41점으로 상승
- HLE Diamond: 18.5에서 37.1로 상승
- Terminal-Bench-Science 0.1: 19.1%에서 39.0%로 상승
- AutomationBench-AA: 64.4에서 78.7로 상승
- GDPval: 24.8%에서 38.0%로 상승

눈에 띄는 부분은 AA-Omniscience 벤치마크로 측정한 환각률입니다. 전작 34.7%에서 이번 모델은 20.8%로 줄었고, 같은 벤치마크의 정답률은 31.8%에서 34.0%로 소폭 올랐습니다. 과학적 추론을 묻는 Terminal-Bench-Science와 HLE Diamond의 점수가 모두 두 배 안팎으로 뛴 것도 함께 공개됐고, 복잡한 다단계 작업을 자동화하는 능력을 측정하는 AutomationBench-AA 점수 역시 올랐습니다.

다만 환각률이 줄어든 배경은 단순하지 않습니다. 테크타임스가 별도로 집계한 수치를 보면 오답 비율은 24%에서 14%로 줄었지만, 부분 답변이나 미답변 비율은 오히려 45%에서 52%로 늘었습니다. 확신 없는 질문에 틀린 답을 내놓는 대신 답을 보류하는 경우가 늘면서 전체 환각률 수치가 함께 낮아졌을 가능성을 시사하는 집계로, 정답률 자체는 32%에서 34%로 오르는 데 그쳤습니다.

## 의미와 한계

활성 파라미터를 25B로 제한하면서도 성능을 끌어올렸다는 점은 추론 비용을 낮추려는 오픈웨이트 진영의 경쟁이 이어지고 있다는 신호로 읽힙니다. 다만 환각률 개선을 그대로 받아들이기는 조심스럽습니다. 앞서 본 대로 미답변 비율이 함께 늘었다는 점을 고려하면, 모델이 실제로 더 많이 알게 됐다기보다 모르는 질문에 답을 피하는 쪽으로 행동이 바뀌었을 가능성이 있습니다. 공개된 벤치마크 수치도 모두 inclusionAI 자체 측정치이며, 외부 기관의 독립 검증 결과는 아직 나오지 않았습니다. 모델 카드에는 상업적 이용 시 수익 상한이나 월간 활성 사용자 기준 같은 구체적 조건이 따로 명시돼 있지 않아, MIT 라이선스라는 사실 외에 실제 활용 범위를 가늠하려면 추가 확인이 필요합니다. 또한 560B 규모 모델을 자체 서버에서 돌리려면 상당한 규모의 GPU 자원이 필요해, 가중치가 공개돼 있다고 해서 누구나 바로 써볼 수 있는 모델은 아닙니다.

## 한 줄 정리

앤트그룹이 환각률을 크게 낮췄다고 주장하는 오픈웨이트 모델을 공개했지만, 그 수치는 아직 자체 측정치에 머물러 있습니다.
