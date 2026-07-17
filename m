From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] freeipmi: 1.6.17 -> 1.6.18
Date: Fri, 17 Jul 2026 16:19:44 +0000
Message-ID: <542978.r4724337586@nixpkgs.nixlore.dev>
In-Reply-To: <542978@nixpkgs.nixlore.dev>
References: <542978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542978#pullrequestreview-4724337586
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, the build failure is unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542978`
Commit: `9d49f1281474cf578aba150355aa3439e05aabb7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- netdataCloud

  :white_check_mark: 13 packages built:

- conman
- freeipmi
- indi-3rdparty.indi-nut
- indi-full-nonfree
- netdata
- nix-scheduler-hook
- nut
- prometheus-ipmi-exporter
- python313Packages.pyslurm
- python314Packages.pyslurm
- slurm
- slurm-spank-stunnel
- slurm-spank-x11

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
