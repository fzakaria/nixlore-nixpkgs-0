From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.jsonpath-python: 1.1.5 -> 1.1.6
Date: Mon, 29 Jun 2026 13:30:15 +0000
Message-ID: <536533.c4833145734@nixpkgs.nixlore.dev>
In-Reply-To: <536533@nixpkgs.nixlore.dev>
References: <536533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536533#issuecomment-4833145734
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536533`
Commit: [`0ce982d9fcc569f6b3ac5316d89d3ddb6b23f173`](https://github.com/NixOS/nixpkgs/commit/0ce982d9fcc569f6b3ac5316d89d3ddb6b23f173) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ce982d9fcc569f6b3ac5316d89d3ddb6b23f173..pull/536533/head))
Merge: [`674254b6bbe908e0dcf2baed901687b2c265c401`](https://github.com/NixOS/nixpkgs/commit/674254b6bbe908e0dcf2baed901687b2c265c401)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/28373260510/attempts/1

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 7 packages built:

- lasuite-docs
- mistral-vibe
- python313Packages.jsonpath-python
- python313Packages.mistralai
- python313Packages.outlines
- python314Packages.jsonpath-python
- python314Packages.mistralai

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :white_check_mark: 7 packages built:

- lasuite-docs
- mistral-vibe
- python313Packages.jsonpath-python
- python313Packages.mistralai
- python313Packages.outlines
- python314Packages.jsonpath-python
- python314Packages.mistralai

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- mistral-vibe
- python313Packages.jsonpath-python
- python313Packages.mistralai
- python314Packages.jsonpath-python
- python314Packages.mistralai

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mistral-vibe

  :white_check_mark: 5 packages built:

- python313Packages.jsonpath-python
- python313Packages.mistralai
- python313Packages.outlines
- python314Packages.jsonpath-python
- python314Packages.mistralai
