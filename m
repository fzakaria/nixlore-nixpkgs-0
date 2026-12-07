From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopebuddy: init at 1.5.1
Date: Mon, 07 Dec 2026 22:49:31 +0000
Message-ID: <598984.c7498617582@nixpkgs.nixlore.dev>
In-Reply-To: <598984@nixpkgs.nixlore.dev>
References: <598984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598984#issuecomment-7498617582
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598984`
Commit: `e64358160e8897b083fcd804a1797c23faa8bbac`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scopebuddy

---

Note: the version returns `1.5.0`, but that seems to be an upstream slip-up:
```
[nix-shell:~/.cache/nixpkgs-review/pr-598984]$ results/scopebuddy-x86_64-linux/bin/scopebuddy --version
Running ScopeBuddy version: 1.5.0
```
