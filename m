From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adios2: fix double import cmake conflict
Date: Sat, 13 Dec 2025 13:23:09 +0000
Message-ID: <470427.c3649411106@nixpkgs.nixlore.dev>
In-Reply-To: <470427@nixpkgs.nixlore.dev>
References: <470427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470427#issuecomment-3649411106
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470427 -p vtk-dicom -p ants`
Commit: [`351119428e74efe8733c7d0312785d50e83ba35e`](https://github.com/NixOS/nixpkgs/commit/351119428e74efe8733c7d0312785d50e83ba35e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/351119428e74efe8733c7d0312785d50e83ba35e..pull/470427/head))
Merge: [`69ae70350cc3e858c328f64ada322e33d78ea674`](https://github.com/NixOS/nixpkgs/commit/69ae70350cc3e858c328f64ada322e33d78ea674)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/20192577468

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ants
- vtk-dicom

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- ants
- vtk-dicom

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ants
- vtk-dicom

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ants
- vtk-dicom
