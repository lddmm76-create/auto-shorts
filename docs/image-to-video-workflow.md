# Image-to-Video workflow (Korean Beauty Shorts)

## 역할 분리
- 이미지 생성: 인물·제품·장면의 기준 이미지를 만든다.
- 이미지→영상 모델: 기준 이미지 속 인물에게 눈 깜박임, 호흡, 고개 회전, 손동작 등 실제 시간적 움직임을 생성한다.
- FFmpeg: 생성된 영상들을 자르고 연결하고, 음성·음악·자막을 넣어 최종 MP4로 만든다.

FFmpeg만으로는 사진 속 인물의 실제 동작을 생성할 수 없다. Ken Burns 확대/이동은 사진의 카메라 효과일 뿐, 인물 애니메이션이 아니다.

## 현재 확인된 Higgsfield 경로 (2026-11-29 조회)
아래 크레딧은 현재 연결된 작업공간에서 1회 비용 견적을 조회한 값이다. 모델·설정·계정에 따라 달라질 수 있으므로 매번 생성 직전에 다시 견적을 받아야 한다.

| 모델 | 입력 | 확인한 테스트 설정 | 견적 |
|---|---|---:|---:|
| Grok Imagine Video 1.5 Lite (`grok_video_v15_lite`) | 첫 프레임 이미지 | 5초, 720p, 9:16 | 5 credits |
| Minimax Hailuo 2.3 (`minimax_hailuo`) | 시작 이미지 | 6초, 768 | 6 credits |
| Seedance 2.5 (`seedance_2_5`) | 멀티모달 참조 | 5초, 720p, 9:16 | 35 credits |

당시 작업공간 잔액은 10 credits. 무료 Genjutsu 모션 전이 1회도 표시됐지만, 대상 이미지와 움직임을 제공할 원본 동영상 1개가 모두 필요하다. 원본 동영상 없이 사진만 넣는 무료 이미지 애니메이션으로 오해하면 안 된다.

## 생성 승인 규칙
1. 이미지와 프롬프트를 먼저 준비한다.
2. 생성 직전 모델·길이·해상도·크레딧 견적을 확인한다.
3. 비용이 발생하는 영상 생성은 사용자의 명시적 승인 후에만 실행한다.
4. 한 번에 1개 장면만 테스트한다.
5. 결과가 completed이고 실제 영상 미리보기가 확인된 경우에만 완료로 보고한다.

## 인물 움직임 프롬프트 규칙
- 사진 속 인물의 얼굴·헤어·의상·피부톤·배경을 유지한다.
- 움직임은 1~2개만 지정한다.
- 손동작은 손가락 수와 접촉 위치를 구체적으로 지정한다.
- 카메라 움직임은 인물 움직임과 분리해 한 가지로 지정한다.
- 얼굴 변형, 과장된 표정, 갑작스러운 줌, 손의 순간이동, 장면 전환을 금지한다.
- 5~6초 한 장면을 우선 생성하고 편집 단계에서 컷을 구성한다.

## 기본 프롬프트 템플릿

```text
Use the supplied image as the exact first frame and preserve the same Korean woman, facial identity, hairstyle, skin tone, clothing, and background throughout.
Subject action: [한 가지 구체적인 신체 동작을 시작 상태와 끝 상태까지 설명].
Facial motion: subtle natural blinking and breathing only; keep facial anatomy stable.
Hands: [손이 필요한 경우에만 손의 위치와 접촉 지점을 구체적으로 설명; 필요 없으면 hands remain outside the frame].
Camera: [locked-off / very slow push-in / gentle lateral move 중 하나].
Lighting and background remain consistent. Realistic continuous motion, natural speed, no cuts, no morphing, no extra fingers, no text, no logos, no beauty filter, no exaggerated expression.
Vertical 9:16 composition, subject remains inside the frame.
```

## 단계별 제작 구조
`대본 → 장면표 → 기준 이미지 → AI 영상 생성 → 음성 → 효과음·음악 → 자막 → FFmpeg 편집 → 렌더링 → 재생 검수`
