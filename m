From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock, i3status: enable separateDebugInfo (for symbols/sources in gdb)
Date: Thu, 11 Sep 2025 21:41:55 +0000
Message-ID: <440916.c3282729486@nixpkgs.nixlore.dev>
In-Reply-To: <440916@nixpkgs.nixlore.dev>
References: <440916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440916#issuecomment-3282729486
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440916`
Commit: `91911a34ed7291e0507d62ec0ec7d4ebf45d18a0`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- i3lock
- i3lock-fancy-rapid
- i3lock-pixeled
- i3lock.debug
- i3status
- i3status.debug
```
$ du -schD results/*
108K    results/i3lock.debug-x86_64-linux
36K     results/i3lock-fancy-rapid-x86_64-linux
20K     results/i3lock-pixeled-x86_64-linux
112K    results/i3lock-x86_64-linux
208K    results/i3status.debug-x86_64-linux
172K    results/i3status-x86_64-linux
```
