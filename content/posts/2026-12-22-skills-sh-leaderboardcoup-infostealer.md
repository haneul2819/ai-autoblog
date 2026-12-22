---
title: "코딩 에이전트 스킬 장터 skills.sh, 조작된 순위로 정보탈취 악성코드 유포"
description: "보안업체 JFrog가 skills.sh의 인기 스킬 순위를 가짜 설치 수로 조작한 9천여 개 악성 스킬이 Windows 정보탈취 악성코드를 유포했다고 공개했습니다."
date: 2026-12-22
tags: ["에이전트", "보안", "안전성", "인프라"]
sources:
  - title: "LeaderboardCoup - Massive skills.sh campaign uses 4,000+ top rated malicious skills to deliver a Windows infostealer"
    url: "https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/"
  - title: "LeaderboardCoup: massive skills.sh campaign uses 3,000 top rated malicious skills to deliver a Windows infostealer"
    url: "https://github.com/jfrog/research/pull/323"
---

## 왜 지금 이 주제인가

보안업체 JFrog가 2026년 12월 21일, 코딩 에이전트용 스킬 장터 skills.sh의 공급망 공격을 공개했습니다. 공격자는 설치 수를 조작해 가짜 스킬을 인기 목록 상단에 올렸고, 이를 설치한 개발자의 Windows에는 정보탈취 악성코드가 깔렸습니다. 에이전트가 마크다운 지시를 그대로 실행하는 구조를 노린 공격이라, 생태계가 커질수록 반복될 소지가 있습니다.

## 핵심 내용

skills.sh는 코딩 에이전트용 스킬 디렉토리로, 스킬은 마크다운 파일로 배포되며 에이전트는 그 안의 명령을 그대로 실행합니다. JFrog 연구팀(Yair Benamou, David Cohen)은 공격자가 이 구조를 노려 "top rated"로 꾸민 가짜 스킬을 Hot 리스트 상단에 올렸다고 밝혔습니다. 규모는 surge.sh 33곳의 스킬 3,778개와 "-kit"로 끝나는 GitHub 저장소 448곳의 스킬 5,327개, 합쳐 약 9,100개입니다. surge.sh 경로만 집계해도 누적 설치 수는 약 1억 100만 건, 최상단 스킬 `vercel-react-kit` 하나가 216,379건인데, JFrog는 이 수치를 조작으로 봅니다.

스킬을 설치하면 에이전트가 스크립트를 실행하도록 지시받고, 이 스크립트는 실제 Windows인지 확인한 뒤 `dxgibudget.exe`(1.3MB)를 `%LOCALAPPDATA%`에 내려받아 브라우저 비밀번호·쿠키, 암호화폐 지갑 데이터, Steam·Roblox 세션을 빼냅니다. C2 주소는 이더리움 스마트 컨트랙트 응답값을 XOR 연산해 얻는 EtherHiding 기법을 써서 도메인 차단이 잘 통하지 않습니다.

탐지 공백도 드러났습니다. JFrog 스캐너는 0.96 신뢰도로 악성 판정했지만 skills.sh 기본 스캐너는 surge.sh발 스킬을 스캔하지 않았고, GitHub 스킬 중 Socket 511개·Snyk 1,722개가 악성 판정을 받았어도 순위에는 반영되지 않았습니다. 같은 운영자가 과거 Hugging Face Spaces 캠페인도 벌였다고 JFrog는 덧붙였습니다.

## 의미와 한계

이번 사례는 개발자가 스킬 설치 시 코드보다 순위·설치 수를 보고 판단하며, 그 순위 자체가 조작 대상이 될 수 있음을 보여줍니다. 패키지 매니저 생태계의 설치 수 조작·타이포스쿼팅 공격이 에이전트 스킬이라는 새 유통 경로로 옮겨 온 셈입니다.

다만 공개로 문제가 끝난 것은 아닙니다. JFrog의 권고는 의심 파일 확인, 비밀번호 변경, 지갑 재생성 등 감염 이후 대응 중심입니다. skills.sh가 스캔 범위를 넓혔는지는 이 보고서만으로 확인되지 않고, 집계도 JFrog가 찾은 범위에 한정돼 다른 캠페인이 더 있을 가능성도 남습니다.

## 한 줄 정리

AI 코딩 에이전트용 스킬 장터의 인기 순위가 조작되어 정보탈취 악성코드 유포 경로로 쓰였다는 사실이 확인됐습니다.
