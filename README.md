# TWRP device tree for Nubia Z9 Max (NX513J)

Nubia Z9 Max(NX513J, msm8939)용 TWRP 3.7.0 디바이스 트리입니다.
Android 8.1 기반 minimal manifest(`twrp-8.1`)로 빌드하며, 기기 이름은 `NX513J`로 표시됩니다.
(흔히 쓰이는 TWRP 3.1.1은 자신을 NX512J로 인식해 NX513J용 zip의 assert에 걸립니다.)

## 작동 현황

2026-12-06 기준, 실제 기기에서 확인했습니다.

| 기능 | 상태 |
|---|:---:|
| 부팅 (`fastboot boot`, recovery 파티션) | ✅ |
| 터치, 화면 | ✅ |
| adb | ✅ |
| /data(내부 저장소), /cache, /system, /persist 마운트 | ✅ |
| zip 설치, 백업/복원 | ❓ 미검증 |
| microSD, USB-OTG | ❓ 미검증 |
| 암호화된 /data 복호화 | ❌ 미지원 (crypto 미포함) |

## 빌드

```bash
mkdir twrp && cd twrp
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni.git -b twrp-8.1
repo sync -c -j8 --no-tags --no-clone-bundle
git clone https://github.com/lq0920084/android_device_nubia_nx513j-twrp.git -b twrp-8.1 device/nubia/nx513j

# 필수: 3.10 커널에는 mmap_rnd_bits가 없어서 패치 없이는 init이 bootloader로 재부팅합니다
git -C system/core apply ../../device/nubia/nx513j/patches/system_core-init-skip-mmap_rnd_bits.patch

export ALLOW_MISSING_DEPENDENCIES=true
source build/envsetup.sh
lunch omni_nx513j-eng
make -j$(nproc) recoveryimage
```

결과물: `out/target/product/nx513j/recovery.img`. Ubuntu 16.04 + OpenJDK 8 환경(CM13 빌드용 Docker 이미지와 동일)에서 빌드했습니다.

## 설치

```bash
fastboot boot recovery.img          # 먼저 임시 부팅으로 확인
fastboot flash recovery recovery.img
```

## 참고

- **커널**: `prebuilt/Image`, `prebuilt/dt.img`는 [lq0920084/NX512J_kernel](https://github.com/lq0920084/NX512J_kernel) `cm13-nx513j` 브랜치(3.10.49)로 빌드한 CM13 커널입니다. 램디스크는 LZMA로 압축해 32MB 파티션에 맞춥니다.
- **Android 9 기반(`twrp-9.0`)은 쓸 수 없습니다.** 이 3.10.49 커널에서 recovery 프로세스가 mmap할 때 커널 패닉(`mm/mmap.c` `vma_adjust` BUG)이 납니다.
- **`/dev/block/bootdevice`**: Android 8.1의 ueventd는 이 링크를 만들지 않으므로 `recovery/root/init.recovery.qcom.rc`에서 직접 만듭니다. 없으면 모든 파티션 마운트가 실패합니다.
- `TW_TARGET_USES_QCOM_BSP`는 `linux/msm_mdp.h`를 요구해 빌드가 실패하므로 쓰지 않습니다.

## 크레딧

- [TeamWin](https://github.com/TeamWin), [minimal-manifest-twrp](https://github.com/minimal-manifest-twrp)
- [Bauuuuu](https://github.com/Bauuuuu): msm8939 / NX512J 트리와 커널
