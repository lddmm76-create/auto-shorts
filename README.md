# Auto Shorts — Korean Beauty Video Automation

이 저장소는 한국어 뷰티·헬스 숏폼 제작을 위한 개인용 Agent Skill 및 Windows 편집 키트입니다.

## 제작 파이프라인
1. 조사·팩트체크
2. 장면별 대본과 시각 지시문
3. 기준 이미지 생성
4. **AI 이미지→영상 생성** — 인물의 눈 깜박임, 고개 회전, 제품 사용 동작 등을 실제 영상으로 생성
5. 한국어 음성 및 효과음·음악
6. 영문+한글 자막
7. FFmpeg 편집·세로 렌더링·검수

중요: FFmpeg는 사진 속 인물의 실제 움직임을 생성하지 않습니다. FFmpeg는 영상 편집·합성 도구이고, 이미지→영상 생성은 별도 AI 모델이 담당합니다.

## 설치

저장소 루트에서 아래 명령으로 Skill을 지원하는 에이전트에 추가합니다.

    npx skills add lddmm76-create/auto-shorts

Windows 편집 키트는 제공된 ZIP의 `설치하기.bat`를 실행합니다.

## Windows 사전 준비

1. FFmpeg 설치: winget install Gyan.FFmpeg
2. 새 PowerShell 창에서 확인:
       ffmpeg -version
       ffprobe -version
3. 한국어 폰트는 Noto Sans KR 또는 Noto Sans CJK KR 사용을 권장합니다.
4. NVIDIA CUDA는 필요하지 않습니다. Intel Iris Xe 환경에서는 CPU 호환 렌더링을 사용합니다.

## 이미지→영상 모델 경로

2026-11-29 연결 작업공간에서 조회한 테스트 견적:
- Grok Imagine Video 1.5 Lite: 5초 / 720p / 9:16 = 5 credits
- Minimax Hailuo 2.3: 6초 / 768 = 6 credits
- Seedance 2.5: 5초 / 720p / 9:16 = 35 credits
- 당시 크레딧 잔액: 10 credits
- 무료 Genjutsu 모션 전이 1회가 표시됐지만, 움직임 원본 동영상과 대상 이미지가 모두 있어야 합니다.

가격·잔액은 계정과 시점에 따라 달라지므로 매 생성 직전에 다시 견적을 확인합니다. 유료 생성은 사용자 승인 전 실행하지 않습니다.

## 중요한 선택

- AI 영상 생성은 연결된 생성 도구 및 해당 도구의 무료/유료 사용 조건에 따릅니다.
- FFmpeg 편집·합성은 로컬에서 실행합니다.
- Remotion Shorts 원본 템플릿은 한국어 글꼴 미지원 문제를 패치·검증하기 전 그대로 사용하지 않습니다.
- 게시 전 반드시 영상과 자막을 검수하고 사용자 승인을 받습니다.

## 파일 안내

- 개인용 스킬: `.agents/skills/beauty-short-video/SKILL.md`
- 이미지→영상 워크플로: `docs/image-to-video-workflow.md`
- 이미지→영상 프롬프트: `prompts/image-to-video-ko.md`
- Windows 프로젝트 폴더 생성: `scripts/prepare_project.ps1`

