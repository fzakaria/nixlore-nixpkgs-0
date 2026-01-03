From: "andrewgazelka" <andrewgazelka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sif: init at 0-unstable-2026-01-03
Date: Sat, 03 Jan 2026 19:42:42 +0000
Message-ID: <476680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476680
X-GitHub-Login: andrewgazelka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add sif, a modular pentesting toolkit written in Go.

Closes https://github.com/vmfunc/sif/issues/44

## Things done

- [x] Built on platform(s)
  - [x] aarch64-darwin
- [x] Tested via `nix-build -A sif`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476680
base-commit: 48f2514de8ef3ef59648056d91abff128d7d626a
