From: "Johan Yngman" <johan.yngman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codex: use vendored Cargo.lock for cargoLock
Date: Sun, 08 Feb 2026 14:23:48 +0000
Message-ID: <488347.patch.c20a48613c65@nixpkgs.nixlore.dev>
In-Reply-To: <488347@nixpkgs.nixlore.dev>
References: <488347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488347/commits/c20a48613c65b23bc340b22af82438435d617f5b
X-GitHub-Login: realbogart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/Cargo.lock  | 10928 ++++++++++++++++++++++++++++
 pkgs/by-name/co/codex/package.nix |     2 +-
 2 files changed, 10929 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/co/codex/Cargo.lock

[nixlore: this patch is 266993 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/co/codex/Cargo.lock b/pkgs/by-name/co/codex/Cargo.lock
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c20a48613c65b23bc340b22af82438435d617f5b.patch
