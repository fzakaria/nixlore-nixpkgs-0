From: "caverav" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] codex: use in-tree Cargo.lock for cargoLock
Date: Wed, 18 Feb 2026 20:40:30 +0000
Message-ID: <491863.patch.2620151f008c@nixpkgs.nixlore.dev>
In-Reply-To: <491863@nixpkgs.nixlore.dev>
References: <491863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491863/commits/2620151f008c929c6fb72bd10ff506ec5405abb6
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/Cargo.lock  | 11328 ++++++++++++++++++++++++++++
 pkgs/by-name/co/codex/package.nix |    12 +-
 2 files changed, 11339 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/co/codex/Cargo.lock

[nixlore: this patch is 275883 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/co/codex/Cargo.lock b/pkgs/by-name/co/codex/Cargo.lock
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2620151f008c929c6fb72bd10ff506ec5405abb6.patch
