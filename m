From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maple-font: use installFonts
Date: Sun, 06 Sep 2026 18:54:30 +0000
Message-ID: <560629.c5561402702@nixpkgs.nixlore.dev>
In-Reply-To: <560629@nixpkgs.nixlore.dev>
References: <560629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560629#issuecomment-5561402702
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 560629`
Commit: [`98ac6058edbf2ea793459cfb3d76e843595fa4c5`](https://github.com/NixOS/nixpkgs/commit/98ac6058edbf2ea793459cfb3d76e843595fa4c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98ac6058edbf2ea793459cfb3d76e843595fa4c5..pull/560629/head))
Merge: [`5fb849ec6ddea03ea0f3a1fca5db9f54e5a077ea`](https://github.com/NixOS/nixpkgs/commit/5fb849ec6ddea03ea0f3a1fca5db9f54e5a077ea)

Triggered by @preprocessor (5649544)
Logs: https://github.com/preprocessor/nixpkgs-review-gha/actions/runs/34052846903/attempts/1

---
### `x86_64-linux`
:x: 44 packages failed to build:

- maple-mono.CN
- maple-mono.CN-unhinted
- maple-mono.NF
- maple-mono.NF-CN
- maple-mono.NF-CN-unhinted
- maple-mono.NF-unhinted
- maple-mono.NL-CN
- maple-mono.NL-CN-unhinted
- maple-mono.NL-NF
- maple-mono.NL-NF-CN
- maple-mono.NL-NF-CN-unhinted
- maple-mono.NL-NF-unhinted
- maple-mono.NL-OTF
- maple-mono.NL-TTF
- maple-mono.NL-TTF-AutoHint
- maple-mono.NL-Variable
- maple-mono.NL-Woff2
- maple-mono.Normal-CN
- maple-mono.Normal-CN-unhinted
- maple-mono.Normal-NF
- maple-mono.Normal-NF-CN
- maple-mono.Normal-NF-CN-unhinted
- maple-mono.Normal-NF-unhinted
- maple-mono.Normal-OTF
- maple-mono.Normal-TTF
- maple-mono.Normal-TTF-AutoHint
- maple-mono.Normal-Variable
- maple-mono.Normal-Woff2
- maple-mono.NormalNL-CN
- maple-mono.NormalNL-CN-unhinted
- maple-mono.NormalNL-NF
- maple-mono.NormalNL-NF-CN
- maple-mono.NormalNL-NF-CN-unhinted
- maple-mono.NormalNL-NF-unhinted
- maple-mono.NormalNL-OTF
- maple-mono.NormalNL-TTF
- maple-mono.NormalNL-TTF-AutoHint
- maple-mono.NormalNL-Variable
- maple-mono.NormalNL-Woff2
- maple-mono.opentype
- maple-mono.truetype
- maple-mono.truetype-autohint
- maple-mono.variable
- maple-mono.woff2

---
### `aarch64-linux`
:x: 44 packages failed to build:

- maple-mono.CN
- maple-mono.CN-unhinted
- maple-mono.NF
- maple-mono.NF-CN
- maple-mono.NF-CN-unhinted
- maple-mono.NF-unhinted
- maple-mono.NL-CN
- maple-mono.NL-CN-unhinted
- maple-mono.NL-NF
- maple-mono.NL-NF-CN
- maple-mono.NL-NF-CN-unhinted
- maple-mono.NL-NF-unhinted
- maple-mono.NL-OTF
- maple-mono.NL-TTF
- maple-mono.NL-TTF-AutoHint
- maple-mono.NL-Variable
- maple-mono.NL-Woff2
- maple-mono.Normal-CN
- maple-mono.Normal-CN-unhinted
- maple-mono.Normal-NF
- maple-mono.Normal-NF-CN
- maple-mono.Normal-NF-CN-unhinted
- maple-mono.Normal-NF-unhinted
- maple-mono.Normal-OTF
- maple-mono.Normal-TTF
- maple-mono.Normal-TTF-AutoHint
- maple-mono.Normal-Variable
- maple-mono.Normal-Woff2
- maple-mono.NormalNL-CN
- maple-mono.NormalNL-CN-unhinted
- maple-mono.NormalNL-NF
- maple-mono.NormalNL-NF-CN
- maple-mono.NormalNL-NF-CN-unhinted
- maple-mono.NormalNL-NF-unhinted
- maple-mono.NormalNL-OTF
- maple-mono.NormalNL-TTF
- maple-mono.NormalNL-TTF-AutoHint
- maple-mono.NormalNL-Variable
- maple-mono.NormalNL-Woff2
- maple-mono.opentype
- maple-mono.truetype
- maple-mono.truetype-autohint
- maple-mono.variable
- maple-mono.woff2

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 44 packages failed to build:

- maple-mono.CN
- maple-mono.CN-unhinted
- maple-mono.NF
- maple-mono.NF-CN
- maple-mono.NF-CN-unhinted
- maple-mono.NF-unhinted
- maple-mono.NL-CN
- maple-mono.NL-CN-unhinted
- maple-mono.NL-NF
- maple-mono.NL-NF-CN
- maple-mono.NL-NF-CN-unhinted
- maple-mono.NL-NF-unhinted
- maple-mono.NL-OTF
- maple-mono.NL-TTF
- maple-mono.NL-TTF-AutoHint
- maple-mono.NL-Variable
- maple-mono.NL-Woff2
- maple-mono.Normal-CN
- maple-mono.Normal-CN-unhinted
- maple-mono.Normal-NF
- maple-mono.Normal-NF-CN
- maple-mono.Normal-NF-CN-unhinted
- maple-mono.Normal-NF-unhinted
- maple-mono.Normal-OTF
- maple-mono.Normal-TTF
- maple-mono.Normal-TTF-AutoHint
- maple-mono.Normal-Variable
- maple-mono.Normal-Woff2
- maple-mono.NormalNL-CN
- maple-mono.NormalNL-CN-unhinted
- maple-mono.NormalNL-NF
- maple-mono.NormalNL-NF-CN
- maple-mono.NormalNL-NF-CN-unhinted
- maple-mono.NormalNL-NF-unhinted
- maple-mono.NormalNL-OTF
- maple-mono.NormalNL-TTF
- maple-mono.NormalNL-TTF-AutoHint
- maple-mono.NormalNL-Variable
- maple-mono.NormalNL-Woff2
- maple-mono.opentype
- maple-mono.truetype
- maple-mono.truetype-autohint
- maple-mono.variable
- maple-mono.woff2
