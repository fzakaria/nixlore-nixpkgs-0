From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mrustc:_0.11.2_=E2=86=92_0.12.0_and_update_mrus?= =?utf-8?q?tc-bootstrap?=
Date: Sun, 08 Mar 2026 07:00:03 +0000
Message-ID: <495577.rc2901451412@nixpkgs.nixlore.dev>
In-Reply-To: <495577.rc2895575148@nixpkgs.nixlore.dev>
References: <495577@nixpkgs.nixlore.dev> <495577.rc2895575148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495577#discussion_r2901451412
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix

yeah i did more testing after and llvm 22 doesn’t actually work with rust 1.90, was wondering why it wasn’t being picked up
