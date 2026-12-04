---
title: "앤트로픽, Claude가 찾은 격자암호 양자알고리즘 논문 4편 공개"
description: "앤트로픽이 Claude가 발견한 격자 암호의 양자 공격 알고리즘을 공개했고, 미국 정부 경보와 빅테크 9개사의 양자내성암호 전환 촉구 성명으로 이어졌습니다."
date: 2026-12-04
tags: ["Anthropic", "Claude", "보안", "정책", "양자컴퓨팅"]
sources:
  - title: "Joint statement on transition to post-quantum cryptography"
    url: "https://www.anthropic.com/news/joint-statement-post-quantum-cryptography"
  - title: "Joint Statement on Recent Advances in Cryptographic and Cybersecurity Capabilities"
    url: "https://www.cisa.gov/news-events/news/joint-statement-recent-advances-cryptographic-and-cybersecurity-capabilities"
  - title: "CIRG Statement: Initial Assessment of Anthropic's Findings on Lattice Cryptography"
    url: "https://cirg.org/statements/1/"
  - title: "anthropics/formal-math (lattices)"
    url: "https://github.com/anthropics/formal-math/tree/main/lattices"
---

## 왜 지금 이 주제인가

2026년 11월 30일 앤트로픽은 비공개 Claude 모델이 격자 암호(lattice cryptography)에서 새 양자 알고리즘을 찾아냈다는 논문 4편을 공개했습니다. 한 편은 미 NIST의 양자내성암호(PQC) 표준 ML-KEM, ML-DSA가 근거로 삼는 수학 문제를 다룹니다. 발표 직후 미 NSA·CISA가 공동 경보를 냈고, 이틀 뒤 9개 기업이 PQC 전환을 서두르자는 공동 성명을 냈습니다. AI의 수학적 발견이 정부 경보와 산업 공동 대응까지 이끌어낸 드문 사례입니다.

## 핵심 내용

네 편 모두 Claude 모델이 찾아내고 AI가 Lean 4로 기계 검증했습니다(핵심 정리 132개, 중간 정리 190개). 공격 논문 "Galactic quasi-polynomial quantum algorithms for integral and module lattices"는 모듈 격자(module lattice) 문제를 양자 컴퓨터가 준다항식 시간에 풀 수 있음을 보이며, ML-KEM(FIPS 203)·ML-DSA(FIPS 204)가 근거로 삼는 구조화 격자 문제와 같은 계열입니다. 나머지 세 논문은 비구조화 격자 기반 방식의 안전성 확신을 높이는 보강 결과입니다.

앤트로픽은 11월 16일 외부 암호학자에게 초안을 공유하고 정부에 보고했습니다. 독립 검토기구 CIRG는 11월 30일 이 공격이 "은하 수준(galactic scale)" 계산량을 요구한다고 평가했습니다. 2^1000번의 양자 연산도 가장 작은 파라미터 집합 ML-KEM-512·ML-DSA-44엔 못 미치며, PQC 전환과 하이브리드 방식 채택은 계속 권고했습니다.

다음 날인 12월 2일 미 NSA·CISA·국가사이버국장실은 AI의 암호학적 발견이 일부 암호화 안전성에 영향을 줬다며 전환을 촉구했고, 같은 날 아마존·앤트로픽·애플·클라우드플레어·구글·메타·마이크로소프트·오픈AI·오라클 9개 기업도 전환 가속화 성명을 냈습니다. 구체적 기한이나 조치는 없습니다.

## 의미와 한계

이번 사례는 프런티어 AI 모델이 엔지니어링을 넘어 이론 암호학에서도 새 구조를 찾아낼 수 있음을 보여줍니다. 증명까지 AI가 작성한 Lean 4 코드로 검증했다는 점은 결과 신뢰성을 사람 검토에만 의존하지 않을 길을 보여줍니다.

다만 공개된 공격은 이론적 결과일 뿐입니다. CIRG 평가대로 ML-KEM, ML-DSA를 깨려면 현실적 범위를 벗어난 계산량이 필요해 당장 키 교체는 필요 없습니다. 암호학자 나딤 코베이시(Nadim Kobeissi)와 저스틴 드레이크(Justin Drake)는 불필요한 공포를 키웠다고 지적했습니다. 정부·산업계 성명도 전환 지지 선언 수준이며, 구체적 일정과 예산은 후속 과제로 남았습니다.

## 한 줄 정리

Claude가 찾은 격자암호 양자알고리즘은 이론적 결과일 뿐이지만, AI의 발견이 정부 경보와 빅테크 공동 성명까지 이끌어낸 드문 사례입니다.
