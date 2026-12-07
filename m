From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch-bin: fix passthru test with CMake 4
Date: Mon, 07 Dec 2026 21:16:57 +0000
Message-ID: <598931.c7496396559@nixpkgs.nixlore.dev>
In-Reply-To: <598931@nixpkgs.nixlore.dev>
References: <598931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598931#issuecomment-7496396559
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598931 --eval local`
Commit: `f063f534f1a0244396c92dfeeb2333fd72337da8`

Output on `x86_64-linux`:

```
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 7 --max-memory-size 2048 --no-instantiate --extra- …
$ git checkout 1cf9fdd9bb38819e881c5bb4b3a0dfdf6dee5122
$ nix-eval-jobs --workers 7 --max-memory-size 2048 --no-instantiate --meta - …
--------- Impacted packages on 'x86_64-linux' ---------
$ nix-eval-jobs --workers 7 --max-memory-size 2048 --extra-experimental-feat …
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/598931
```

No packages are impacted on `x86_64-linux`, so nothing was built.
