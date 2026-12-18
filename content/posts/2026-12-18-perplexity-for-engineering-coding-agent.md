---
title: "퍼플렉시티, 여러 AI 모델을 한 작업 내에서 바꿔 쓰는 코딩 에이전트 공개"
description: "퍼플렉시티가 작업 맥락을 유지한 채 모델을 바꿔 쓸 수 있는 코딩 에이전트 Perplexity for Engineering을 공개하고 코딩 에이전트 지수 1위를 발표했습니다"
date: 2026-12-18
tags: ["Perplexity", "에이전트", "벤치마크", "추론비용"]
sources:
  - title: "Introducing Perplexity for Engineering"
    url: "https://www.perplexity.ai/hub/blog/introducing-perplexity-for-engineering"
  - title: "Perplexity launches Perplexity for Engineering coding agent"
    url: "https://www.testingcatalog.com/perplexity-turns-into-coding-agent-perplexity-for-engineering/"
---

## 왜 지금 이 주제인가

퍼플렉시티는 그동안 AI 검색과 질의응답 서비스로 알려진 회사입니다. 2026년 12월 17일, 이 회사는 로컬 개발 환경과 원격 서버, 클라우드를 넘나들며 작동하는 코딩 에이전트 Perplexity for Engineering을 공개했습니다. 코딩 에이전트 시장은 이미 Anthropic의 Claude Code, Cursor, OpenAI의 Codex 등이 자리 잡은 영역이어서, 검색 중심 회사의 진입 자체가 눈길을 끕니다. 더구나 퍼플렉시티는 공개 직후 독립 평가 지표에서 1위를 기록했다고 밝혔습니다.

## 핵심 내용

Perplexity for Engineering은 Mac 앱과 macOS·Linux용 명령줄 도구(CLI)로 제공되며, Pro, Max, 셀프서브 Enterprise 요금제 사용자가 쓸 수 있습니다. 핵심 아이디어는 하나의 작업 안에서 여러 프론티어 모델을 바꿔가며 쓰는 것입니다. 대화 기록과 코드베이스에 대한 이해, 그동안 내린 결정 같은 작업 맥락은 특정 모델이 아니라 'Code Mode'라는 자체 실행 환경(harness)에 저장되기 때문에, 작업 도중 모델을 바꾸거나 다른 회사의 모델에 작업을 넘겨도 맥락이 끊기지 않습니다. 한 모델이 쓴 코드를 다른 모델이 검수하는 방식도 지원합니다.

Connected Devices 기능은 개발자의 노트북과 원격 리눅스 서버, GPU 서버를 하나로 연결합니다. 기존에 쓰던 SSH 설정을 그대로 가져올 수 있고, 단위 테스트는 노트북에서 돌리고 GPU 부하 테스트는 별도의 서버에서 실행하는 식으로 작업 성격에 따라 실행 위치를 나눌 수 있습니다.

Teammates는 지속적으로 유지되는 에이전트로, 노트북을 닫은 뒤에도 장기 작업을 이어서 수행합니다. 다만 결과에 영향이 큰 조치를 실행하기 전에는 승인을 요청하도록 되어 있고, 웹과 Slack, 모바일에서 진행 상황을 확인할 수 있습니다. 이와 별도로 Shared Projects 기능을 통해 팀 단위로 작업 내역과 코드 리뷰 결과를 웹과 Slack에서 함께 들여다볼 수 있도록 했습니다.

퍼플렉시티는 이 도구가 자사 엔지니어링팀의 필요에서 출발했다고 설명했습니다. 사내에서 처리되는 풀 리퀘스트의 대다수가 이미 이 도구를 거친다고 밝혔습니다.

성능 지표로는 Artificial Analysis Coding Agent Index v2.1에서 60.2점으로 1위를 기록했다고 발표했습니다. 이 점수는 코드를 작성하는 Gemini 4 Carbon(high)과 검수를 맡는 Claude Opus 5.5(max)를 조합한 기본 설정에서 나온 값입니다. 또 다른 평가인 Terminal-Bench 4.1에서는 Claude Code 대비 비용이 28% 낮으면서 성능 차이는 2% 이내였다고 설명했습니다. 기존 Claude Code나 Codex 사용자를 위한 이전(migration) 경로도 함께 제공합니다.

## 의미와 한계

이번 발표가 보여주는 것은 코딩 에이전트 경쟁의 축이 '어떤 모델을 쓰는가'에서 '모델을 어떻게 조합하고 바꿔 쓰는가'로 옮겨가고 있다는 점입니다. 작업 맥락을 특정 모델에 종속시키지 않는 구조는 특정 회사의 모델에 발이 묶이는 부담을 줄여줄 수 있습니다.

다만 한계도 분명합니다. 60.2점이라는 1위 기록은 퍼플렉시티가 직접 인용한 Artificial Analysis 지표로, 독립적인 재현 검증은 아직 이루어지지 않았습니다. Terminal-Bench 4.1 비교 수치 역시 퍼플렉시티가 자체적으로 공개한 결과입니다. 그리고 퍼플렉시티 자신은 프론티어 모델을 직접 만들지 않고 구글과 앤트로픽의 모델을 가져와 조합하는 쪽에 가깝기 때문에, 이 도구의 경쟁력은 기반 모델의 성능이 아니라 작업 환경과 조율 방식에 달려 있다고 볼 수 있습니다. 이미 Claude Code, Cursor, Codex, GitHub Copilot, Devin, Antigravity CLI 등이 자리 잡은 시장에서 실제 개발자들이 모델을 갈아타는 방식을 얼마나 선호할지는 아직 지켜봐야 합니다. 퍼플렉시티가 Claude Code와 Codex 사용자를 위한 이전 경로를 따로 마련한 것도, 기존 도구 사용자를 끌어와야 하는 후발 주자의 입장을 보여줍니다.

## 한 줄 정리

퍼플렉시티가 작업 맥락을 유지한 채 여러 AI 모델을 바꿔 쓰는 코딩 에이전트를 내놓으며 코딩 에이전트 시장에 뛰어들었습니다.
