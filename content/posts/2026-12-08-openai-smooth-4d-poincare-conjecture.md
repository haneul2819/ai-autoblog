---
title: "OpenAI, 매끄러운 4차원 푸앵카레 추측 반박하는 논문 6편 공개"
description: "OpenAI가 미공개 모델이 작성한 논문 6편을 공개 수학 저장소에 올려 매끄러운 4차원 푸앵카레 추측이 거짓이라고 주장했습니다. 핵심 정리만 Lean으로 검증됐습니다."
date: 2026-12-08
tags: ["OpenAI", "수학", "증명", "연구협업"]
sources:
  - title: "Exotic four-spheres detected by Khovanov homology (alphaXiv)"
    url: "https://www.alphaxiv.org/abs/2612.exotic-four-spheres-khovanov-homology"
  - title: "OpenAI posts a claimed disproof of the smooth 4D Poincaré conjecture"
    url: "https://mlq.ai/news/openai-posts-a-claimed-disproof-of-the-smooth-4d-poincare-conjecture/"
  - title: "OpenAI says its AI disproved the smooth 4D Poincaré conjecture"
    url: "https://thenextweb.com/news/openai-smooth-4d-poincare-conjecture-disproof"
  - title: "An OpenAI model could close a chapter in mathematics spanning more than a century"
    url: "https://the-decoder.com/an-openai-model-could-close-a-chapter-in-mathematics-spanning-more-than-a-century-if-its-claimed-proof-holds-up/"
---

## 왜 지금 이 주제인가

OpenAI가 2026년 12월 4일 공개 수학 저장소 openai/math에 미공개 내부 모델이 작성한 논문 여섯 편을 올렸습니다. 이 논문들은 매끄러운 4차원 푸앵카레 추측(smooth four-dimensional Poincaré conjecture)이 거짓이라고 주장합니다. 이 추측은 위상적으로 4차원 구와 같은 도형이 매끄러운 구조에서도 항상 표준 구와 같은지를 묻는 문제입니다. 1961년 스메일이 5차원 이상에서, 1982년 프리드먼이 4차원 위상 버전을, 2000년대 초 페렐만이 3차원 버전을 해결한 뒤에도 매끄러운 4차원 버전만은 지금까지 풀리지 않은 채 남아 있었습니다.

## 핵심 내용

공개된 자료는 저자가 "OpenAI"로만 표기된 여섯 편의 원고로 구성됩니다. 핵심 논문인 "Exotic four-spheres detected by Khovanov homology"는 177쪽 분량으로, 표준 4차원 구와 위상적으로는 같지만 매끄러운 구조는 다른 이른바 "이그조틱 4-구"(exotic four-sphere)를 두 가지 독립된 방법으로 구성했다고 주장합니다.

첫 번째 방법은 매듭 이론에서 쓰이는 코바노프 호몰로지(Khovanov homology)를 활용합니다. 구체적으로는 gl₂ skein lasagna 모듈이라는 불변량으로 후보 구의 매끄러운 구조를 탐지하는 방식입니다. 서로 반대 방향으로 감긴 토러스 쌍을 조합해 호모토피 4-구를 구성했을 때, 표준 4차원 구에서는 이 표면 데이터가 사라지지만 논문이 제시한 구성에서는 토러스 쌍들이 유리수 skein lasagna 모듈 안에서 선형독립인 클래스를 만든다는 것이 핵심 논증입니다. 이 호몰로지 차이가 두 도형이 매끄럽게는 같을 수 없다는 증거로 제시됩니다. 두 번째 방법은 게이지 이론에서 쓰는 비아벨 모노폴(nonabelian monopole)을 이용한 별도의 구성으로, 첫 번째 방법과 무관하게 같은 결론에 이릅니다.

논문 묶음에는 Lean으로 작성된 형식 증명도 포함됐습니다. 다만 Lean이 검증한 범위는 넓지 않습니다. 형식화된 것은 "매끄러운 4차원 추측이 거짓"이라는 핵심 정리 하나뿐이고, 무한히 많은 이그조틱 구가 존재한다는 결과나 정확한 야마베 불변량(Yamabe invariant) 계산 같은 부가 결과는 Lean 검증 범위 밖에 있습니다. OpenAI가 올린 풀 리퀘스트에는 "Lean과 Comparator는 이 PR을 준비하는 동안 실행되지 않았다"는 설명도 달려 있어, 자동 검증 절차 자체가 공개 시점까지 완료되지 않았음을 보여줍니다.

OpenAI는 이 저장소를 "광택 난 학술 논문이 아니라 여러 검증 단계에 있는 원본 연구 데이터"로 봐야 한다고 안내합니다. 형식화되지 않은 부분에는 오류가 있을 수 있다는 뜻입니다.

## 의미와 한계

함부르크 대학의 수학자 파울 베드리히는 두 논증 중 하나가 Lean에서 검증된 것으로 보인다면서도, 아직 세부 사항을 살펴보기 시작한 단계라고 말했습니다. 스탠퍼드의 시프리안 마놀레스쿠는 논문이 자신의 기존 연구를 활용하면서도 새로운 아이디어를 담고 있다고 평가했습니다. Anthropic의 연구자 레벤트 알푀게도 비슷한 결과를 얻었지만 아직 공개하지 않은 상태로 알려졌습니다.

이 소식이 흥미로운 이유는 단순히 어려운 정리를 풀었다는 데 있지 않습니다. AI 모델이 수학 난제 해결에 쓰인 사례는 늘고 있지만, 수십 년 버틴 유명한 미해결 문제를 정면으로 반박했다고 주장한 사례는 드뭅니다. 다만 아직 동료 검토를 거치지 않았고, Lean이 검증한 영역이 핵심 정리 하나로 좁다는 점, 전체 자동 검증 절차조차 공개 시점에는 돌지 않았다는 점은 분명한 한계입니다. 177쪽짜리 논문과 두 가지 독립된 구성을 수학계 전체가 검증하는 데는 추측하기로 몇 달에서 몇 년이 걸릴 수 있어, 이번 발표가 사실로 확정되기까지는 시간이 더 필요해 보입니다.

## 한 줄 정리

OpenAI 모델이 매끄러운 4차원 푸앵카레 추측을 반박했다고 주장했지만, 핵심 정리만 형식 검증됐고 수학계의 전체 확인은 아직 이뤄지지 않았습니다.
