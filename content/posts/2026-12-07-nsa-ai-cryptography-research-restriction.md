---
title: "미 NSA, AI의 암호 해독 연구에 제동 검토…3개 연구소는 이미 중단"
description: "구글·오픈AI·앤트로픽이 암호 해독에 쓰일 수 있는 AI 연구를 자율적으로 멈춘 가운데, 미 NSA가 보안 허가제 등 공식 규제 도입을 검토하고 있습니다."
date: 2026-12-07
tags: ["정책", "규제", "보안", "Anthropic", "OpenAI"]
sources:
  - title: "US NSA weighs sweeping restrictions on AI-powered cryptography research"
    url: "https://www.yahoo.com/news/politics/articles/us-nsa-weighs-sweeping-restrictions-213901050.html"
  - title: "NSA weighs restrictions on AI-powered cryptography research as Google, OpenAI and Anthropic pause work: Reuters"
    url: "https://www.theblock.co/news/regulation/2026-12-06-nsa-weighs-restrictions-on-ai-powered-cryptography-research-as-google-openai-and-anthropic-pause-work-reuters-450823"
  - title: "AI labs told the NSA they could plausibly break encryption, Axios reports"
    url: "https://thenextweb.com/news/nsa-ai-labs-encryption-pause-axios"
---

## 왜 지금 이 주제인가

로이터와 액시오스(Axios)가 12월 6일 각각 보도한 바에 따르면, 미국 국가안보국(NSA)이 AI 기업의 암호 해독 관련 연구에 제동을 걸 수 있는 규제를 검토하고 있습니다. 앤트로픽, 오픈AI, 구글은 이미 지난 10월과 11월부터 관련 연구를 스스로 멈춘 상태입니다. 최근 몇 달 사이 구글 딥마인드의 AI 에이전트가 RSA 암호 취약점을 찾아내고 앤트로픽의 Claude가 양자내성 격자암호 알고리즘을 설계하는 등, AI가 암호학에서 실질적 성과를 내는 일이 이어졌습니다. 이번 소식은 그 성과의 반대편, 즉 암호를 깨는 쪽 연구에 대한 정부의 대응을 보여줍니다.

## 핵심 내용

Axios에 따르면 앤트로픽, 오픈AI, 구글 세 회사는 올여름부터 NSA와 상무부 산하 AI표준혁신센터(CAISI, Center for AI Standards and Innovation)에 자사 AI가 암호를 깨는 데 도움이 될 수 있는 수학 분야에서 예상보다 훨씬 빠르게 진전하고 있다고 보고했습니다. 세 회사 모두 실제로 암호를 해독한 것은 아니지만, 충분한 컴퓨팅 자원이 주어지면 가능할 수 있다고 판단했다는 내용이었습니다. 이 보고를 받은 미 행정부는 세 회사에 해당 연구를 잠시 멈추라고 요청했습니다. 구글은 11월부터 관련 연구를 사실상 중단했고, 앤트로픽은 10월부터 보류 상태를 유지하고 있습니다. 오픈AI도 뒤이어 연구를 중단했습니다.

로이터 보도에 따르면 NSA는 이 중단 요청을 넘어 더 구조적인 규제까지 검토하고 있습니다. 구체적으로는 민감한 암호학 연구를 수행하는 AI 업계 인력에게 정부 발급 보안 허가를 요구하는 방안, 상용 AI 사용자가 암호 알고리즘의 약점을 찾아내는 능력을 제한하는 방안, 그리고 AI를 활용한 암호 해독 작업에서 중요한 발견이 나오면 NSA가 가장 먼저 검토할 권리를 갖는 방안 등이 논의되고 있습니다. 다만 로이터는 이런 방안들이 공식 요건으로 명문화될지, NSA가 이를 얼마나 광범위하게 적용할 계획인지는 아직 확인하지 못했다고 밝혔습니다.

이 소식에 대한 반응은 엇갈립니다. 독립 사이버보안 전문가 Christopher Soghoian은 미국이 이런 연구를 막아도 외국 AI 기업이 자유롭게 같은 연구를 계속할 것이라며 "수학에 대한 독점은 유지할 방법이 없다"고 말했습니다. 이더리움 공동창립자 Vitalik Buterin은 이번 사안이 공식 발표 없이 비공식적인 "whisper network"를 통해서만 알려지고 있다는 점을 투명성 부족의 사례로 지적했습니다.

## 의미와 한계

이번 사안은 AI가 암호학에서 보여준 최근 성과들과 맞물려 있습니다. 구글 딥마인드의 에이전트가 RSA 취약점을 찾아내고 앤트로픽의 Claude가 양자내성 암호 알고리즘을 설계한 사례들은 AI가 암호를 만들고 깨는 두 영역 모두에서 역할을 할 수 있음을 보여줬습니다. NSA의 움직임은 이 중 공격적 활용, 즉 기존 암호체계를 무력화하는 쪽에 대한 선제적 대응으로 볼 수 있습니다.

다만 한계도 뚜렷합니다. 세 회사가 보고한 것은 예상보다 빠른 "진전"이며, 실제 암호 해독 성공은 아직 아닙니다. 또한 Soghoian의 지적대로 미국 기업만 연구를 멈춘다고 해서 전 세계적으로 같은 연구가 멈추는 것도 아닙니다. 보안 허가제나 사전 검토권 같은 규제가 실제로 어떤 형태로, 얼마나 넓은 범위에 적용될지는 로이터조차 확인하지 못한 상태입니다. 현재로서는 구체적인 법제화보다 정부와 AI 연구소 사이의 비공개 협의와 자율적 연구 중단이 실질적인 조치에 가깝다고 볼 수 있습니다.

## 한 줄 정리

구글, 오픈AI, 앤트로픽이 암호 해독에 쓰일 수 있는 AI 연구를 자율적으로 멈춘 가운데, 미 NSA는 보안 허가제 등 더 공식적인 규제 도입을 검토하고 있습니다.
