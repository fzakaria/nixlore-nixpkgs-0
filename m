From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages: export MPLBACKEND to Agg to fix matplotlib tests on darwin
Date: Sun, 18 Jan 2026 00:11:26 +0000
Message-ID: <480979.c3764512094@nixpkgs.nixlore.dev>
In-Reply-To: <480979@nixpkgs.nixlore.dev>
References: <480979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480979#issuecomment-3764512094
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480979`
Commit: `1fcce504d8e781988a2944a02df9a298e3651cce`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.nifty8
- python313Packages.nifty8.dist
- python314Packages.nifty8
- python314Packages.nifty8.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.nifty8
- python313Packages.nifty8.dist
- python314Packages.nifty8
- python314Packages.nifty8.dist

---
### `x86_64-darwin`

  :x: 28 packages failed to build:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.dscribe
- python314Packages.dscribe.dist
- python314Packages.molbar
- python314Packages.molbar.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---
### `aarch64-darwin`

  :white_check_mark: 32 packages built:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.dscribe
- python314Packages.dscribe.dist
- python314Packages.molbar
- python314Packages.molbar.dist
- python314Packages.niaarm
- python314Packages.niaarm.dist
- python314Packages.nifty8
- python314Packages.nifty8.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
