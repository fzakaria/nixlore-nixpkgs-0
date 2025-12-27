From: "name-tar-xz" <name-tar-xz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_bpftune:_0-unstable-2025-03-20_=E2=86=92_0.4-2?=
Date: Sat, 27 Dec 2025 08:51:41 +0000
Message-ID: <473980.rc2649037522@nixpkgs.nixlore.dev>
In-Reply-To: <473980.patch.166659fc206f@nixpkgs.nixlore.dev>
References: <473980@nixpkgs.nixlore.dev> <473980.patch.166659fc206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473980#discussion_r2649037522
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftune/package.nix b/pkgs/by-name/bp/bpftune/package.nix

I can build it locally without `stackprotector` so it should be ok to remove this.
