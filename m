From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Sun, 18 Oct 2026 22:14:34 +0000
Message-ID: <575763.c6255810329@nixpkgs.nixlore.dev>
In-Reply-To: <575763@nixpkgs.nixlore.dev>
References: <575763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575763#issuecomment-6255810329
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575763`
Commit: [`933bc4e4c0552a71e795a578c587f97e15f9918e`](https://github.com/NixOS/nixpkgs/commit/933bc4e4c0552a71e795a578c587f97e15f9918e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/933bc4e4c0552a71e795a578c587f97e15f9918e..pull/575763/head))
Merge: [`1b4b4a996ba26aacb63af287870b5308c3737861`](https://github.com/NixOS/nixpkgs/commit/1b4b4a996ba26aacb63af287870b5308c3737861)

Triggered by @kuflierl (41301536)
Logs: https://github.com/kuflierl/nixpkgs-review-gha/actions/runs/39170839520/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- cie-middleware-linux
- pdfmixtool
- podofo
- podofo0
