# MSI Display Device 활성화 도구

Windows에서 `MSI Display Device`로 표시되는 MSI 그래픽카드 내장 디스플레이용 간단한 복구 도구입니다.

이 스크립트는 `MSI Display Device`가 비활성화되어 있는지 확인하고, 비활성화된 경우 다시 활성화하려고 시도합니다.

## 증상

이 도구는 그래픽카드의 내장 디스플레이가 검은 화면이 되거나 동작을 멈추고, 그 원인이 Windows에서 해당 장치가 비활성화된 경우를 대상으로 합니다.

대표적인 증상은 다음과 같습니다.

- 그래픽카드 내장 디스플레이가 검은 화면으로 남아 있음
- Windows에 `MSI Display Device`가 표시됨
- 장치 상태가 `Disabled`로 나타남
- `pnputil` 또는 장치 관리자에서 MSI 디스플레이 장치가 활성화되지 않은 것으로 표시됨

## 원인

이런 경우 문제가 반드시 GPU 코어 고장을 의미하는 것은 아닙니다.

일부 시스템에서는 MSI 내장 디스플레이에 해당하는 USB 디스플레이 장치가 Windows에 존재하지만, 상태가 Disabled로 바뀌는 경우가 있습니다. 이 상태에서는 장치를 다시 활성화하기 전까지 내장 디스플레이가 계속 검은 화면으로 남을 수 있습니다.

## 해결 방법

이 프로젝트는 다음 복구 절차를 제공합니다.

1. `MSI Display Device`를 찾습니다
2. 예상되는 MSI USB 디스플레이 장치 패턴과 일치하는지 확인합니다
3. 장치가 Disabled 상태인지 확인합니다
4. 비활성화되어 있으면 `pnputil /enable-device`로 다시 활성화합니다
## 중요한 호환성 안내

이 도구는 특정 시스템의 전체 USB Instance ID를 고정하지는 않지만, 같은 모델의 모든 카드에 universally compatible 하다고 설명해서도 안 됩니다.

현재 스크립트는 다음 조건을 모두 만족하는 장치만 대상으로 합니다.

- `FriendlyName = MSI Display Device`
- `Class = Display`
- `InstanceId like USB\VID_0DB0&PID_7881&MI_00*`

즉, MSI 내장 디스플레이가 동일한 MSI USB 디스플레이 장치 패턴으로 노출되는 시스템을 대상으로 합니다.

다른 카드, 펌웨어 버전, 드라이버 패키지, 지역별 모델이 다른 hardware ID, interface ID 또는 device name을 사용하는 경우 이 스크립트는 일치하지 않을 수 있습니다.

## 포함 파일

- `msi-display-device-enable.ps1`
- `run-msi-display-device-enable.bat`

## 스크립트가 하는 일

- `MSI Display Device`를 찾음
- 예상된 Display 클래스와 USB 장치 패턴에 맞는지 확인함
- 장치가 비활성화되었는지 확인함
- 일치한 장치에 대해서만 `pnputil /enable-device`를 실행함

## 사용 방법

1. 두 파일을 같은 폴더에 둡니다.
2. `run-msi-display-device-enable.bat`를 실행합니다.

## 참고

- 이 도구는 MSI 공식 도구가 아닙니다.
- Windows에서 `MSI Display Device`로 표시되는 MSI 내장 디스플레이 시스템을 위한 것입니다.
- 사용에 따른 책임은 사용자에게 있습니다.


