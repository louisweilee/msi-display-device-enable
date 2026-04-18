# MSI Display Device 복구 도구 모음

이 프로젝트는 Windows에서 `MSI Display Device` 또는 `USB Display`로 표시되는 MSI 그래픽카드 내장 화면을 위한 복구 도구 모음입니다.

현재 이 프로젝트에는 두 가지 복구 경로가 포함되어 있습니다.

- `msi-display-device-enable.ps1`
- `fix-msi-lightning-display.ps1`

## 증상

이 도구 모음은 그래픽카드 내장 화면이 정상적으로 동작하지 않는 경우를 대상으로 합니다.

대표적인 증상은 다음과 같습니다.

- 내장 화면이 검은 화면으로 남아 있음
- Windows가 `MSI Display Device`를 비활성화함
- 내장 화면이 `USB Display`로 인식됨
- 모니터링 대시보드가 그래픽카드 화면이 아니라 다른 모니터에 표시됨

## 원인

이런 증상이 반드시 GPU 코어 자체의 고장을 의미하는 것은 아닙니다.

영향을 받는 시스템에서는 문제가 여러 계층에서 발생할 수 있습니다.

- Windows 장치 `MSI Display Device`가 비활성화됨
- `USB Display` 모니터가 정상적으로 다시 열거되지 않음
- 모니터링 대시보드가 그래픽카드 화면이 아니라 현재 주 모니터에 묶임

## 포함 파일

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`
- `fix-msi-lightning-display.ps1`
- `run-fix-msi-lightning-display.bat`

## 해결 경로

### 1. MSI Display Device 다시 활성화

`MSI Display Device`가 Windows에서 비활성화된 경우 이 방법을 사용합니다.

이 스크립트는 다음 작업을 수행합니다.

1. `MSI Display Device`를 찾음
2. 필요하면 다시 활성화함
3. 장치가 이미 OK 상태지만 여전히 복구가 필요하면 리셋함

### 2. 내장 모니터링 화면 복구

그래픽카드 화면이 `USB Display`로 인식되지만 모니터링 대시보드가 다른 모니터에 표시되는 경우 이 방법을 사용합니다.

이 스크립트는 다음 작업을 수행합니다.

1. `USB Display`가 존재하는지 확인함
2. 필요하면 다시 열거함
3. `USB Display`를 일시적으로 주 모니터로 설정함
4. 원래 주 모니터를 다시 복원함
5. 모니터링 대시보드를 그래픽카드 화면에 남김

## 요구 사항

`fix-msi-lightning-display.ps1`에는 `MultiMonitorTool.exe`가 필요합니다.

실행 전에 `MultiMonitorTool.exe`를 스크립트와 같은 폴더에 넣어야 합니다.

## 중요한 호환성 안내

이 도구 모음은 특정 시스템의 전체 USB Instance ID를 고정하지 않지만, 같은 모델의 모든 카드에 universally compatible 하다고 설명해서도 안 됩니다.

현재 스크립트는 다음과 같은 패턴을 기준으로 동작합니다.

- `MSI Display Device`
- `USB Display`
- `DISPLAY\AIC010E*`

다른 카드, 펌웨어 버전, 드라이버 패키지, 지역별 모델이 다른 하드웨어 식별자나 모니터 이름을 사용하는 경우 스크립트가 일치하지 않을 수 있습니다.

## 사용 방법

### MSI Display Device가 비활성화된 경우

다음을 실행합니다.

`run-msi-display-device-enable.bat`

### 모니터링 대시보드가 다른 모니터에 표시되는 경우

`MultiMonitorTool.exe`를 같은 폴더에 넣은 다음, 다음을 실행합니다.

`run-fix-msi-lightning-display.bat`

## 참고

- 이 도구는 MSI 공식 도구가 아닙니다.
- Windows에서 MSI 내장 화면이 `MSI Display Device` 및/또는 `USB Display`로 표시되는 환경을 위한 것입니다.
- 사용에 따른 책임은 사용자에게 있습니다.
