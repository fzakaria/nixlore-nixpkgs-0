From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.causal-conv1d: 1.5.2 -> 1.5.4, add rocm support
Date: Mon, 22 Dec 2025 00:23:55 +0000
Message-ID: <473094.c3679794992@nixpkgs.nixlore.dev>
In-Reply-To: <473094@nixpkgs.nixlore.dev>
References: <473094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473094#issuecomment-3679794992
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473094 --extra-nixpkgs-config '{ rocmSupport = true; }'`
Commit: `918b32b5aac60f39d6dba91322442d27cdac7e14`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.mamba-ssm
- python312Packages.mamba-ssm.dist
- python313Packages.mamba-ssm
- python313Packages.mamba-ssm.dist

  :white_check_mark: 5 packages built:

- nixpkgs-manual
- python312Packages.causal-conv1d
- python312Packages.causal-conv1d.dist
- python313Packages.causal-conv1d
- python313Packages.causal-conv1d.dist
