# Build Valoria Radio on Windows

The source tag for the first release is [v1.0.0](https://github.com/Biscuitfr/Valoria-Radio/tree/v1.0.0). The game and launcher are only needed for in-game testing.

- Install Visual Studio 2022 with Desktop development with C++ and the Windows SDK, CMake 3.24 or newer, and stable Rust with Cargo and the x86_64-pc-windows-msvc target.
- Extract the developer SDK from [VISE 1.0.0](https://github.com/letilav0/VISE/releases/tag/v1.0.0). Set `$sdk` to the directory containing `include/vise_game.hpp` and `lib/cmake/VISE`.
- From the repository root in PowerShell, run the following commands. Cargo needs network access the first time it fetches locked dependencies.

```powershell
$sdk = 'C:\SDK\VISE'
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 "-DCMAKE_PREFIX_PATH=$sdk" "-DCMAKE_CXX_FLAGS=/MP4 /EHsc"
cmake --build build --config Release --target gta6cr_vise_abi gta6-custom-radio --parallel 3
.\build\Release\gta6cr_vise_abi.exe (Resolve-Path .\build\modules\Release\gta6-custom-radio.asi).Path
.\build\Release\gta6cr_vise_abi.exe (Resolve-Path .\package\plugins\gta6-custom-radio.asi).Path
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\tools\Test-Package.ps1
```

The ABI test checks host interface compatibility. The installer test uses temporary launcher fixtures and exercises a new installation, an upgrade, refusal cases and restoration. For playback testing, use the [installation guide](package/INSTALL.md) and try both a live station and a local track.

## Distribution

The release contains the in-game tested build in `package/plugins`. A local build may have a different hash due to build metadata or toolchain versions. For a new release, test the rebuilt module, copy it from `build/modules/Release` and update its SHA-256 in the installer and release workflow. Update the version, tag, backup folder and documentation together.

The station files and graphics are included. To regenerate them from `tools/Radios.csv`, run `powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\tools\New-Stations.ps1` in a clean source checkout. Review the generated diff, including any obsolete station folders. Keep personal files out of the source tree.

Only the committed `package/` tree is archived for Windows. The source distribution is the full repository at the same tag.
