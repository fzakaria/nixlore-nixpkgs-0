From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: 0.5.0 -> 0.5.1
Date: Sat, 11 Oct 2025 20:22:22 +0000
Message-ID: <451099.r3327571231@nixpkgs.nixlore.dev>
In-Reply-To: <451099@nixpkgs.nixlore.dev>
References: <451099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451099#pullrequestreview-3327571231
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Stuff I successfully tested on x86_64-linux:
- importing dataset
- querying database
- upgrading an existing database (from the previous oxigraph version)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451099`
Commit: `5b460dfa197448b92b8b0032e97f3e2d1ad37e2f`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph

### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph

Reviewed-by: tnias <tnias@users.noreply.github.com>
