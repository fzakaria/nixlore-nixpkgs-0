From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite: 0-unstable-2026-05-25 -> 0-unstable-2026-06-06
Date: Sat, 06 Jun 2026 13:29:06 +0000
Message-ID: <528797.patch.449258d6b1ba@nixpkgs.nixlore.dev>
In-Reply-To: <528797@nixpkgs.nixlore.dev>
References: <528797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528797/commits/449258d6b1bac0e4633bf9c4098df0d99b81707f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index b8d4c50571cf..bdd515c272bc 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -30,12 +30,12 @@
 }:
 
 let
-  version = "0-unstable-2026-05-25";
-  rev = "bbbe04903f28673a86203910b250bf12f3d38b55";
+  version = "0-unstable-2026-06-06";
+  rev = "2c29d2c40614a0ea51b8be113daba2f7f54c4209";
 
-  srcHash = "sha256-aEOH0NFUIt0iQNKNlAdKXobVPqbZbeQYB96lDzEsJ3U=";
+  srcHash = "sha256-0arLP1xUAZRUezNkTvxuVLn470Zl7EKlGecdBb5xw0Q=";
   shaderHash = "sha256-4lKBrGh1rfhTBczmCDvIF2KxLyEHzHdKVGgQ+jLd/Dw=";
-  cargoHash = "sha256-iW1hk67zexp/b7HO4q4le8/7ARIn+/VJIZ54RBau238=";
+  cargoHash = "sha256-LAb279Acwl57aY5ijJ70c9rRMrBLGpGJ7Q5gVnEcRT0=";
   npmHash = "sha256-AX5Jqk2E+WyQJyHbgvvq74MRsYmWUju4bOkabhYoeig=";
 
   brandingRev = "0d004aa61e6b48d316e8e5db6d59ccc4788f192d";
