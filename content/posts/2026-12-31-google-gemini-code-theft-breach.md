---
title: "구글, 성탄절 연휴 침입으로 제미니4 모델 코드 유출 공시"
description: "구글이 12월 24~25일 테스트 환경 침입으로 제미니4 두 모델의 코드가 유출됐다고 공시하며 SEC에 중대 사이버사건으로 신고했습니다."
date: 2026-12-31
tags: ["Google", "보안", "산업동향", "안전성"]
sources:
  - title: "Unauthorized exfiltration from a testing environment"
    url: "https://blog.google/innovation-and-ai/technology/safety-security/unauthorized-exfiltration-testing-environment/"
  - title: "Alphabet Inc. - Form 8-K - FY2026"
    url: "https://www.sec.gov/Archives/edgar/data/0001652044/000165204426000091/goog-20261224.htm"
  - title: "Google says the Gemini hack was material. It hasn't said why"
    url: "https://www.cnbc.com/2026/12/30/google-says-the-gemini-hack-was-material-it-hasnt-said-why.html"
  - title: "Google Says Hacker Broke Into a Testing Environment and Stole the Source Code to Two Advanced AI Models, in the First Known Case of an AI Theft From a Frontier Lab"
    url: "https://futurism.com/artificial-intelligence/google-hacker-stole-ai-models"
---

## 왜 지금 이 주제인가

구글이 12월 29일, 성탄절 연휴 기간인 12월 24~25일 사이 자사 클라우드 테스트 환경이 침입당해 제미니(Gemini) 모델 코드 일부가 유출됐다고 공식 발표했습니다. 알파벳은 이 사건을 미국 증권거래위원회(SEC)에 '중대 사이버보안 사건'으로 공시했습니다. 프런티어 AI 연구소의 모델 코드가 외부로 유출된 사실이 공개적으로 확인된 것은 이번이 처음으로 꼽히는 사례라, 업계가 촉각을 곤두세우고 있습니다.

## 핵심 내용

구글 보안엔지니어링 담당 부사장 헤더 애드킨스(Heather Adkins)와 구글 클라우드 최고정보보안책임자 크리스 베츠(Chris Betz)가 공동 작성한 공식 블로그 글 "Unauthorized exfiltration from a testing environment"에 따르면, 공격자는 "직원 자격증명과 관련된 취약점"을 악용해 제미니 모델을 호스팅하던 독립된 클라우드 테스트 환경에 침입했습니다. 이 과정에서 외부에 공개된 두 모델, 제미니4 하이드로젠(Gemini 4 Hydrogen)과 제미니4 카본(Gemini 4 Carbon)의 코드 사본을 확보했습니다.

구글은 보안팀이 공격자의 접근을 차단했으며, 모델 변조나 내부자 개입, 고객·사용자·학습 데이터에 대한 무단 접근의 흔적은 없다고 밝혔습니다. 또 공격자가 아직 공개되지 않은 차세대 모델을 포함한 다른 모델에 접근했다는 정황도 없다고 덧붙였습니다. 다만 유출된 코드가 모델의 기반 아키텍처까지 포함하는지는 명시하지 않았고, 취약점의 구체적인 악용 방식도 공개하지 않았습니다.

구글은 침입 발생 시점을 특정하면서도 공격자를 특정 위협 행위자나 조직에 귀속시키지는 않았으며, 현재 법 집행기관과 함께 공격자 신원을 추적하고 있다고 밝혔습니다. 블로그 글에서 구글은 이번 사건을 AI 업계 전반이 공유해야 할 위협 정보로 소개하면서, 개별 기업의 방어만으로는 충분하지 않으며 업계 차원의 '공동 방어'가 필요하다는 점을 강조했습니다.

알파벳은 이번 사건을 SEC 8-K 공시 Item 1.05(중대 사이버보안 사건) 조항에 따라 신고했습니다. 이는 대형 상장사의 중대 사이버사건 보고를 의무화한 SEC 규정에 따른 알파벳의 첫 공시 사례입니다. CNBC 보도에 따르면 로펌 데보이스앤플림턴(Debevoise & Plimpton)의 에레즈 리버먼(Erez Liebermann) 변호사는 구글이 운영상 영향이나 재무적 영향을 공시서에 명시하지 않았다고 지적하면서, "이 모델들의 소스코드 유출은 실질적인 평판 손상을 일으킬 수 있다"고 말했습니다. 익명을 요구한 두 명의 사이버보안 공시 전문가는 구글의 공시 결정이 당장의 재무적 비용보다는 유출된 지적재산의 가치와 평판 손상 가능성, AI 경쟁에서의 위험을 고려한 판단으로 보인다고 분석했습니다. 보안업체 셈그렙(Semgrep)의 창업자 아이작 에번스(Isaac Evans)는 이번 사건을 "프런티어 AI 연구소에서 발생한 코드 유출로는 공개적으로 확인된 첫 사례"라고 평가하면서, 동시에 "구글의 뛰어난 보안 체계 때문에 다른 업체보다 이런 유출을 더 잘 탐지했을 가능성"도 있다고 짚었습니다.

## 의미와 한계

이번 사건은 모델 가중치나 학습 데이터가 아니라 코드 일부가 유출됐다는 점에서 즉각적인 기술 유출 피해로 단정하기는 이릅니다. 보안업체 센티널원(SentinelOne)의 후안 안드레스 게레로사아데(Juan Andres Guerrero-Saade)는 유출된 코드가 추론 스택이나 주변 시스템에 한정된다면 "그렇게까지 걱정할 사안은 아니다"라고 평가했습니다. 반면 AI 업계가 공통으로 떠안고 있는 구조적 위험을 보여준다는 지적도 있습니다. 뉴사우스웨일스대의 AI 연구자 토비 월시(Toby Walsh)는 이번 사건이 "강력한 능력을 가진 모델을 개발하는 AI 기업들이 안고 있는 근본적 문제"를 드러냈다고 말했습니다. 구글이 아키텍처 포함 여부와 취약점의 구체적 작동 방식을 밝히지 않은 만큼, 실제 피해 범위는 추가 조사와 법 집행기관 수사 결과가 나와야 더 분명해질 것으로 보입니다.

## 한 줄 정리

구글이 성탄절 연휴 중 테스트 환경 침입으로 제미니4 모델 코드가 유출됐다고 공시했고, 전문가들은 이를 프런티어 AI 연구소에서 공개 확인된 첫 코드 유출 사례로 보고 있습니다.
