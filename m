From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorscan: 5.4.12 -> 5.4.13, cleanup
Date: Thu, 10 Sep 2026 23:26:00 +0000
Message-ID: <562009.c5626807933@nixpkgs.nixlore.dev>
In-Reply-To: <562009@nixpkgs.nixlore.dev>
References: <562009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562009#issuecomment-5626807933
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: The one failed package (rimsort) is unfree.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562009`
Commit: `0a855c10dab99449f626a2ec6b5c7d170097151d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rimsort

  :white_check_mark: 10 packages built:

- noseyparker
- python313Packages.pyperscan
- python314Packages.pyperscan
- rspamd
- rspamd-trainer
- secretscanner
- solanum
- suricata
- todds
- vectorscan

### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- solanum

  ✅ 4 packages built:

- noseyparker
- vectorscan
- python313Packages.pyperscan
- python314Packages.pyperscan
