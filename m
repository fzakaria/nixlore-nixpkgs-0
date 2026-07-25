From: "Yearbook-enzyme" <Yearbook-enzyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neon-rain: init at 0.1.0-alpha.3
Date: Sat, 25 Jul 2026 14:39:35 +0000
Message-ID: <545625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545625
X-GitHub-Login: Yearbook-enzyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neon Rain is a GPU-accelerated, music-reactive Matrix rain visualizer written in Rust with wgpu.

- Built on x86_64-linux
- Tested on NixOS/KDE Wayland with an AMD Radeon RX 580
- Includes desktop integration, packaged fonts, PipeWire tools, and MPRIS support
- Upstream release: v0.1.0-alpha.3

## Things done

- [x] Built on x86_64-linux
- [x] Tested basic functionality on NixOS
- [x] Tested `nix-build -A neon-rain`
- [x] Tested `nix-build lib/tests/maintainers.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545625
base-commit: 10438afccd6ee7842add1de9db350698920e5864
