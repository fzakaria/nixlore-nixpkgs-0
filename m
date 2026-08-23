From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textadept: update qt5 -> qt6
Date: Sun, 23 Aug 2026 13:50:50 +0000
Message-ID: <555186.c5386349467@nixpkgs.nixlore.dev>
In-Reply-To: <555186@nixpkgs.nixlore.dev>
References: <555186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555186#issuecomment-5386349467
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I run nix develop --command treefmt
path "/home/me/Documents/Nix/nixpkgs/pkgs/by-name/te/textadept" does not contain a 'flake.nix', searching up
INFO config: no tree root specified
INFO config: attempting to resolve tree root using git: git rev-parse --show-toplevel
INFO config: tree root: /home/me/Documents/Nix/nixpkgs
INFO formatter | keep-sorted: 1024 file(s) processed in 964.297779ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 3.998011057s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.180595298s
INFO formatter | keep-sorted: 1024 file(s) processed in 259.364759ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.052926462s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.319277931s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 3.736303596s
INFO formatter | keep-sorted: 1024 file(s) processed in 168.062906ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.480346045s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.515917838s
INFO formatter | keep-sorted: 1024 file(s) processed in 56.808618ms
INFO formatter | keep-sorted: 1024 file(s) processed in 140.335304ms
INFO formatter | keep-sorted: 1024 file(s) processed in 195.024649ms
INFO formatter | keep-sorted: 1024 file(s) processed in 314.552871ms
INFO formatter | keep-sorted: 1024 file(s) processed in 924.122286ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 4.320872716s
unexpected fault address 0x7fffa7aa635b
fatal error: fault
[signal **SIGSEGV**: segmentation violation code=0x1 addr=0x7fffa7aa635b pc=0x403549]
...
