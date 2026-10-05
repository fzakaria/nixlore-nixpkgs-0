From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvino-genai: fix build with GCC 16
Date: Mon, 05 Oct 2026 06:24:44 +0000
Message-ID: <570391.c5989245869@nixpkgs.nixlore.dev>
In-Reply-To: <570391@nixpkgs.nixlore.dev>
References: <570391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570391#issuecomment-5989245869
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a10c2bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/a10c2bd0e332ffb39bb0e2d3bc39319eea4a5020))

Command: `nixpkgs-review pr 570391`
Commit: [`e6fc6d538c8b787cb40c212ec0f8aeeb2a45e75d`](https://github.com/NixOS/nixpkgs/commit/e6fc6d538c8b787cb40c212ec0f8aeeb2a45e75d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6fc6d538c8b787cb40c212ec0f8aeeb2a45e75d..pull/570391/head))
Merge: [`cdb021751226d7f53f3b84e36c8c12a3843ba5a1`](https://github.com/NixOS/nixpkgs/commit/cdb021751226d7f53f3b84e36c8c12a3843ba5a1)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/37270421451/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- openvino-genai
- python314Packages.openvino-genai
- python313Packages.openvino-genai

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- openvino-genai
- python314Packages.openvino-genai
- python313Packages.openvino-genai

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
