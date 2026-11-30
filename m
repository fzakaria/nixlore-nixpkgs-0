From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u2c: init at 2.25-unstable-2026-10-05
Date: Mon, 30 Nov 2026 10:13:46 +0000
Message-ID: <595419.r6110271891@nixpkgs.nixlore.dev>
In-Reply-To: <595419@nixpkgs.nixlore.dev>
References: <595419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595419#pullrequestreview-6110271891
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already packaged:
```sh
$ nix shell nixpkgs#copyparty -c u2c -- --version
2026-10-05, v2.25
```
