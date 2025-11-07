From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-rust-analyzer: 0-unstable-2025-10-31 -> 0-unstable-2025-11-01
Date: Fri, 07 Nov 2025 13:24:47 +0000
Message-ID: <459453.patch.0ef2e58999a3@nixpkgs.nixlore.dev>
In-Reply-To: <459453@nixpkgs.nixlore.dev>
References: <459453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459453/commits/0ef2e58999a3cb56f1f3f9ee7cb0dc9c9bfe09c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-rust-analyzer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-rust-analyzer/package.nix b/pkgs/by-name/co/coc-rust-analyzer/package.nix
index 278b29e6a592..e41f5bcd892d 100644
--- a/pkgs/by-name/co/coc-rust-analyzer/package.nix
+++ b/pkgs/by-name/co/coc-rust-analyzer/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage {
   pname = "coc-rust-analyzer";
-  version = "0-unstable-2025-10-31";
+  version = "0-unstable-2025-11-01";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
