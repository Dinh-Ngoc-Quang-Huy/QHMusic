<div align="center">
  <img src="assets/icon/icon.png" width="100" alt="QHMusic">
  <h1>QHMusic</h1>
  <p>A native YouTube Music desktop player for Windows.</p>
</div>

QHMusic is an independent fork of [ytm-rs](https://github.com/grapedjuice/ytm-rs) by grapedjuice and contributors. It keeps the original player, synchronized lyrics, downloads, and listening rooms. The Windows edition uses its own icon, installer, profile, and update channel. It is unaffiliated with Google and YouTube.

## Windows installation

Download the x64 setup executable from [QHMusic releases](https://github.com/Dinh-Ngoc-Quang-Huy/QHMusic/releases) when available. Run it and choose whether to add a desktop shortcut. QHMusic can coexist with ytm-rs. Sign in again to access your library.

## Build from source

Install stable Rust with the MSVC toolchain, Visual Studio C++ Build Tools with the Windows SDK, and Inno Setup 6. From the repository root in PowerShell, run

    cargo build --locked --release
    & "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe" installer\QHMusic.iss

The installer is written to installer/Output/. The **Windows installer** workflow also builds an x64 setup artifact on demand. Publishing a release is a separate step.

## Credits and privacy

Based on upstream commit [c6be612](https://github.com/grapedjuice/ytm-rs/commit/c6be612). The original [feature guide and credits](README.upstream.md) describe the upstream distribution. Its download links and platform packages apply to ytm-rs. See [privacy details](PRIVACY.md) for connected services. QHMusic checks this repository for updates and still uses the upstream jam and lyrics services. Last.fm requires your own build credentials as explained in [CONTRIBUTING.md](CONTRIBUTING.md).

Licensed under [GPL-3.0-only](LICENSE).
