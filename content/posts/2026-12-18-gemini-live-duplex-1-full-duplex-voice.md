---
title: "구글, 듣는 동시에 말하는 풀 듀플렉스 음성모델 Gemini Live Duplex 1 공개"
description: "구글이 사용자 발화 도중에도 화면을 계속 보며 끼어들 수 있는 첫 풀 듀플렉스 모델 Gemini Live Duplex 1과 차세대 프로덕션 음성모델 Gemini Live 1을 공개했습니다."
date: 2026-12-18
tags: ["Google", "멀티모달", "벤치마크", "인프라", "산업동향"]
sources:
  - title: "Pushing the frontier of natural conversations with Gemini Live 1 and Gemini Live Duplex 1"
    url: "https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-live-duplex-1/"
  - title: "Google launches upgraded 'Gemini Live 1' just 14 days after its last audio model"
    url: "https://9to5google.com/2026/12/16/gemini-live-duplex-1/"
---

## 왜 지금 이 주제인가

구글이 2026년 12월 16일 음성 대화 모델 두 종을 동시에 내놓았습니다. 하나는 처음으로 풀 듀플렉스(full-duplex) 방식을 적용한 Gemini Live Duplex 1이고, 다른 하나는 프로덕션 환경을 겨냥한 차세대 실시간 대화 모델 Gemini Live 1입니다. 눈에 띄는 대목은 속도입니다. 구글은 불과 12월 2일에 Gemini 4 Live를 내놓았는데, 14일 만에 또 새 음성모델을 공개했습니다. 음성 인터페이스 경쟁이 그만큼 빠르게 움직이고 있다는 뜻이며, 기존 음성 AI의 고질적 문제였던 "말이 겹치면 어색해지는" 현상을 정면으로 다뤘다는 점에서 살펴볼 만합니다.

## 핵심 내용

기존 음성 비서는 반(半) 듀플렉스 방식으로 동작합니다. 사용자가 말을 멈추면 그제서야 듣기를 끝내고 응답을 생성하는 식이어서, 대화 중간에 끼어들거나 화면을 보면서 동시에 반응하는 것이 어려웠습니다. 구글은 이 구조를 바꿔 Gemini Live Duplex 1에 사용자의 영상, 사용자의 음성, Gemini 자신의 음성이라는 세 개의 연속된 트랙을 병렬로 흘려보내는 방식을 적용했습니다. 세 스트림을 하나로 엮어 처리하기 때문에, 모델이 말하는 중에도 카메라로 들어오는 화면을 계속 지켜볼 수 있습니다.

이 구조 덕분에 가능해진 것이 "proactive, bidirectional interruption", 즉 양방향 끼어들기입니다. 사용자가 말하는 도중 모델이 짧은 맞장구("mm-hmm", "right" 같은 청취 신호)를 자연스럽게 섞어 넣을 뿐 아니라, 실수를 포착했거나 토론 중 반박할 거리가 생기면 모델 쪽에서 먼저 끼어들 수도 있습니다. 반대로 사용자가 모델의 말을 끊어도 자연스럽게 받아들입니다.

성능은 복수의 벤치마크로 공개됐습니다. Artificial Analysis Speech-to-Speech Index에서 Gemini Live Duplex 1은 1위, Gemini Live 1은 3위에 올랐습니다. 끼어들기·청취 신호·배경 발화·곁다리 대화 처리 능력을 측정하는 Full-Duplex-Bench v1.5에서는 평균 88.4%를 기록했다고 밝혔습니다. 프로덕션용인 Gemini Live 1은 Sierra Tau-Bench 3.0 Voice에서 이전 모델의 79.2%에서 88.0%로 점수가 올랐습니다. Hume의 Real World VoiceEQ와 LiveAV-Bench에서도 두 모델 모두 선두권이라고 전했습니다.

Gemini Live 1은 영어 외에 70개 이상 언어, 2,000개 이상의 음성을 지원해 글로벌 서비스를 겨냥한 반면, Duplex 1은 현재 영어 중심으로 최적화되어 있습니다. 음성 자체도 "더 따뜻하고 명확하고 일관된" 쪽으로 다듬었고, "Let me look that up for you" 같은 상투적인 지연 표현을 줄였다고 설명합니다. 두 모델 모두 생성된 음성에는 사람이 지각하기 어려운 SynthID 워터마크가 삽입돼, AI 음성 여부를 식별할 수 있게 했습니다.

이용은 구글 AI 스튜디오에서 바로 체험할 수 있고, 개발자는 WebRTC·WebSocket 기반의 Live Interactions API로 접근할 수 있습니다. Agora, Fishjam, LiveKit, Pipecat 같은 외부 개발자 플랫폼과도 연동됩니다. Gemini Live 1은 모바일 Gemini 앱에도 곧바로 적용됐습니다. 가격 면에서는 캐시된 입력 토큰에 한해 한시적으로 95% 할인을 제공한다고 공지했습니다.

## 의미와 한계

음성 인터페이스에서 가장 자연스럽지 못했던 지점은 "말이 겹치는 순간"이었습니다. 세 트랙을 병렬 스트림으로 처리하는 구조는 이 문제를 아키텍처 차원에서 다룬 시도로, 단순히 응답 속도를 높이는 것과는 결이 다릅니다. 벤치마크 수치가 전반적으로 상승한 점도 이 구조 변경이 실질적 효과를 냈다는 근거로 볼 수 있습니다.

다만 한계도 뚜렷합니다. Duplex 1은 아직 영어 중심이어서 다국어 환경에서 같은 수준의 끼어들기 품질을 기대하기는 이릅니다. 또 끼어들기 자체는 자연스러운 대화를 흉내 내는 기술이지, 모델이 내용을 더 정확히 이해하게 됐다는 의미는 아닙니다. 제시된 벤치마크들도 대부분 구글이나 협력사가 설계·운영하는 지표라, 독립 기관의 교차 검증 전에는 수치를 다소 보수적으로 받아들일 필요가 있습니다(추측). 캐시 할인도 "한시적"이라는 표현이 붙어 있어 가격 정책이 안정적으로 유지될지는 지켜봐야 합니다.

## 한 줄 정리

구글이 듣는 동시에 말하고 화면까지 보는 풀 듀플렉스 음성모델 Gemini Live Duplex 1을 공개하며 음성 인터페이스의 끼어들기 문제를 아키텍처로 풀고자 했습니다.
